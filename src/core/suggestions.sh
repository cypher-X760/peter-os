#!/data/data/com.termux/files/usr/bin/bash

suggest_commands() {

    local input="$1"
    local found=0

    echo
    echo "Did you mean?"
    echo

    for module in src/modules/*
    do
        name=$(basename "$module")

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
