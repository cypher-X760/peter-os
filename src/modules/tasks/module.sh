#!/data/data/com.termux/files/usr/bin/bash
. src/core/ui.sh
. src/core/logger.sh
case "$1" in
    add)

    if [ -z "$2" ]; then
        echo "Usage:"
        echo '  tasks add "Task Name"'
        exit 1
    fi

    echo "$2" >> data/tasks.txt

log_info "Task added: $2"

echo "Task added successfully."
    ;;
list)
    print_header "CYPhERX OS Tasks"

    nl -w1 -s". " data/tasks.txt
    ;;
done)
    case "$2" in
        ''|*[!0-9]*)
            log_warn "tasks done called without a valid task number"

            echo "Usage:"
            echo "  tasks done <number>"
            exit 1
            ;;
    esac

    TASK=$(sed -n "${2}p" data/tasks.txt)

    if [ -z "$TASK" ]; then
    log_warn "Attempt to complete non-existent task #$2"

    echo "Task not found."
    exit 1
fi

    echo "$TASK" >> data/completed_tasks.txt
    sed -i "${2}d" data/tasks.txt
log_info "Task completed: $TASK"
    echo "Task completed."
    ;;
    
      *)
    echo "CYPhERX OS Tasks"
    echo
    echo "Available commands:"
    echo "  tasks add \"Task Name\""
    echo "  tasks list"
    echo "  tasks done <number>"
    ;;
esac
