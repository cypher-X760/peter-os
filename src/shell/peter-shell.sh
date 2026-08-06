#!/data/data/com.termux/files/usr/bin/bash
. src/core/ui.sh
. src/core/history.sh
. src/core/suggestions.sh
. src/core/kernel.sh
show_banner

echo "Type 'help' for commands."
echo "Type 'exit' to quit."
echo

while true
do
    printf "PeterOS> "

    read -r command arguments
FULL_COMMAND="$command"

if [ -n "$arguments" ]; then
    FULL_COMMAND="$command $arguments"
fi

add_history "$FULL_COMMAND"
    case "$command" in
clear)

    show_banner
    echo "Type 'help' for commands."
    echo "Type 'exit' to quit."
    echo
    ;;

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
            kernel_execute "$command" "$arguments"
            ;;
    esac

    echo
done
