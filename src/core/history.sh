#!/data/data/com.termux/files/usr/bin/bash

HISTORY_FILE="logs/history.log"

add_history() {
    echo "$1" >> "$HISTORY_FILE"
}

show_history() {

    if [ ! -s "$HISTORY_FILE" ]; then
        echo
        echo "No command history."
        return
    fi

    echo
    echo "=================================="
    echo "      Command History"
    echo "=================================="
    echo

    nl -w1 -s". " "$HISTORY_FILE"
}
clear_history() {

    : > "$HISTORY_FILE"

    echo
    echo "History cleared."
}

last_command() {

    echo
    echo "Last Command:"
    echo

    tail -1 "$HISTORY_FILE"
}

search_history() {

    echo
    echo "Search Results"
    echo "--------------"

    grep -i "$1" "$HISTORY_FILE"
}
