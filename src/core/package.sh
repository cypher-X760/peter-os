#!/data/data/com.termux/files/usr/bin/bash

# Package management for plugins.
# A package is a plugin directory (module.sh + module.conf), either
# loose or packed as a .tar.gz archive.

. src/core/plugin.sh
. src/core/module_manager.sh

# Find the plugin root inside an extracted archive.
package_find_root() {
    local dir="$1"
    local sub found=""

    if [ -f "$dir/module.sh" ]; then
        echo "$dir"
        return 0
    fi

    for sub in "$dir"/*
    do
        [ -d "$sub" ] || continue

        if [ -f "$sub/module.sh" ]; then
            if [ -n "$found" ]; then
                return 1   # ambiguous: more than one plugin
            fi
            found="$sub"
        fi
    done

    [ -n "$found" ] || return 1
    echo "$found"
}

# Install a plugin package.
# Usage: package_install <directory|archive.tar.gz>
package_install() {
    local source="$1"
    local src name tmp=""

    if [ -z "$source" ]; then
        echo "Usage: peter pkg install <path>"
        return 1
    fi

    if [ ! -e "$source" ]; then
        echo "❌ Package source not found: $source"
        return 1
    fi

    case "$source" in
        *.tar.gz|*.tgz)
            tmp=$(mktemp -d)
            if ! tar -xzf "$source" -C "$tmp"; then
                echo "❌ Could not extract $source"
                rm -rf "$tmp"
                return 1
            fi
            if ! src=$(package_find_root "$tmp"); then
                echo "❌ No single plugin found in archive"
                rm -rf "$tmp"
                return 1
            fi
            ;;
        *)
            src="$source"
            ;;
    esac

    name=$(basename "$src")

    if [ -d "src/modules/$name" ]; then
        echo "❌ '$name' is a core module name."
        [ -n "$tmp" ] && rm -rf "$tmp"
        return 1
    fi

    if ! validate_module_dir "$src" >/dev/null; then
        echo "❌ Invalid plugin package: $src"
        validate_module_dir "$src"
        [ -n "$tmp" ] && rm -rf "$tmp"
        return 1
    fi

    if [ -d "$PLUGIN_DIR/$name" ]; then
        echo "❌ Plugin already installed: $name"
        echo "   Remove it first: peter pkg remove $name"
        [ -n "$tmp" ] && rm -rf "$tmp"
        return 1
    fi

    mkdir -p "$PLUGIN_DIR"
    cp -R "$src" "$PLUGIN_DIR/$name"
    [ -n "$tmp" ] && rm -rf "$tmp"

    echo "✅ Installed plugin: $name"
}

# Remove an installed plugin.
# Usage: package_remove <name>
package_remove() {
    local name="$1"

    if [ -z "$name" ]; then
        echo "Usage: peter pkg remove <name>"
        return 1
    fi

    if [ ! -d "$PLUGIN_DIR/$name" ]; then
        echo "❌ Plugin not installed: $name"
        return 1
    fi

    rm -rf "${PLUGIN_DIR:?}/$name"

    echo "✅ Removed plugin: $name"
}

# List installed plugin packages with their versions.
package_list() {
    local dir name version

    if [ ! -d "$PLUGIN_DIR" ] || [ -z "$(ls -A "$PLUGIN_DIR" 2>/dev/null)" ]; then
        echo "No plugins installed."
        return 0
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
