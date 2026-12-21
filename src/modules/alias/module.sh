#!/data/data/com.termux/files/usr/bin/bash

case "$1" in
    add)

    if [ -z "$2" ] || [ -z "$3" ]; then
        echo
        echo "Usage:"
        echo "alias add <shortcut> <command>"
        exit
    fi

    echo "$2=$3" >> data/aliases.conf

    echo
    echo "✅ Alias added:"
    echo "$2 -> $3"
    ;;

    list)

        echo
        echo "=================================="
        echo "Aliases"
        echo "=================================="
        echo

        if [ ! -f data/aliases.conf ]; then
            echo "No aliases defined yet."
            echo "Use: alias add <shortcut> <command>"
            exit 0
        fi

        while IFS='=' read -r alias command
        do
            printf "%-10s -> %s\n" "$alias" "$command"
        done < data/aliases.conf
        ;;

    *)

        echo
        echo "Alias Manager"
        echo
        echo "Usage:"
        echo "  alias list"
        ;;

esac
