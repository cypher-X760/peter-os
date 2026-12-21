#!/data/data/com.termux/files/usr/bin/bash

# Tests for src/core/theme.sh

. src/core/theme.sh

TMP_CONFIG=$(mktemp)
printf 'THEME=default\n' > "$TMP_CONFIG"
CONFIG_FILE="$TMP_CONFIG"

load_theme
assert_eq "default" "$THEME" "loads the configured theme"
assert_eq $'\033[1;36m' "$HEADER" "default theme sets HEADER"

printf 'THEME=cyber\n' > "$TMP_CONFIG"
load_theme
assert_eq "cyber" "$THEME" "loads the cyber theme"
assert_eq $'\033[1;35m' "$HEADER" "cyber theme sets HEADER"

printf 'THEME=nope\n' > "$TMP_CONFIG"
WARN_FILE=$(mktemp)
load_theme > "$WARN_FILE" 2>&1
warning=$(cat "$WARN_FILE")
assert_contains "$warning" "Unknown theme" "unknown theme warns"
assert_eq $'\033[1;36m' "$HEADER" "unknown theme falls back to default"

rm -f "$TMP_CONFIG" "$WARN_FILE"
