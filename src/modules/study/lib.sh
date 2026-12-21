#!/data/data/com.termux/files/usr/bin/bash

study_summary() {
    if [ -f data/study.txt ] && [ -s data/study.txt ]; then
        head -1 data/study.txt
    else
        echo "No study entries"
    fi
}
