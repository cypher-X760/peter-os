#!/data/data/com.termux/files/usr/bin/bash
. src/modules/dashboard/lib.sh
. src/core/utils.sh
. src/modules/battery/lib.sh
. src/modules/storage/lib.sh
. src/modules/study/lib.sh
. src/modules/tasks/lib.sh
. src/modules/notes/lib.sh
. src/core/ui.sh
print_header "Dashboard"

echo

echo "Welcome, $(current_user)!"
echo

echo "Date : $(date '+%d %b %Y')"
echo "Time : $(date '+%H:%M:%S')"
echo
echo "System"
echo "------"
echo "Battery : $(battery_summary)"
echo "Storage : $(storage_summary)"
echo "Study   : $(study_summary)"
echo "Tasks   : $(tasks_summary)"
echo "Notes   : $(notes_summary)"

echo

dashboard_recommendations
