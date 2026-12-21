#!/data/data/com.termux/files/usr/bin/bash

# Tests for src/core/ui.sh

. src/core/ui.sh

TMP_CONFIG=$(mktemp)
printf 'USERNAME=Peter\nTHEME=default\n' > "$TMP_CONFIG"
CONFIG_FILE="$TMP_CONFIG"

assert_eq "Peter" "$(current_user)" "current_user reads the configuration"

MISSING_CONFIG=$(mktemp)
rm -f "$MISSING_CONFIG"
CONFIG_FILE="$MISSING_CONFIG"
assert_eq "User" "$(current_user)" "current_user falls back when unset"

rm -f "$TMP_CONFIG"

out=$(print_header "Test Header")
assert_contains "$out" "Test Header" "print_header prints the title"

HEADER=$'\033[1;36m'
out=$(print_success "done")
assert_contains "$out" "done" "print_success prints the message"

out=$(print_error "broken")
assert_contains "$out" "broken" "print_error prints the message"
