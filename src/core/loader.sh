#!/data/data/com.termux/files/usr/bin/bash

load_module() {
    MODULE="$1"
    MODULE_PATH="src/modules/$MODULE/module.sh"

    if [ -f "$MODULE_PATH" ]; then
        source "$MODULE_PATH" "${@:2}"
    else
        echo "Error: Module '$MODULE' not found."
    fi
}
