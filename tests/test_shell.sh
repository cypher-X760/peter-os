#!/data/data/com.termux/files/usr/bin/bash

# Tests for the interactive shell and quote-aware input tokenizer.
. src/core/input.sh

parse_input 'tasks add "Read chapter 5"'
assert_exit_code 0 $? "parses quoted arguments"
assert_eq 3 "${#INPUT[@]}" "quoted phrase remains one argument"
assert_eq "Read chapter 5" "${INPUT[2]}" "quoted phrase preserves spaces"

parse_input "notes add 'two words'"
assert_eq "two words" "${INPUT[2]}" "single-quoted phrase is preserved"

parse_input 'cmd "" tail'
assert_eq 3 "${#INPUT[@]}" "empty quoted argument is retained"
assert_eq "" "${INPUT[1]}" "empty quoted argument remains empty"

parse_input 'cmd "escaped \"quote\""'
assert_eq 'escaped "quote"' "${INPUT[1]}" "escaped quotes work"

parse_input 'cmd "unterminated'
assert_exit_code 2 $? "unmatched quotes are rejected"

# Metacharacters are ordinary data, never evaluated as shell code.
SENTINEL="$TMPDIR/cypherx-os-parser-sentinel"
parse_input "cmd \$(touch '$SENTINEL')"
assert_path_missing "$SENTINEL" "command substitutions are not executed"

out=$(printf 'version\nexit\n' | bash src/shell/cypherx-shell.sh 2>/dev/null)
assert_contains "$out" "CYPhERX OS Version" "version command works"
assert_contains "$out" "Leaving CYPhERX OS" "exit command works"

out=$(printf '' | timeout 10 bash src/shell/cypherx-shell.sh 2>/dev/null)
assert_exit_code 0 $? "exits cleanly on EOF"

out=$(printf 'history last\nexit\n' | bash src/shell/cypherx-shell.sh 2>/dev/null)
assert_contains "$out" "Last Command" "history last works"

out=$(printf 'nosuchcmd\nexit\n' | bash src/shell/cypherx-shell.sh 2>/dev/null)
assert_contains "$out" "Unknown command" "unknown commands are reported"

out=$(printf 'history search CYPhERX OS\nexit\n' | bash src/shell/cypherx-shell.sh 2>/dev/null)
assert_contains "$out" "Search Results" "history search works"

out=$(printf 'about "unterminated\nexit\n' | bash src/shell/cypherx-shell.sh 2>/dev/null)
assert_contains "$out" "Unmatched quote" "interactive shell reports unmatched quotes"
