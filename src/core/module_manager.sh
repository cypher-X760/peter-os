#!/data/data/com.termux/files/usr/bin/bash

. src/core/discovery.sh
. src/core/plugin.sh

show_module_info() {

    MODULE="$1"

    if ! DIR=$(module_dir "$MODULE"); then
        echo "Module not found."
        return 1
    fi

    FILE="$DIR/module.conf"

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
validate_module() {

    MODULE="$1"

    if ! DIR=$(module_dir "$MODULE"); then
        echo "❌ Module directory missing"
        return 1
    fi

    if [ ! -f "$DIR/module.sh" ]; then
        echo "❌ module.sh missing"
        return 1
    fi

    if [ ! -f "$DIR/module.conf" ]; then
        echo "❌ module.conf missing"
        return 1
    fi

    (
        unset NAME VERSION AUTHOR DESCRIPTION

        . "$DIR/module.conf"

        if [ -z "$NAME" ]; then
            echo "❌ NAME missing"
            exit 1
        fi

        if [ -z "$VERSION" ]; then
            echo "❌ VERSION missing"
            exit 1
        fi

        if [ -z "$AUTHOR" ]; then
            echo "❌ AUTHOR missing"
            exit 1
        fi

        if [ -z "$DESCRIPTION" ]; then
            echo "❌ DESCRIPTION missing"
            exit 1
        fi
    )

    if [ $? -ne 0 ]; then
        return 1
    fi

    echo "✔ $MODULE"
    return 0
}
list_modules() {

    echo "=================================="
    echo "      Installed Modules"
    echo "=================================="
    echo

    for module in $(discover_modules)
    do
        CONF="$(module_dir "$module")/module.conf"

        if [ -f "$CONF" ]; then
            . "$CONF"

            printf "%-15s v%s\n" "$NAME" "$VERSION"
        else
            printf "%-15s (No metadata)\n" "$module"
        fi
    done
}
