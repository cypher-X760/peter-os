#!/data/data/com.termux/files/usr/bin/bash

. src/core/ui.sh

. src/core/package.sh

case "$1" in
    list)
        package_list
        ;;
    install)
        package_install "$2"
        ;;
    remove)
        package_remove "$2"
        ;;
    *)
        print_header "CYPhERX OS Package Manager"
        echo "Usage:"
        echo "  cypherx pkg list"
        echo "  cypherx pkg install <path>"
        echo "  cypherx pkg remove <name>"
        echo
        echo "Install from a plugin directory or a .tar.gz archive."
        echo "Installed plugins live in $PLUGIN_DIR."
        ;;
esac
