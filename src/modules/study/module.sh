#!/data/data/com.termux/files/usr/bin/bash

. src/core/ui.sh
. src/modules/study/lib.sh

case "$1" in
    add)
        if [ -z "$2" ]; then
            echo "Usage:"
            echo '  study add "Topic"'
            exit 1
        fi

        echo "$2" >> data/study.txt
        echo "Study entry added."
        ;;
    list|"")
        print_header "Study"
        if [ -s data/study.txt ]; then
            nl -w1 -s". " data/study.txt
        else
            echo "No study entries yet."
            echo 'Add one: study add "Topic"'
        fi
        ;;
    *)
        echo "CYPhERX OS Study"
        echo
        echo "Available commands:"
        echo "  study list"
        echo '  study add "Topic"'
        ;;
esac
