#!/data/data/com.termux/files/usr/bin/bash

. src/core/discovery.sh

suggest_commands() {

    local input="$1"
    local found=0
    local name

    echo
    echo "Did you mean?"
    echo

    for name in $(discover_modules)
    do
        # Starts with same first letter
        if [[ "${name:0:1}" == "${input:0:1}" ]]; then
            echo " • $name"
            found=1
        fi
    done

    if [ "$found" -eq 0 ]; then
        echo " No similar commands found."
    fi

    echo
    echo "Type 'help' to see available commands."
}
