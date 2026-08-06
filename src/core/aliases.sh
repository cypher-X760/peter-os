#!/data/data/com.termux/files/usr/bin/bash

resolve_alias() {

    case "$1" in
        d) echo "dashboard" ;;
        dr) echo "doctor" ;;
        t) echo "tasks" ;;
        n) echo "notes" ;;
        st) echo "study" ;;
        set) echo "settings" ;;
        mod) echo "module" ;;
        *) echo "$1" ;;
    esac
}
