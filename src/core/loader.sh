#!/data/data/com.termux/files/usr/bin/bash

load_module() {
    local module="$1"
    local module_path="src/modules/$module/module.sh"

    if [ ! -f "$module_path" ]; then
        echo "Error: Module '$module' not found." >&2
        return 1
    fi

    source "$module_path" "${@:2}"
}
