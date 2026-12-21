#!/data/data/com.termux/files/usr/bin/bash

# Tests for the notes module

. src/core/loader.sh

NOTES_BACKUP=$(backup_file data/notes.txt)
restore_data() {
    restore_file "$NOTES_BACKUP" data/notes.txt
}
trap restore_data EXIT

: > data/notes.txt

out=$(load_module notes list)
assert_contains "$out" "No notes saved" "handles an empty notes list"

out=$(load_module notes add "Study Linux")
assert_contains "$out" "Note saved" "adds a note"
assert_eq 1 "$(wc -l < data/notes.txt)" "note is stored"

out=$(load_module notes list)
assert_contains "$out" "Study Linux" "lists the note"

out=$(load_module notes search "Linux")
assert_contains "$out" "Study Linux" "finds a note by keyword"

out=$(load_module notes search "zzz")
assert_contains "$out" "No matching notes" "reports no matches"

restore_data
trap - EXIT
