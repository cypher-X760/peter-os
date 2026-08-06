#!/data/data/com.termux/files/usr/bin/bash
. src/modules/battery/lib.sh
. src/modules/storage/lib.sh
. src/modules/tasks/lib.sh
. src/modules/notes/lib.sh
show_banner() {

    clear

    VERSION=$(cat VERSION)

    echo "══════════════════════════════════════"
    echo "            PETER OS"
    echo "══════════════════════════════════════"
    echo
    echo "👋 Welcome back, Peter."
    echo
    echo "Version : $VERSION"
    echo "Date    : $(date '+%d %b %Y')"
    echo "Time    : $(date '+%H:%M')"
    echo
    echo "System"
    echo "------"
    echo "🔋 Battery : $(battery_summary)"
    echo "💾 Storage : $(storage_summary)"
    echo "📚 Tasks   : $(tasks_summary)"
    echo "📝 Notes   : $(notes_summary)"
    echo
}
