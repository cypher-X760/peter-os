#!/data/data/com.termux/files/usr/bin/bash

tasks_count() {
    if [ -f data/tasks.txt ]; then
        wc -l < data/tasks.txt
    else
        echo 0
    fi
}

tasks_summary() {
    echo "$(tasks_count) pending"
}
