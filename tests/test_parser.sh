#!/data/data/com.termux/files/usr/bin/bash

# Tests for src/core/parser.sh

. src/core/parser.sh

for cmd in exit clear cls version about history
do
    has_command "$cmd"
    assert_exit_code 0 $? "builtin '$cmd' is a command"
done

has_command ""
assert_exit_code 1 $? "empty command is rejected"

has_command no-such-command
assert_exit_code 1 $? "unknown command is rejected"

has_command settings
assert_exit_code 0 $? "module 'settings' is a command"

has_command tasks
assert_exit_code 0 $? "module 'tasks' is a command"
