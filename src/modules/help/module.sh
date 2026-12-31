#!/data/data/com.termux/files/usr/bin/bash

. src/core/ui.sh

# CYPhERX OS - Help Module
show_help() {
  print_header "CYPhERX OS Help"
  echo "Usage: cypherx <module> [command] [options]"
  echo ""
  echo "Available Modules:"
  echo "  dashboard    - View system overview and main status"
  echo "  battery      - Battery health, charge level, and power status"
  echo "  storage      - Disk space usage and partition layout"
  echo "  study        - Access flashcards, timers, and study tools"
  echo "  tasks        - Manage to-do items and task lists"
  echo "  notes        - Quick note-taking and note management"
  echo "  settings     - Configure CYPhERX OS preferences and themes"
  echo "  plugin       - Manage plugins"
  echo "  pkg          - Install and remove plugin packages"
  echo ""
  echo "Examples:"
  echo "  cypherx dashboard"
  echo "  cypherx battery"
  echo "  cypherx tasks list"
  echo "  cypherx notes add \"Study Linux\""
  echo "  cypherx settings"
  echo ""
  echo "Tip: Run 'cypherx <module> --help' for module-specific options."
  echo "=================================="
}

show_help

