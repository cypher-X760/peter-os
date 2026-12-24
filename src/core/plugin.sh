#!/data/data/com.termux/files/usr/bin/bash

PLUGIN_DIR="${PLUGIN_DIR:-data/plugins}"
PLUGIN_DISABLED_MARKER=".disabled"

# Names are single path components, never arbitrary paths.
plugin_name_valid() {
    local name="$1"
    [[ "$name" =~ ^[A-Za-z0-9][A-Za-z0-9_-]{0,63}$ ]]
}

plugin_path() {
    local name="$1"
    plugin_name_valid "$name" || return 1
    printf '%s/%s\n' "$PLUGIN_DIR" "$name"
}

plugin_exists() {
    local name="$1"
    plugin_name_valid "$name" || return 1
    [ ! -L "$PLUGIN_DIR/$name" ] && [ -f "$PLUGIN_DIR/$name/module.sh" ]
}

plugin_enabled() {
    local name="$1"
    plugin_exists "$name" || return 1
    [ ! -f "$PLUGIN_DIR/$name/$PLUGIN_DISABLED_MARKER" ]
}

discover_plugins() {
    local dir name
    for dir in "$PLUGIN_DIR"/*
    do
        [ -d "$dir" ] && [ ! -L "$dir" ] || continue
        name=$(basename "$dir")
        plugin_enabled "$name" && echo "$name"
    done
}

enable_plugin() {
    local name="$1"
    if ! plugin_exists "$name"; then
        echo "❌ Plugin not found or invalid name: $name"
        return 1
    fi
    rm -f -- "$PLUGIN_DIR/$name/$PLUGIN_DISABLED_MARKER"
}

disable_plugin() {
    local name="$1"
    if ! plugin_exists "$name"; then
        echo "❌ Plugin not found or invalid name: $name"
        return 1
    fi
    touch "$PLUGIN_DIR/$name/$PLUGIN_DISABLED_MARKER"
}

module_dir() {
    local name="$1"
    # Validate before checking core modules too; otherwise ../ can escape
    # src/modules even when plugin lookup itself is protected.
    plugin_name_valid "$name" || return 1

    if [ -d "src/modules/$name" ] && [ ! -L "src/modules/$name" ]; then
        echo "src/modules/$name"
        return 0
    fi
    if plugin_enabled "$name"; then
        echo "$PLUGIN_DIR/$name"
        return 0
    fi
    return 1
}

module_exists() {
    module_dir "$1" >/dev/null
}
