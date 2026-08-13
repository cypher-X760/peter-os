#!/data/data/com.termux/files/usr/bin/bash

discover_modules() {
    for module_dir in src/modules/*; do
        [ -d "$module_dir" ] || continue
        [ -f "$module_dir/module.sh" ] || continue

        basename "$module_dir"
    done
}
