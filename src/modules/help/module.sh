#!/data/data/com.termux/files/usr/bin/bash

. src/core/ui.sh

# Peter OS - Help Module
show_help() {
  print_header "Peter OS Help"
  echo "Usage: peter <module> [command] [options]"
  echo ""
  echo "Available Modules:"
  echo "  dashboard    - View system overview and main status"
  echo "  battery      - Battery health, charge level, and power status"
  echo "  storage      - Disk space usage and partition layout"
  echo "  study        - Access flashcards, timers, and study tools"
  echo "  tasks        - Manage to-do items and task lists"
  echo "  notes        - Quick note-taking and note management"
  echo "  settings     - Configure Peter OS preferences and themes"
  echo "  plugin       - Manage plugins"
  echo "  pkg          - Install and remove plugin packages"
  echo ""
  echo "Examples:"
  echo "  peter dashboard"
  echo "  peter battery"
  echo "  peter tasks list"
  echo "  peter notes add \"Study Linux\""
  echo "  peter settings"
  echo ""
  echo "Tip: Run 'peter <module> --help' for module-specific options."
  echo "=================================="
}

show_help

