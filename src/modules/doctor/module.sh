#!/data/data/com.termux/files/usr/bin/bash

ROOT="${PETER_OS_ROOT:-.}"
HEALTH=0
. "$ROOT/src/core/discovery.sh"
. "$ROOT/src/core/config.sh"

echo
echo "=================================="
echo "CYPhERX OS Doctor"
echo "=================================="
echo
echo "Checking CYPhERX OS..."
echo

for dir in src data docs
do
    if [ -d "$ROOT/$dir" ]; then
        echo "✅ $dir"
    else
        echo "❌ $dir"
        HEALTH=$((HEALTH + 1))
    fi
done

if [ -d "$ROOT/logs" ]; then
    echo "✅ logs"
else
    echo "ℹ logs (created when first needed)"
fi

echo
echo "Data Files"
echo "----------"
for file in data/tasks.txt data/notes.txt data/study.txt data/settings.conf data/completed_tasks.txt
do
    if [ -f "$ROOT/$file" ]; then
        echo "✅ $(basename "$file")"
    else
        echo "ℹ $(basename "$file") (not created yet)"
    fi
done

echo
echo "Core Services"
echo "-------------"
if [ -f "$ROOT/VERSION" ]; then
    VERSION=$(cat "$ROOT/VERSION")
    echo "✅ Version : $VERSION"
else
    echo "❌ VERSION file missing"
    HEALTH=$((HEALTH + 1))
fi

for service in logger loader parser
do
    if [ -f "$ROOT/src/core/$service.sh" ]; then
        echo "✅ ${service^}"
    else
        echo "❌ ${service^}"
        HEALTH=$((HEALTH + 1))
    fi
done

echo
echo "Configuration"
echo "-------------"
THEME=$(get_config THEME)
if [ -n "$THEME" ] && [ -f "$ROOT/src/themes/$THEME.theme" ]; then
    echo "✅ Theme    : $THEME"
elif [ -n "$THEME" ]; then
    echo "❌ Theme file missing: $THEME"
    HEALTH=$((HEALTH + 1))
else
    echo "ℹ Theme not configured"
fi

USERNAME=$(get_config USERNAME)
if [ -n "$USERNAME" ]; then
    echo "✅ Username : $USERNAME"
else
    echo "ℹ Username not configured"
fi

echo
echo "Modules"
echo "-------"
COUNT=$(find "$ROOT/src/modules" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | wc -l)
echo "Installed : $COUNT"
echo
for module in "$ROOT"/src/modules/*
do
    [ -d "$module" ] || continue
    echo "• $(basename "$module")"
done

echo
echo "=================================="
echo "Overall Status"
echo "=================================="
echo
if [ "$HEALTH" -eq 0 ]; then
    echo "🟢 System Healthy"
    exit 0
else
    echo "🔴 Problems Detected ($HEALTH)"
    exit 1
fi
