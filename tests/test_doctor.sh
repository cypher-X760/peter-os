#!/data/data/com.termux/files/usr/bin/bash

TMP_DOCTOR=$(mktemp -d)
mkdir -p "$TMP_DOCTOR/src/core" "$TMP_DOCTOR/src/modules/doctor" "$TMP_DOCTOR/data" "$TMP_DOCTOR/docs"
cp src/core/plugin.sh src/core/discovery.sh src/core/config.sh "$TMP_DOCTOR/src/core/"
cp src/modules/doctor/module.sh "$TMP_DOCTOR/src/modules/doctor/"
touch "$TMP_DOCTOR/VERSION" "$TMP_DOCTOR/src/core/logger.sh" "$TMP_DOCTOR/src/core/loader.sh" "$TMP_DOCTOR/src/core/parser.sh"

out=$(cd "$TMP_DOCTOR" && bash src/modules/doctor/module.sh 2>&1)
assert_exit_code 0 $? "Doctor exits successfully on a healthy fresh install"
assert_contains "$out" "System Healthy" "Doctor reports a healthy fresh install"
assert_contains "$out" "not created yet" "missing optional data files are informational"

rm -f "$TMP_DOCTOR/VERSION"
out=$(cd "$TMP_DOCTOR" && bash src/modules/doctor/module.sh 2>&1)
assert_exit_code 1 $? "Doctor returns nonzero when a required check fails"
assert_contains "$out" "Problems Detected" "Doctor reports detected problems"
rm -rf "$TMP_DOCTOR"
