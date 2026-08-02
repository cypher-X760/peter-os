#!/data/data/com.termux/files/usr/bin/bash

storage_summary() {
    df -h "$HOME" | awk 'NR==2 {print $4 " free"}'
}
