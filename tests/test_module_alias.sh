#!/data/data/com.termux/files/usr/bin/bash

# Tests for the alias module

. src/core/loader.sh

ALIASES_BACKUP=$(backup_file data/aliases.conf)
restore_data() {
    restore_file "$ALIASES_BACKUP" data/aliases.conf
}
trap restore_data EXIT

: > data/aliases.conf

out=$(load_module alias list)
assert_contains "$out" "No aliases defined" "handles an empty alias list"

out=$(load_module alias add foo bar)
assert_contains "$out" "Alias added" "adds an alias"

out=$(load_module alias list)
assert_contains "$out" "foo" "lists the alias"
assert_contains "$out" "bar" "lists the alias command"

out=$(load_module alias add)
assert_contains "$out" "Usage" "explains missing arguments"

restore_data
trap - EXIT
