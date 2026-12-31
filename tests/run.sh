#!/data/data/com.termux/files/usr/bin/bash
# shellcheck disable=SC1090

# CYPhERX OS test runner.
# Usage: bash tests/run.sh

cd "$(dirname "$0")/.." || exit 1
# Tests write into data/, which does not exist in a fresh clone.
mkdir -p data || exit 1
. tests/helpers.sh

total_passed=0
total_failed=0
failed_files=0

for test_file in tests/test_*.sh
do
    echo
    echo "▶ $(basename "$test_file")"

    reset_counts
    . "$test_file"

    total_passed=$((total_passed + TESTS_PASSED))
    total_failed=$((total_failed + TESTS_FAILED))

    if [ "$TESTS_FAILED" -gt 0 ]; then
        failed_files=$((failed_files + 1))
    fi
done

echo
echo "=================================="
echo "  $total_passed passed, $total_failed failed ($failed_files file(s) with failures)"
echo "=================================="

[ "$total_failed" -eq 0 ]
