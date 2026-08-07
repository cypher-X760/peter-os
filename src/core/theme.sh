#!/data/data/com.termux/files/usr/bin/bash

THEME_FILE="data/theme.conf"

load_theme() {

    if [ ! -f "$THEME_FILE" ]; then
        echo "default" > "$THEME_FILE"
    fi

    THEME=$(cat "$THEME_FILE")

    source "src/themes/$THEME.theme"
}
