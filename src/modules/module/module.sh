#!/data/data/com.termux/files/usr/bin/bash

. src/core/module_manager.sh

case "$1" in

    info)

        if [ -z "$2" ]; then
            echo "Usage:"
            echo "  peter module info <module>"
            exit 1
        fi

        show_module_info "$2"
        ;;
list)

    list_modules
    ;;

    *)

        echo "Peter OS Module Manager"
        echo
        echo "Available commands:"
        echo "  module info <module>"
echo "  module list"
echo "  module info <module>"
        ;;
esac
