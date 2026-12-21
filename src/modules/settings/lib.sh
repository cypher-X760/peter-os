#!/data/data/com.termux/files/usr/bin/bash

. src/core/config.sh

# Backwards-compatible setting helpers used by other modules.

get_setting() {
    get_config "$1"
}

set_setting() {
    set_config "$1" "$2"
}
