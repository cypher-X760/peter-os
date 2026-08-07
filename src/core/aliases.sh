#!/data/data/com.termux/files/usr/bin/bash

resolve_alias() {

    local command="$1"

    if [ -f data/aliases.conf ]; then

        while IFS='=' read -r alias actual
        do
            [ "$command" = "$alias" ] && {
                echo "$actual"
                return
            }
        done < data/aliases.conf

    fi

    echo "$command"
}
