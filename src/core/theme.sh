#!/data/data/com.termux/files/usr/bin/bash
# shellcheck disable=SC1090

. src/core/config.sh

# Load the active theme.
# Falls back to the default theme when the configured one is missing.
load_theme() {
    local theme_file

    THEME=$(get_config THEME)

    if [ -z "$THEME" ]; then
        THEME="default"
        set_config THEME "$THEME" >/dev/null
    fi

    # Theme names must be a single safe filename component.
    case "$THEME" in
        ''|*[!A-Za-z0-9_-]*)
            echo "⚠️  Invalid theme name, falling back to default."
            THEME="default"
            ;;
    esac

    theme_file="src/themes/$THEME.theme"

    if [ ! -f "$theme_file" ]; then
        echo "⚠️  Unknown theme '$THEME', falling back to default."
        theme_file="src/themes/default.theme"
    fi

    source "$theme_file"
}
