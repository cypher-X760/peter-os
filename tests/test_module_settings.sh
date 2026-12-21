#!/data/data/com.termux/files/usr/bin/bash

# Tests for the settings module

. src/core/loader.sh

TMP_CONFIG=$(mktemp)
printf 'USERNAME=Peter\nTHEME=default\n' > "$TMP_CONFIG"
CONFIG_FILE="$TMP_CONFIG"
export CONFIG_FILE

out=$(load_module settings get USERNAME)
assert_eq "Peter" "$out" "reads a setting"

out=$(load_module settings set USERNAME Alice)
assert_contains "$out" "saved" "reports a saved setting"
assert_eq "Alice" "$(get_config USERNAME)" "setting is written"

out=$(load_module settings theme)
assert_contains "$out" "default (active)" "lists themes with the active one"

load_module settings theme cyber >/dev/null
assert_eq "cyber" "$(get_config THEME)" "switches the theme"

out=$(load_module settings theme nope 2>&1)
assert_exit_code 1 $? "rejects an unknown theme"
assert_contains "$out" "Unknown theme" "explains an unknown theme"

rm -f "$TMP_CONFIG"
