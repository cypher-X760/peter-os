#!/data/data/com.termux/files/usr/bin/bash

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

    # Peter OS modules
    [ -d "src/modules/$cmd" ]
}
