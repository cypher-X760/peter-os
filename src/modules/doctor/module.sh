#!/data/data/com.termux/files/usr/bin/bash
. src/core/ui.sh
HEALTH=0
. src/core/discovery.sh
. src/core/config.sh
print_header "Peter OS Doctor"

echo "Checking Peter OS..."

echo

# Project directories
for dir in src data docs logs
do
    if [ -d "$dir" ]; then
        echo "✅ $dir"
    else
    echo "❌ $dir"
    HEALTH=$((HEALTH + 1))
fi
done
echo
echo "Data Files"
echo "----------"
for file in \
    data/tasks.txt \
    data/notes.txt \
    data/study.txt \
    data/settings.conf \
    data/completed_tasks.txt
do
    if [ -f "$file" ]; then
        echo "✅ $(basename "$file")"
else
    echo "❌ $(basename "$file")"
    HEALTH=$((HEALTH + 1))
fi
done
echo
echo "Core Services"
echo "-------------"
if [ -f VERSION ]; then
    VERSION=$(cat VERSION)
    echo "✅ Version : $VERSION"
else
    echo "❌ VERSION file missing"
    HEALTH=$((HEALTH + 1))
fi
if [ -f src/core/logger.sh ]; then
    echo "✅ Logger"
else
    echo "❌ Logger"
HEALTH=$((HEALTH + 1))
fi
if [ -f src/core/loader.sh ]; then
    echo "✅ Loader"
else
    echo "❌ Loader"
    HEALTH=$((HEALTH + 1))
fi
if [ -f src/core/parser.sh ]; then
    echo "✅ Parser"
else
    echo "❌ Parser"
    HEALTH=$((HEALTH + 1))
fi
echo
echo "Configuration"
echo "-------------"
THEME=$(get_config THEME)
if [ -n "$THEME" ] && [ -f "src/themes/$THEME.theme" ]; then
    echo "✅ Theme    : $THEME"
else
    echo "❌ Theme    : ${THEME:-unset}"
    HEALTH=$((HEALTH + 1))
fi
USERNAME=$(get_config USERNAME)
if [ -n "$USERNAME" ]; then
    echo "✅ Username : $USERNAME"
else
    echo "❌ Username not configured"
    HEALTH=$((HEALTH + 1))
fi

echo
echo "Modules"
echo "-------"
COUNT=$(find src/modules -mindepth 1 -maxdepth 1 -type d | wc -l)

echo "Installed : $COUNT"
echo

for module in src/modules/*
do
    echo "• $(basename "$module")"
done

echo
echo "=================================="
echo "Overall Status"
echo "=================================="
echo

if [ "$HEALTH" -eq 0 ]; then
    echo "🟢 System Healthy"
else
    echo "🔴 Problems Detected ($HEALTH)"
fi
