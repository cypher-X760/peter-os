#!/data/data/com.termux/files/usr/bin/bash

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
        echo "=================================="
        echo "    Peter OS Package Manager"
        echo "=================================="
        echo
        echo "Usage:"
        echo "  peter pkg list"
        echo "  peter pkg install <path>"
        echo "  peter pkg remove <name>"
        echo
        echo "Install from a plugin directory or a .tar.gz archive."
        echo "Installed plugins live in $PLUGIN_DIR."
        ;;
esac
