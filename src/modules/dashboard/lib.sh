#!/data/data/com.termux/files/usr/bin/bash

dashboard_recommendations() {

    echo
    echo "=================================="
    echo "Recommendations"
    echo "=================================="
    echo

    TASKS=$(tasks_count)

    if [ "$TASKS" -gt 5 ]; then
        echo "📚 You have many pending tasks."
    else
        echo "✅ Task load looks manageable."
    fi

BATTERY=$(battery_percentage)
if [ "$BATTERY" -le 20 ]; then
    echo "🔋 Battery is low. Consider charging soon."
elif [ "$BATTERY" -le 50 ]; then
    echo "🔋 Battery is at a moderate level."
else
    echo "🔋 Battery level is good."
fi
FREE=$(storage_free_gb)

if [ "$FREE" -lt 10 ]; then
    echo "💾 Storage is running low."
else
    echo "💾 Storage looks healthy."
fi
NOTES=$(notes_count)
if [ "$NOTES" -eq 0 ]; then
    echo "📝 No notes saved yet."
else
    echo "📝 You have $NOTES saved notes."
fi

}
