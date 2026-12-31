#!/data/data/com.termux/files/usr/bin/bash 
 . src/core/parser.sh
 . src/core/suggestions.sh
 . src/core/aliases.sh

kernel_execute() {

    local command="$1"
    shift
command=$(resolve_alias "$command")
    if has_command "$command"; then

        ./src/launcher/cypherx "$command" "$@"

 else

    echo
    echo "❌ Unknown command: $command"

    suggest_commands "$command"

fi
}
