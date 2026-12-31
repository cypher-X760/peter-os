#!/data/data/com.termux/files/usr/bin/bash

# =====================================================
# CYPhERX OS Core Logger
# -----------------------------------------------------
# Central logging service used by every module.
#
# Format:
# YYYY-MM-DD HH:MM:SS LEVEL Message
#
# Example:
# 2026-08-02 09:38:13 INFO Task added: Study Bash
# =====================================================

readonly LOG_DIR="logs"
readonly LOG_FILE="$LOG_DIR/cypherx.log"

# -----------------------------------------------------
# Ensure the logging environment exists.
# -----------------------------------------------------
init_logger() {
    mkdir -p "$LOG_DIR"
    touch "$LOG_FILE"
}

# -----------------------------------------------------
# Internal logging function.
# Modules should normally use log_info(),
# log_warn(), or log_error().
# -----------------------------------------------------
log_message() {
    local level="$1"
    local message="$2"
    local timestamp

    timestamp=$(date "+%Y-%m-%d %H:%M:%S")

    printf "%s %-5s %s\n" \
        "$timestamp" \
        "$level" \
        "$message" \
        >> "$LOG_FILE"
}

# -----------------------------------------------------
# Public API
# -----------------------------------------------------

log_info() {
    log_message "INFO" "$1"
}

log_warn() {
    log_message "WARN" "$1"
}

log_error() {
    log_message "ERROR" "$1"
}

# -----------------------------------------------------
# Initialize automatically.
# -----------------------------------------------------

init_logger
