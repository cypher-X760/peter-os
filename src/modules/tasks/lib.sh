#!/data/data/com.termux/files/usr/bin/bash

tasks_summary() {
    wc -l < data/tasks.txt | awk '{print $1 " pending"}'
}
