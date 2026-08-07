#!/data/data/com.termux/files/usr/bin/bash
. src/modules/battery/lib.sh
. src/modules/storage/lib.sh
. src/modules/tasks/lib.sh
. src/modules/notes/lib.sh
show_banner() {

    clear

    VERSION=$(cat VERSION)

    echo -e "${HEADER}══════════════════════════════════════${RESET}"
    echo -e "${HEADER}            PETER OS${RESET}"
    echo -e "${HEADER}══════════════════════════════════════${RESET}"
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
print_header() {

    echo
    echo -e "${HEADER}==================================${RESET}"
    echo -e "${HEADER}$1${RESET}"
    echo -e "${HEADER}==================================${RESET}"
    echo
}

print_success() {

    echo -e "${SUCCESS}$1${RESET}"
}

print_error() {

    echo -e "${ERROR}$1${RESET}"
}

print_warning() {

    echo -e "${WARNING}$1${RESET}"
}
