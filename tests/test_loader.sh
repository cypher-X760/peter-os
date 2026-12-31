#!/data/data/com.termux/files/usr/bin/bash

# Tests for src/core/loader.sh

. src/core/loader.sh

out=$(load_module no-such-module 2>&1)
assert_exit_code 1 $? "missing module returns an error code"
assert_contains "$out" "not found" "missing module reports an error"

out=$(load_module help)
assert_exit_code 0 $? "loads the help module"
assert_contains "$out" "CYPhERX OS Help" "help module runs"
