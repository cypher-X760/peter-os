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

# Validate a module directory (core module or plugin source).
# Prints only errors; returns 0 when the directory is a valid module.
validate_module_dir() {

    local dir="$1"
    local name version author description

    if [ ! -d "$dir" ]; then
        echo "❌ Module directory missing"
        return 1
    fi

    if [ ! -f "$dir/module.sh" ]; then
        echo "❌ module.sh missing"
        return 1
    fi

    if [ ! -f "$dir/module.conf" ]; then
        echo "❌ module.conf missing"
        return 1
    fi

    (
        unset NAME VERSION AUTHOR DESCRIPTION

        . "$dir/module.conf"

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

    return $?
}

validate_module() {

    MODULE="$1"

    if ! DIR=$(module_dir "$MODULE"); then
        echo "❌ Module directory missing"
        return 1
    fi

    validate_module_dir "$DIR" || return 1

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
            info=$(
                unset NAME VERSION
                . "$CONF"
                printf "%-15s v%s" "$NAME" "$VERSION"
            )
            echo "$info"
        else
            printf "%-15s (No metadata)\n" "$module"
        fi
    done
}
