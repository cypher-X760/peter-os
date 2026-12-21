#!/data/data/com.termux/files/usr/bin/bash

notes_count() {
    if [ -f data/notes.txt ]; then
        wc -l < data/notes.txt
    else
        echo 0
    fi
}

notes_summary() {
    echo "$(notes_count) saved"
}
