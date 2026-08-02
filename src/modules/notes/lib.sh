#!/data/data/com.termux/files/usr/bin/bash

notes_summary() {
    COUNT=$(wc -l < data/notes.txt)
    echo "$COUNT saved"
}
