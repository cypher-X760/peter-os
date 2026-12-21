#!/data/data/com.termux/files/usr/bin/bash

# Tests for src/core/discovery.sh

. src/core/discovery.sh

modules=$(discover_modules)

for expected in settings tasks notes dashboard
do
    assert_contains "$modules" "$expected" "discovers $expected"
done

all_have_module_sh=1
for module in $modules
do
    [ -f "src/modules/$module/module.sh" ] || all_have_module_sh=0
done
assert_eq 1 "$all_have_module_sh" "every discovered module has module.sh"

expected_count=$(find src/modules -mindepth 1 -maxdepth 1 -type d | wc -l)
actual_count=$(echo "$modules" | wc -l)
assert_eq "$expected_count" "$actual_count" "discovers every module directory"
