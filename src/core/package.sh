#!/data/data/com.termux/files/usr/bin/bash

# Package management for plugins.
# A package is a plugin directory (module.sh + module.conf), either
# loose or packed as a .tar.gz archive.

. src/core/plugin.sh
. src/core/module_manager.sh

PACKAGE_MAX_ARCHIVE_BYTES=10485760
PACKAGE_MAX_UNPACKED_BYTES=52428800
PACKAGE_MAX_ENTRIES=1000

package_find_root() {
    local dir="$1" sub found=""
    if [ -f "$dir/module.sh" ]; then echo "$dir"; return 0; fi
    for sub in "$dir"/*
    do
        [ -d "$sub" ] || continue
        if [ -f "$sub/module.sh" ]; then
            [ -z "$found" ] || return 1
            found="$sub"
        fi
    done
    [ -n "$found" ] || return 1
    echo "$found"
}

package_validate_archive() {
    local archive="$1" compressed listing verbose member line mode owner size rest
    local count=0 total=0

    compressed=$(wc -c < "$archive") || return 1
    if [ "$compressed" -gt "$PACKAGE_MAX_ARCHIVE_BYTES" ]; then
        echo "❌ Archive exceeds the 10 MiB compressed size limit."
        return 1
    fi

    listing=$(tar -tzf "$archive" 2>/dev/null) || {
        echo "❌ Invalid or unreadable archive."; return 1;
    }
    verbose=$(tar -tvzf "$archive" 2>/dev/null) || {
        echo "❌ Could not inspect archive entries."; return 1;
    }

    while IFS= read -r member
    do
        [ -n "$member" ] || continue
        count=$((count + 1))
        if [ "$count" -gt "$PACKAGE_MAX_ENTRIES" ]; then
            echo "❌ Archive contains too many entries."; return 1
        fi
        case "$member" in
            /*) echo "❌ Archive contains an absolute path."; return 1 ;;
        esac
        while [[ "$member" == ./* ]]; do member="${member#./}"; done
        case "/$member/" in
            *"/../"*) echo "❌ Archive contains a parent-directory path."; return 1 ;;
        esac
    done <<< "$listing"

    while IFS= read -r line
    do
        [ -n "$line" ] || continue
        read -r mode owner size rest <<< "$line"
        case "$mode" in
            -|d*) ;;
            *) echo "❌ Archive contains a link or special file."; return 1 ;;
        esac
        if ! [[ "$size" =~ ^[0-9]+$ ]]; then
            echo "❌ Could not validate an archive entry size."; return 1
        fi
        total=$((total + size))
        if [ "$total" -gt "$PACKAGE_MAX_UNPACKED_BYTES" ]; then
            echo "❌ Archive exceeds the 50 MiB extracted size limit."; return 1
        fi
    done <<< "$verbose"

    [ "$count" -gt 0 ] || { echo "❌ Archive is empty."; return 1; }
    return 0
}

package_install() {
    local source="$1" src name tmp="" target stage=""

    if [ -z "$source" ]; then echo "Usage: peter pkg install <path>"; return 1; fi
    if [ ! -e "$source" ]; then echo "❌ Package source not found: $source"; return 1; fi

    case "$source" in
        *.tar.gz|*.tgz)
            package_validate_archive "$source" || return 1
            tmp=$(mktemp -d) || return 1
            if ! tar -xzf "$source" -C "$tmp"; then
                echo "❌ Could not extract $source"
                rm -rf -- "$tmp"
                return 1
            fi
            if ! src=$(package_find_root "$tmp"); then
                echo "❌ No single plugin found in archive"
                rm -rf -- "$tmp"
                return 1
            fi
            ;;
        *) src="$source" ;;
    esac

    name=$(basename "$src")
    if ! plugin_name_valid "$name"; then
        echo "❌ Invalid plugin name: $name"
        [ -n "$tmp" ] && rm -rf -- "$tmp"
        return 1
    fi

    if [ -L "$src" ] || find "$src" \( -type l -o \( ! -type f ! -type d \) \) -print -quit | grep -q .; then
        echo "❌ Plugin packages cannot contain symbolic links or special files."
        [ -n "$tmp" ] && rm -rf -- "$tmp"
        return 1
    fi
    if [ -d "src/modules/$name" ]; then
        echo "❌ '$name' is a core module name."
        [ -n "$tmp" ] && rm -rf -- "$tmp"
        return 1
    fi
    if ! validate_module_dir "$src" >/dev/null; then
        echo "❌ Invalid plugin package: $src"
        validate_module_dir "$src"
        [ -n "$tmp" ] && rm -rf -- "$tmp"
        return 1
    fi

    if ! mkdir -p "$PLUGIN_DIR"; then
        echo "❌ Could not create plugin directory."
        [ -n "$tmp" ] && rm -rf -- "$tmp"
        return 1
    fi

    target="$PLUGIN_DIR/$name"
    if [ -e "$target" ] || [ -L "$target" ]; then
        echo "❌ Plugin already installed: $name"
        echo "   Remove it first: peter pkg remove $name"
        [ -n "$tmp" ] && rm -rf -- "$tmp"
        return 1
    fi

    # Stage on the same filesystem and rename atomically into place.
    stage=$(mktemp -d "$PLUGIN_DIR/.install.XXXXXX") || {
        [ -n "$tmp" ] && rm -rf -- "$tmp"
        return 1
    }
    if ! cp -R "$src" "$stage/$name"; then
        echo "❌ Could not stage plugin files."
        rm -rf -- "$stage"
        [ -n "$tmp" ] && rm -rf -- "$tmp"
        return 1
    fi
    if [ -e "$target" ] || [ -L "$target" ] || ! mv "$stage/$name" "$target"; then
        echo "❌ Could not publish plugin safely."
        rm -rf -- "$stage"
        [ -n "$tmp" ] && rm -rf -- "$tmp"
        return 1
    fi

    rm -rf -- "$stage"
    [ -n "$tmp" ] && rm -rf -- "$tmp"
    echo "✅ Installed plugin: $name"
    return 0
}

package_remove() {
    local name="$1" target
    if ! plugin_name_valid "$name"; then echo "Usage: peter pkg remove <name>"; return 1; fi
    target="$PLUGIN_DIR/$name"
    if [ -L "$target" ] || [ ! -d "$target" ]; then
        echo "❌ Plugin not installed or unsafe target: $name"
        return 1
    fi
    rm -rf -- "$target" || { echo "❌ Could not remove plugin: $name"; return 1; }
    echo "✅ Removed plugin: $name"
    return 0
}

package_list() {
    local dir name version
    if [ ! -d "$PLUGIN_DIR" ] || [ -z "$(ls -A "$PLUGIN_DIR" 2>/dev/null)" ]; then
        echo "No plugins installed."; return 0
    fi
    echo "=================================="
    echo "      Installed Packages"
    echo "=================================="
    echo
    for dir in "$PLUGIN_DIR"/*
    do
        [ -d "$dir" ] || continue
        name=$(basename "$dir")
        version=$(
            unset NAME VERSION AUTHOR DESCRIPTION
            . "$dir/module.conf" 2>/dev/null
            echo "$VERSION"
        )
        printf "%-15s v%s\n" "$name" "${version:-?}"
    done
}
