#!/data/data/com.termux/files/usr/bin/bash

. src/core/plugin.sh

# List every available command: core modules first, then plugins.
# A plugin with the same name as a core module is shadowed by it.
discover_modules() {
    local module_dir name plugin

    for module_dir in src/modules/*
    do
        [ -d "$module_dir" ] || continue
        [ -f "$module_dir/module.sh" ] || continue

        basename "$module_dir"
    done

    for plugin in $(discover_plugins)
    do
        [ -d "src/modules/$plugin" ] && continue
        echo "$plugin"
    done
}
