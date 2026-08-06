#!/data/data/com.termux/files/usr/bin/bash

battery_summary() {
    BATTERY=$(termux-battery-status)

    percentage=$(echo "$BATTERY" | grep percentage | awk '{print $2}' | tr -d ',')
    status=$(echo "$BATTERY" | grep status | awk -F'"' '{print $4}')

    echo "$percentage% ($status)"
}
battery_percentage() {
    termux-battery-status | grep percentage | cut -d: -f2 | tr -d ' ,"'
}
