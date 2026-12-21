#!/data/data/com.termux/files/usr/bin/bash

# Tests for src/core/config.sh

. src/core/config.sh

TMP_CONFIG=$(mktemp)
printf 'USERNAME=Peter\nTHEME=default\n' > "$TMP_CONFIG"
CONFIG_FILE="$TMP_CONFIG"

assert_eq "Peter" "$(get_config USERNAME)" "reads an existing key"
assert_eq "default" "$(get_config THEME)" "reads the theme key"

get_config MISSING >/dev/null
assert_exit_code 1 $? "missing key returns 1"
assert_eq "" "$(get_config MISSING)" "missing key is empty"

set_config USERNAME "Alice"
assert_eq "Alice" "$(get_config USERNAME)" "set_config replaces a value"
assert_eq 2 "$(wc -l < "$TMP_CONFIG")" "replace keeps the file size stable"

set_config NEW_KEY "hello"
assert_eq "hello" "$(get_config NEW_KEY)" "set_config appends new keys"

set_config PATH_LIKE 'a&b|c\d'
assert_eq 'a&b|c\d' "$(get_config PATH_LIKE)" "sed special characters survive"

out=$(set_config "bad key" value)
assert_exit_code 1 $? "invalid key is rejected"
assert_contains "$out" "❌" "invalid key reports an error"

out=$(set_config GOOD_KEY "")
assert_exit_code 1 $? "empty value is rejected"

rm -f "$TMP_CONFIG"

CONFIG_FILE=$(mktemp)
rm -f "$CONFIG_FILE"

get_config ANY >/dev/null
assert_exit_code 1 $? "missing file returns 1"

set_config ANY value
assert_eq "value" "$(get_config ANY)" "set_config creates a missing file"

rm -f "$CONFIG_FILE"
