#!/data/data/com.termux/files/usr/bin/bash

HISTORY_FILE="${HISTORY_FILE:-logs/history.log}"

ensure_history_file() {
    local history_dir
    history_dir=$(dirname "$HISTORY_FILE")
    mkdir -p "$history_dir" || return 1
    touch "$HISTORY_FILE"
}

add_history() {
    ensure_history_file || return 1
    printf '%s\n' "$1" >> "$HISTORY_FILE"
}

show_history() {
    if [ ! -s "$HISTORY_FILE" ]; then
        echo
        echo "No command history."
        return 0
    fi
    echo
    echo "=================================="
    echo "      Command History"
    echo "=================================="
    echo
    nl -w1 -s". " "$HISTORY_FILE"
}

clear_history() {
    ensure_history_file || return 1
    : > "$HISTORY_FILE"
    echo
    echo "History cleared."
}

last_command() {
    if [ ! -s "$HISTORY_FILE" ]; then
        echo
        echo "No command history."
        return 0
    fi
    echo
    echo "Last Command:"
    echo
    tail -1 "$HISTORY_FILE"
}

search_history() {
    if [ ! -s "$HISTORY_FILE" ]; then
        echo "No command history."
        return 0
    fi
    echo
    echo "Search Results"
    echo "--------------"
    grep -i -- "$1" "$HISTORY_FILE"
}
