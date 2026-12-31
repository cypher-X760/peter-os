#!/data/data/com.termux/files/usr/bin/bash
. src/core/ui.sh
. src/core/logger.sh
case "$1" in

    add)
        if [ -z "$2" ]; then
            echo "Usage:"
            echo '  notes add "Your note"'
            exit 1
        fi

        DATE=$(date +"%Y-%m-%d")

        echo "$DATE|$2" >> data/notes.txt

        echo "Note saved."
        ;;
list)
    print_header "CYPhERX OS Notes"

    if [ ! -s data/notes.txt ]; then
        echo "No notes saved yet."
        exit 0
    fi

    while IFS="|" read -r DATE NOTE
    do
        echo "[$DATE]"
        echo "$NOTE"
        echo
    done < data/notes.txt
    ;;
search)
    if [ -z "$2" ]; then
        echo "Usage:"
        echo '  notes search "keyword"'
        exit 1
    fi

    print_header "Search Results"

    if [ ! -s data/notes.txt ]; then
        log_warn "No notes to search"
        echo "No notes saved yet."
        exit 0
    fi

    if grep -Fqi -- "$2" data/notes.txt; then

    grep -Fi -- "$2" data/notes.txt | while IFS="|" read -r DATE NOTE
    do
        echo "[$DATE]"
        echo "$NOTE"
        echo
    done

    log_info "Note search: $2"

else

    log_warn "No notes found for: $2"
    echo "No matching notes found."

fi
;;

*)
    echo "CYPhERX OS Notes"
    echo
    echo "Available commands:"
    echo '  notes add "Your note"'
    echo "  notes list"
    echo '  notes search "keyword"'
    ;;
esac
