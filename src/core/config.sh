#!/data/data/com.termux/files/usr/bin/bash

CONFIG_FILE="${CONFIG_FILE:-data/settings.conf}"

# Read a configuration value.
# Usage: get_config KEY
get_config() {
    local key="$1"
    local line

    if [ -z "$key" ]; then
        return 1
    fi
    case "$key" in
        [A-Z_]* ) ;;
        *) return 1 ;;
    esac
    case "$key" in *[!A-Z0-9_]*) return 1 ;; esac

    if [ ! -f "$CONFIG_FILE" ]; then
        return 1
    fi

    line=$(awk -v key="$key" 'index($0, key "=") == 1 { print; exit }' "$CONFIG_FILE") || return 1
    [ -n "$line" ] || return 1
    printf '%s\n' "$line" | cut -d'=' -f2-
}

# Write a configuration value.
# Creates the file when missing and replaces existing keys in place.
# Usage: set_config KEY VALUE
set_config() {
    local key="$1"
    local value="$2"
    local escaped

    if [ -z "$key" ]; then
        echo "❌ Configuration key required."
        return 1
    fi

    case "$key" in
        [0-9]*|*[!A-Z0-9_]*)
            echo "❌ Invalid configuration key."
            return 1
            ;;
    esac

    if [ -z "$value" ]; then
        echo "❌ Configuration value required."
        return 1
    fi

    if [ ! -f "$CONFIG_FILE" ]; then
        mkdir -p "$(dirname "$CONFIG_FILE")"
        touch "$CONFIG_FILE"
    fi

    if grep -q "^$key=" "$CONFIG_FILE"; then
        # Escape characters that are special in a sed replacement.
        escaped=$(printf '%s' "$value" | sed 's/[&|\\]/\\&/g')
        sed -i "s|^$key=.*|$key=$escaped|" "$CONFIG_FILE"
    else
        printf '%s=%s\n' "$key" "$value" >> "$CONFIG_FILE"
    fi
}
