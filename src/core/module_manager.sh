#!/data/data/com.termux/files/usr/bin/bash

. src/core/discovery.sh

show_module_info() {

    MODULE="$1"
    FILE="src/modules/$MODULE/module.conf"

    if [ ! -f "$FILE" ]; then
        echo "Module not found."
        return 1
    fi

    . "$FILE"

    echo "=================================="
    echo "Module Information"
    echo "=================================="
    echo
    echo "Name        : $NAME"
    echo "Version     : $VERSION"
    echo "Author      : $AUTHOR"
    echo "Description : $DESCRIPTION"
}
list_modules() {

    echo "=================================="
    echo "      Installed Modules"
    echo "=================================="
    echo

    for module in $(discover_modules)
    do
        CONF="src/modules/$module/module.conf"

        if [ -f "$CONF" ]; then
            . "$CONF"

            printf "%-15s v%s\n" "$NAME" "$VERSION"
        else
            printf "%-15s (No metadata)\n" "$module"
        fi
    done
}
