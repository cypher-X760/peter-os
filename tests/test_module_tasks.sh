#!/data/data/com.termux/files/usr/bin/bash

# Tests for the tasks module

. src/core/loader.sh

TASKS_BACKUP=$(backup_file data/tasks.txt)
DONE_BACKUP=$(backup_file data/completed_tasks.txt)
restore_data() {
    restore_file "$TASKS_BACKUP" data/tasks.txt
    restore_file "$DONE_BACKUP" data/completed_tasks.txt
}
trap restore_data EXIT

: > data/tasks.txt
: > data/completed_tasks.txt

out=$(load_module tasks add "Buy milk")
assert_contains "$out" "Task added" "adds a task"
assert_eq 1 "$(wc -l < data/tasks.txt)" "task is stored"

out=$(load_module tasks list)
assert_contains "$out" "Buy milk" "lists the task"

out=$(load_module tasks "done" 1)
assert_contains "$out" "Task completed" "completes a task"
assert_eq 0 "$(wc -l < data/tasks.txt)" "task leaves the pending list"
assert_eq 1 "$(wc -l < data/completed_tasks.txt)" "task enters the completed list"

out=$(load_module tasks "done" abc 2>&1)
assert_exit_code 1 $? "rejects a non-numeric task number"
assert_contains "$out" "Usage" "explains the usage"

out=$(load_module tasks "done" 99 2>&1)
assert_exit_code 1 $? "rejects a missing task"
assert_contains "$out" "Task not found" "reports a missing task"

restore_data
trap - EXIT
