#!/data/data/com.termux/files/usr/bin/bash

storage_summary() {
    df -h "$HOME" | awk 'NR==2 {print $4 " free"}'
}

storage_free_gb() {
    df -k . | awk 'NR==2 {print int($4/1024/1024)}'
}
