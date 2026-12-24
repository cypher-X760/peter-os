#!/data/data/com.termux/files/usr/bin/bash

TMP_HISTORY=$(mktemp -d)
HISTORY_FILE="$TMP_HISTORY/not-created-yet/logs/history.log"
. src/core/history.sh

add_history "tasks add Read chapter 5"
assert_exit_code 0 $? "history creates its directory automatically"
assert_file_exists "$HISTORY_FILE" "history file is created on first write"
assert_eq "tasks add Read chapter 5" "$(cat "$HISTORY_FILE")" "history stores the command"
last=$(last_command)
assert_contains "$last" "Read chapter 5" "last command reads fresh history"
clear_history >/dev/null
assert_eq 0 "$(wc -l < "$HISTORY_FILE")" "history can be cleared"
rm -rf "$TMP_HISTORY"
