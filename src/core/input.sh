#!/data/data/com.termux/files/usr/bin/bash

# Tokenize one interactive command line without eval or shell expansion.
# Results are returned in the global INPUT array.
parse_input() {
    local input="${1:-}"
    local char quote=""
    local token=""
    local started=0
    local escaped=0
    local i

    INPUT=()

    for ((i = 0; i < ${#input}; i++)); do
        char="${input:i:1}"

        if [ "$escaped" -eq 1 ]; then
            token+="$char"
            started=1
            escaped=0
            continue
        fi

        if [ "$quote" = "'" ]; then
            if [ "$char" = "'" ]; then quote=""; else token+="$char"; fi
            started=1
            continue
        fi

        if [ "$quote" = '"' ]; then
            case "$char" in
                '"') quote="" ;;
                '\\')
                    if [ "$((i + 1))" -lt "${#input}" ]; then
                        local next="${input:i+1:1}"
                        case "$next" in
                            '"'|'\\') escaped=1 ;;
                            *) token+='\\' ;;
                        esac
                    else token+='\\'; fi
                    ;;
                *) token+="$char" ;;
            esac
            started=1
            continue
        fi

        case "$char" in
            "'"|'"') quote="$char"; started=1 ;;
            '\\') escaped=1; started=1 ;;
            ' '|$'\t'|$'\r'|$'\n')
                if [ "$started" -eq 1 ]; then
                    INPUT+=("$token")
                    token=""
                    started=0
                fi
                ;;
            *) token+="$char"; started=1 ;;
        esac
    done

    if [ -n "$quote" ]; then INPUT=(); return 2; fi
    if [ "$escaped" -eq 1 ]; then token+='\\'; started=1; fi
    if [ "$started" -eq 1 ]; then INPUT+=("$token"); fi
    return 0
}
