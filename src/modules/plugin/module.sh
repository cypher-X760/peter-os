#!/data/data/com.termux/files/usr/bin/bash

. src/core/plugin.sh

show_usage() {
    echo "=================================="
    echo "      Peter OS Plugins"
    echo "=================================="
    echo
    echo "Plugin directory: $PLUGIN_DIR"
    echo
    echo "Usage:"
    echo "  peter plugin list"
    echo "  peter plugin info <name>"
    echo "  peter plugin enable <name>"
    echo "  peter plugin disable <name>"
    echo
    echo "A plugin is a directory containing module.sh and module.conf."
    echo "Drop one into $PLUGIN_DIR to make it available."
}

list_plugins() {
    local dir name state

    if [ ! -d "$PLUGIN_DIR" ] || [ -z "$(ls -A "$PLUGIN_DIR" 2>/dev/null)" ]; then
        echo "No plugins installed."
        echo "Plugin directory: $PLUGIN_DIR"
        return 0
    fi

    echo "=================================="
    echo "      Installed Plugins"
    echo "=================================="
    echo

    for dir in "$PLUGIN_DIR"/*
    do
        [ -d "$dir" ] || continue
        name=$(basename "$dir")

        if plugin_enabled "$name"; then
            state="enabled"
        else
            state="disabled"
        fi

        if [ -d "src/modules/$name" ]; then
            printf "%-15s %s (shadowed by core module)\n" "$name" "$state"
        else
            printf "%-15s %s\n" "$name" "$state"
        fi
    done
}

case "$1" in
    list)
        list_plugins
        ;;
    info)
        if [ -z "$2" ]; then
            echo "Usage: peter plugin info <name>"
            exit 1
        fi

        if ! plugin_exists "$2"; then
            echo "❌ Plugin not found: $2"
            exit 1
        fi

        (
            unset NAME VERSION AUTHOR DESCRIPTION
            . "$PLUGIN_DIR/$2/module.conf"

            echo "=================================="
            echo "Plugin Information"
            echo "=================================="
            echo
            echo "Name        : $NAME"
            echo "Version     : $VERSION"
            echo "Author      : $AUTHOR"
            echo "Description : $DESCRIPTION"
            echo "Path        : $PLUGIN_DIR/$2"
            echo "State       : $(plugin_enabled "$2" && echo enabled || echo disabled)"
        )
        ;;
    enable)
        if [ -z "$2" ]; then
            echo "Usage: peter plugin enable <name>"
            exit 1
        fi

        enable_plugin "$2" && echo "✅ Plugin enabled: $2"
        ;;
    disable)
        if [ -z "$2" ]; then
            echo "Usage: peter plugin disable <name>"
            exit 1
        fi

        disable_plugin "$2" && echo "✅ Plugin disabled: $2"
        ;;
    *)
        show_usage
        ;;
esac
