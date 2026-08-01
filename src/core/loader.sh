#!/data/data/com.termux/files/usr/bin/bash

load_module() {
    MODULE_PATH="src/modules/$1/module.sh"

    if [ -f "$MODULE_PATH" ]; then
        bash "$MODULE_PATH"
    else
        echo "Error: Module '$1' not found."
    fi
}
