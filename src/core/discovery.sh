#!/data/data/com.termux/files/usr/bin/bash

discover_modules() {
    for module in src/modules/*; do
        basename "$module"
    done
}
