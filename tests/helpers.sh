#!/data/data/com.termux/files/usr/bin/bash

# Shared helpers for the Peter OS test suite.

TESTS_RUN=0
TESTS_PASSED=0
TESTS_FAILED=0

reset_counts() {
    TESTS_RUN=0
    TESTS_PASSED=0
    TESTS_FAILED=0
}

assert_eq() {
    local expected="$1"
    local actual="$2"
    local message="${3:-values differ}"

    TESTS_RUN=$((TESTS_RUN + 1))

    if [ "$expected" = "$actual" ]; then
        TESTS_PASSED=$((TESTS_PASSED + 1))
        echo "  ✔ $message"
    else
        TESTS_FAILED=$((TESTS_FAILED + 1))
        echo "  ✘ $message"
        echo "      expected: [$expected]"
        echo "      actual:   [$actual]"
    fi
}

assert_contains() {
    local haystack="$1"
    local needle="$2"
    local message="${3:-output contains '$needle'}"

    TESTS_RUN=$((TESTS_RUN + 1))

    case "$haystack" in
        *"$needle"*)
            TESTS_PASSED=$((TESTS_PASSED + 1))
            echo "  ✔ $message"
            ;;
        *)
            TESTS_FAILED=$((TESTS_FAILED + 1))
            echo "  ✘ $message"
            echo "      missing: [$needle]"
            echo "      in:      [$haystack]"
            ;;
    esac
}

assert_exit_code() {
    local expected="$1"
    local actual="$2"
    local message="${3:-exit code}"

    assert_eq "$expected" "$actual" "$message"
}
