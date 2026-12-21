#!/data/data/com.termux/files/usr/bin/bash

# Tests for the interactive shell

out=$(printf 'version\nexit\n' | bash src/shell/peter-shell.sh 2>/dev/null)
assert_contains "$out" "Peter OS Version" "version command works"
assert_contains "$out" "Leaving Peter OS" "exit command works"

out=$(printf '' | timeout 10 bash src/shell/peter-shell.sh 2>/dev/null)
assert_exit_code 0 $? "exits cleanly on EOF"

out=$(printf 'history last\nexit\n' | bash src/shell/peter-shell.sh 2>/dev/null)
assert_contains "$out" "Last Command" "history last works"

out=$(printf 'nosuchcmd\nexit\n' | bash src/shell/peter-shell.sh 2>/dev/null)
assert_contains "$out" "Unknown command" "unknown commands are reported"

out=$(printf 'history search Peter\nexit\n' | bash src/shell/peter-shell.sh 2>/dev/null)
assert_contains "$out" "Search Results" "history search works"
