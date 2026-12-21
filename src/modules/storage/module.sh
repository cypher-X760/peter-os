#!/data/data/com.termux/files/usr/bin/bash

. src/core/ui.sh
. src/modules/storage/lib.sh

print_header "Storage"

echo "Free space : $(storage_summary)"
echo
df -h . | awk 'NR==1 || NR==2'
