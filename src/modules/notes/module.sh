#!/data/data/com.termux/files/usr/bin/bash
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
    echo "=================================="
    echo "        Peter OS Notes"
    echo "=================================="
    echo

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

    echo "=================================="
    echo "      Search Results"
    echo "=================================="
    if grep -qi "$2" data/notes.txt; then

    grep -i "$2" data/notes.txt | while IFS="|" read -r DATE NOTE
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
    echo "Peter OS Notes"
    echo
    echo "Available commands:"
    echo '  notes add "Your note"'
    echo "  notes list"
    echo '  notes search "keyword"'
    ;;
esac
