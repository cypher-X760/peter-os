#!/data/data/com.termux/files/usr/bin/bash

. src/core/plugin.sh
TMP=$(mktemp -d)
PLUGIN_DIR="$TMP/plugins"
export PLUGIN_DIR
. src/core/package.sh

SRC="$TMP/src/greet"
mkdir -p "$SRC"
cat > "$SRC/module.sh" <<'EOF'
#!/data/data/com.termux/files/usr/bin/bash
echo "Greetings"
EOF
cat > "$SRC/module.conf" <<'EOF'
NAME="Greet"
VERSION="2.0"
AUTHOR="Test"
DESCRIPTION="Greeting plugin"
EOF

out=$(package_install "$SRC")
assert_exit_code 0 $? "installs a plugin directory"
assert_contains "$out" "✅" "install reports success"
assert_file_exists "$PLUGIN_DIR/greet/module.sh" "plugin files are copied"
assert_contains "$(discover_plugins)" "greet" "installed plugin is discovered"

out=$(package_install "$SRC")
assert_exit_code 1 $? "re-install is rejected"
assert_contains "$out" "already installed" "re-install explains why"

out=$(package_list)
assert_contains "$out" "greet" "list shows the plugin"
assert_contains "$out" "v2.0" "list shows the version"

OUTSIDE="$TMP/outside"
mkdir -p "$OUTSIDE"
echo "keep" > "$OUTSIDE/sentinel"
out=$(package_remove "../outside")
assert_exit_code 1 $? "plugin removal rejects traversal names"
assert_file_exists "$OUTSIDE/sentinel" "traversal cannot delete outside files"

out=$(package_remove greet)
assert_exit_code 0 $? "removes an installed plugin"
assert_path_missing "$PLUGIN_DIR/greet" "remove deletes the plugin"
out=$(package_remove greet)
assert_exit_code 1 $? "removing a missing plugin fails"

BAD="$TMP/src/bad"
mkdir -p "$BAD"
echo "echo hi" > "$BAD/module.sh"
out=$(package_install "$BAD")
assert_exit_code 1 $? "invalid package is rejected"
assert_contains "$out" "Invalid" "invalid package explains why"

CORE="$TMP/src/settings"
mkdir -p "$CORE"
cp "$SRC/module.sh" "$SRC/module.conf" "$CORE/"
out=$(package_install "$CORE")
assert_exit_code 1 $? "core module names are reserved"
assert_contains "$out" "core module name" "collision explains why"

mkdir -p "$TMP/pack/greet-tar"
cp "$SRC/module.sh" "$SRC/module.conf" "$TMP/pack/greet-tar/"
( cd "$TMP/pack" && tar -czf "$TMP/greet.tar.gz" greet-tar )
out=$(package_install "$TMP/greet.tar.gz")
assert_exit_code 0 $? "installs from a tar.gz archive"
assert_file_exists "$PLUGIN_DIR/greet-tar/module.sh" "archive contents are installed"

mkdir -p "$TMP/pack/linked"
cp "$SRC/module.sh" "$SRC/module.conf" "$TMP/pack/linked/"
ln -s "$OUTSIDE" "$TMP/pack/linked/external"
( cd "$TMP/pack" && tar -czf "$TMP/linked.tar.gz" linked )
out=$(package_install "$TMP/linked.tar.gz")
assert_exit_code 1 $? "archive containing a symlink is rejected"
assert_path_missing "$PLUGIN_DIR/linked" "rejected archive is not installed"

mkdir -p "$TMP/pack/safe"
cp "$SRC/module.sh" "$SRC/module.conf" "$TMP/pack/safe/"
( cd "$TMP/pack" && tar -czf "$TMP/traversal.tar.gz" --transform='s|safe|../escaped|' safe )
out=$(package_install "$TMP/traversal.tar.gz")
assert_exit_code 1 $? "archive containing a parent path is rejected"
assert_path_missing "$PLUGIN_DIR/escaped" "traversal archive is not installed"
assert_file_exists "$OUTSIDE/sentinel" "archive traversal cannot alter outside files"

rm -rf "$TMP"
