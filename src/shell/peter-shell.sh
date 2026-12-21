#!/data/data/com.termux/files/usr/bin/bash
. src/core/ui.sh
. src/core/history.sh
. src/core/suggestions.sh
. src/core/kernel.sh
. src/core/theme.sh

load_theme

show_banner

echo "Type 'help' for commands."
echo "Type 'exit' to quit."
echo

while true
do
    printf "${PROMPT_COLOR}PeterOS>${RESET} "

    if ! read -ra INPUT; then
        break
    fi

    cmd="${INPUT[0]}"
    arguments="${INPUT[*]:1}"
    FULL_COMMAND="${INPUT[*]}"

    add_history "$FULL_COMMAND"

    case "$cmd" in
        exit)
            echo
            echo "Leaving Peter OS..."
            break
            ;;
        version)
            echo
            echo "Peter OS Version $(cat VERSION)"
            ;;
        about)
            echo
            echo "=================================="
            echo "About Peter OS"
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
            case "$arguments" in
                "")
                    show_history
                    ;;
                clear)
                    clear_history
                    ;;
                last)
                    last_command
                    ;;
                search)
                    echo
                    echo "Usage:"
                    echo "history search <text>"
                    ;;
                search*)
                    TEXT=${arguments#search }
                    search_history "$TEXT"
                    ;;
                *)
                    echo "Unknown history command."
                    ;;
            esac
            ;;
        *)
            kernel_execute "${INPUT[@]}"
            ;;
    esac

    echo
done
