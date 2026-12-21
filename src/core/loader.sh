#!/data/data/com.termux/files/usr/bin/bash

. src/core/plugin.sh

load_module() {
    local module="$1"
    local dir

    if ! dir=$(module_dir "$module"); then
        echo "Error: Module '$module' not found." >&2
        return 1
    fi

    shift
    source "$dir/module.sh" "$@"
}
