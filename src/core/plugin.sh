#!/data/data/com.termux/files/usr/bin/bash

# Plugin support.
# Plugins are modules that live outside the core tree, in data/plugins.
# They follow the same contract as core modules: module.sh + module.conf.

PLUGIN_DIR="${PLUGIN_DIR:-data/plugins}"

# Marker file that disables a plugin without removing it.
PLUGIN_DISABLED_MARKER=".disabled"

plugin_path() {
    echo "$PLUGIN_DIR/$1"
}

# A plugin exists when its directory holds a module.sh.
plugin_exists() {
    local name="$1"
    [ -n "$name" ] && [ -f "$PLUGIN_DIR/$name/module.sh" ]
}

# A plugin is enabled when it exists and is not marked disabled.
plugin_enabled() {
    local name="$1"
    plugin_exists "$name" || return 1
    [ ! -f "$PLUGIN_DIR/$name/$PLUGIN_DISABLED_MARKER" ]
}

# List enabled plugin names.
discover_plugins() {
    local dir name

    for dir in "$PLUGIN_DIR"/*
    do
        [ -d "$dir" ] || continue
        name=$(basename "$dir")
        plugin_enabled "$name" && echo "$name"
    done
}

enable_plugin() {
    local name="$1"

    if ! plugin_exists "$name"; then
        echo "❌ Plugin not found: $name"
        return 1
    fi

    rm -f "$PLUGIN_DIR/$name/$PLUGIN_DISABLED_MARKER"
}

disable_plugin() {
    local name="$1"

    if ! plugin_exists "$name"; then
        echo "❌ Plugin not found: $name"
        return 1
    fi

    touch "$PLUGIN_DIR/$name/$PLUGIN_DISABLED_MARKER"
}

# Resolve the directory of a command.
# Core modules take precedence over plugins with the same name.
module_dir() {
    local name="$1"

    [ -n "$name" ] || return 1

    if [ -d "src/modules/$name" ]; then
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
