#!/data/data/com.termux/files/usr/bin/bash

get_setting() {
    KEY="$1"

    grep "^$KEY=" data/settings.conf | cut -d'=' -f2
}
