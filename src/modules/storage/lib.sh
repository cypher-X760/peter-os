#!/data/data/com.termux/files/usr/bin/bash

storage_summary() {
    df -h "$HOME" | awk 'NR==2 {print $4 " free"}'
}
storage_free_gb() {
    df -h . | awk 'NR==2 {gsub("G","",$4); print int($4)}'
}
