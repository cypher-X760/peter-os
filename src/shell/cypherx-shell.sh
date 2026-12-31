#!/data/data/com.termux/files/usr/bin/bash
. src/core/ui.sh
. src/core/history.sh
. src/core/suggestions.sh
. src/core/kernel.sh
. src/core/input.sh
. src/core/theme.sh

load_theme
show_banner

echo "Type 'help' for commands."
echo "Type 'exit' to quit."
echo

while true
do
    printf "${PROMPT_COLOR}CYPhERX>${RESET} "
    if ! IFS= read -r LINE; then break; fi

    if ! parse_input "$LINE"; then
        echo "❌ Unmatched quote. Command not executed."
        echo
        continue
    fi
    [ "${#INPUT[@]}" -gt 0 ] || continue

    cmd="${INPUT[0]}"
    FULL_COMMAND=$(printf '%s ' "${INPUT[@]}")
    FULL_COMMAND="${FULL_COMMAND% }"
    add_history "$FULL_COMMAND"

    case "$cmd" in
        exit)
            echo
            echo "Leaving CYPhERX OS..."
            break
            ;;
        version)
            echo
            echo "CYPhERX OS Version $(cat VERSION)"
            ;;
        about)
            echo
            echo "=================================="
            echo "About CYPhERX OS"
            echo "=================================="
            echo
            echo "Developer : Peter Mbui"
            echo "Language  : Bash"
            echo "Platform  : Linux / Termux"
            echo "Purpose   : Personal Operating Environment"
            ;;
        clear|cls)
            show_banner
            echo "Type 'help' for commands."
            echo "Type 'exit' to quit."
            echo
            ;;
        history)
            case "${INPUT[1]:-}" in
                "")
                    [ "${#INPUT[@]}" -eq 1 ] && show_history || echo "Unknown history command."
                    ;;
                clear)
                    [ "${#INPUT[@]}" -eq 2 ] && clear_history || echo "Usage: history clear"
                    ;;
                last)
                    [ "${#INPUT[@]}" -eq 2 ] && last_command || echo "Usage: history last"
                    ;;
                search)
                    if [ "${#INPUT[@]}" -lt 3 ]; then
                        echo "Usage: history search <text>"
                    else
                        TEXT="${INPUT[*]:2}"
                        search_history "$TEXT"
                    fi
                    ;;
                *) echo "Unknown history command." ;;
            esac
            ;;
        *) kernel_execute "${INPUT[@]}" ;;
    esac
    echo
done
