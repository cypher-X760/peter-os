#!/data/data/com.termux/files/usr/bin/bash
. src/core/utils.sh
BATTERY=$(termux-battery-status)

print_header "Battery"

echo "$BATTERY" | grep '"percentage"' | awk '{print "Level       : " $2}'
echo "$BATTERY" | grep '"status"' | awk -F'"' '{print "Status      : " $4}'
echo "$BATTERY" | grep '"health"' | awk -F'"' '{print "Health      : " $4}'
echo "$BATTERY" | grep '"temperature"' | awk '{gsub(",","",$2); print "Temperature : " $2 " °C"}'
echo "$BATTERY" | grep '"technology"' | awk -F'"' '{print "Technology  : " $4}'
