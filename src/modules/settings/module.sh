#!/data/data/com.termux/files/usr/bin/bash

. src/modules/settings/lib.sh

show_settings() {
    echo "=================================="
    echo "      Peter OS Settings"
    echo "=================================="
    echo
    echo "Username : $(get_setting USERNAME)"
    echo "Theme    : $(get_setting THEME)"
    echo
    echo "Usage:"
    echo "  peter settings get <key>"
    echo "  peter settings set <key> <value>"
    echo "  peter settings theme [name]"
}

list_themes() {
    local theme

    echo "Available themes:"
    echo
    for theme in src/themes/*.theme
    do
        theme=$(basename "$theme" .theme)
        if [ "$theme" = "$(get_setting THEME)" ]; then
            echo "  • $theme (active)"
        else
            echo "  • $theme"
        fi
    done
}

case "$1" in
    get)
        if [ -z "$2" ]; then
            echo "Usage: peter settings get <key>"
            exit 1
        fi

        get_setting "$2"
        ;;
    set)
        if [ -z "$2" ] || [ -z "$3" ]; then
            echo "Usage: peter settings set <key> <value>"
            exit 1
        fi

        if set_setting "$2" "$3"; then
            echo "✅ $2=$3 saved."
        fi
        ;;
    theme)
        if [ -z "$2" ]; then
            list_themes
        elif [ -f "src/themes/$2.theme" ]; then
            set_setting THEME "$2" && echo "✅ Theme set to $2."
        else
            echo "❌ Unknown theme: $2"
            echo
            list_themes
            exit 1
        fi
        ;;
    *)
        show_settings
        ;;
esac
