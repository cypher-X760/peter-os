#!/data/data/com.termux/files/usr/bin/bash

. src/core/plugin.sh

has_command() {

    local cmd="$1"

    # Empty commands are invalid
    [ -n "$cmd" ] || return 1

    # Built-in shell commands
    case "$cmd" in
        exit|clear|cls|version|about|history)
            return 0
            ;;
    esac

    # CYPhERX OS modules and plugins
    module_exists "$cmd"
}
