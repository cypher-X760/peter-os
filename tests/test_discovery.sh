#!/data/data/com.termux/files/usr/bin/bash

# Tests for src/core/discovery.sh

. src/core/discovery.sh

modules=$(discover_modules)

for expected in settings tasks notes dashboard plugin
do
    assert_contains "$modules" "$expected" "discovers $expected"
done

all_resolvable=1
for module in $modules
do
    module_dir "$module" >/dev/null || all_resolvable=0
done
assert_eq 1 "$all_resolvable" "every discovered module resolves to a directory"

duplicates=$(echo "$modules" | sort | uniq -d)
assert_eq "" "$duplicates" "no duplicate modules"

for dir in src/modules/*
do
    [ -d "$dir" ] || continue
    assert_contains "$modules" "$(basename "$dir")" "core module $(basename "$dir") is discovered"
done
