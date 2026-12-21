#!/data/data/com.termux/files/usr/bin/bash

# Tests for src/core/package.sh

. src/core/plugin.sh

TMP=$(mktemp -d)
PLUGIN_DIR="$TMP/plugins"
export PLUGIN_DIR

. src/core/package.sh

# --- fixtures -------------------------------------------------------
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

# --- install from a directory ---------------------------------------
out=$(package_install "$SRC")
assert_exit_code 0 $? "installs a plugin directory"
assert_contains "$out" "✅" "install reports success"
[ -f "$PLUGIN_DIR/greet/module.sh" ]
assert_exit_code 0 $? "plugin files are copied"
assert_contains "$(discover_plugins)" "greet" "installed plugin is discovered"

# --- duplicate install ----------------------------------------------
out=$(package_install "$SRC")
assert_exit_code 1 $? "re-install is rejected"
assert_contains "$out" "already installed" "re-install explains why"

# --- listing ---------------------------------------------------------
out=$(package_list)
assert_contains "$out" "greet" "list shows the plugin"
assert_contains "$out" "v2.0" "list shows the version"

# --- remove -----------------------------------------------------------
out=$(package_remove greet)
assert_exit_code 0 $? "removes an installed plugin"
[ ! -d "$PLUGIN_DIR/greet" ]
assert_exit_code 0 $? "remove deletes the plugin"

out=$(package_remove greet)
assert_exit_code 1 $? "removing a missing plugin fails"

# --- invalid package --------------------------------------------------
BAD="$TMP/src/bad"
mkdir -p "$BAD"
echo "echo hi" > "$BAD/module.sh"
out=$(package_install "$BAD")
assert_exit_code 1 $? "invalid package is rejected"
assert_contains "$out" "Invalid" "invalid package explains why"

# --- core name collision ----------------------------------------------
CORE="$TMP/src/settings"
mkdir -p "$CORE"
cp "$SRC/module.sh" "$SRC/module.conf" "$CORE/"
out=$(package_install "$CORE")
assert_exit_code 1 $? "core module names are reserved"
assert_contains "$out" "core module name" "collision explains why"

# --- install from a tar.gz archive -------------------------------------
mkdir -p "$TMP/pack/greet-tar"
cp "$SRC/module.sh" "$SRC/module.conf" "$TMP/pack/greet-tar/"
( cd "$TMP/pack" && tar -czf "$TMP/greet.tar.gz" greet-tar )
out=$(package_install "$TMP/greet.tar.gz")
assert_exit_code 0 $? "installs from a tar.gz archive"
[ -f "$PLUGIN_DIR/greet-tar/module.sh" ]
assert_exit_code 0 $? "archive contents are installed"

rm -rf "$TMP"
