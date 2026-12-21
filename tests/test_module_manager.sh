#!/data/data/com.termux/files/usr/bin/bash

# Tests for src/core/module_manager.sh

. src/core/module_manager.sh

out=$(validate_module settings)
assert_exit_code 0 $? "validates the settings module"
assert_contains "$out" "✔ settings" "reports a valid module"

out=$(validate_module no-such-module)
assert_exit_code 1 $? "rejects a missing module"

out=$(show_module_info settings)
assert_contains "$out" "Settings" "shows the module name"
assert_contains "$out" "1.0" "shows the module version"
assert_contains "$out" "Peter Mbui" "shows the module author"

out=$(list_modules)
assert_contains "$out" "Dashboard" "lists modules with metadata"
assert_contains "$out" "Settings" "lists the settings module"
