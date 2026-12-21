#!/data/data/com.termux/files/usr/bin/bash

# Tests for src/core/plugin.sh and plugin-aware core services

. src/core/plugin.sh
. src/core/discovery.sh
. src/core/parser.sh
. src/core/loader.sh

TMP_PLUGINS=$(mktemp -d)
PLUGIN_DIR="$TMP_PLUGINS"

make_plugin() {
    local name="$1"
    mkdir -p "$PLUGIN_DIR/$name"
    cat > "$PLUGIN_DIR/$name/module.sh" <<EOF
#!/data/data/com.termux/files/usr/bin/bash
echo "Hello from $name"
EOF
    cat > "$PLUGIN_DIR/$name/module.conf" <<EOF
NAME="$name"
VERSION="1.0"
AUTHOR="Test"
DESCRIPTION="Test plugin"
EOF
}

make_plugin hello

plugin_exists hello
assert_exit_code 0 $? "fixture plugin exists"

plugin_exists nope
assert_exit_code 1 $? "unknown plugin does not exist"

plugin_enabled hello
assert_exit_code 0 $? "plugin is enabled by default"

assert_contains "$(discover_plugins)" "hello" "discovery lists the plugin"

module_dir hello >/dev/null
assert_exit_code 0 $? "plugin is a resolvable command"

assert_eq "src/modules/settings" "$(module_dir settings)" "core modules resolve first"

has_command hello
assert_exit_code 0 $? "parser accepts plugin commands"

out=$(load_module hello)
assert_exit_code 0 $? "loader runs the plugin"
assert_contains "$out" "Hello from hello" "plugin output is correct"

# A bare module call must not inherit the module name as $1.
mkdir -p "$PLUGIN_DIR/args"
printf 'echo "[$1]"\n' > "$PLUGIN_DIR/args/module.sh"
cp "$PLUGIN_DIR/hello/module.conf" "$PLUGIN_DIR/args/module.conf"
out=$(load_module args)
assert_eq "[]" "$out" "a module runs without inherited arguments"

disable_plugin hello >/dev/null
plugin_enabled hello
assert_exit_code 1 $? "disabled plugin is not enabled"
assert_eq 0 "$(discover_plugins | grep -c "^hello$")" "disabled plugin is not discovered"

has_command hello
assert_exit_code 1 $? "parser rejects disabled plugins"

enable_plugin hello >/dev/null
plugin_enabled hello
assert_exit_code 0 $? "plugin can be re-enabled"

# A plugin that shadows a core module must not appear twice.
make_plugin settings
assert_eq 1 "$(discover_modules | grep -c '^settings$')" "core module wins over same-named plugin"

# Plugin management errors.
out=$(enable_plugin nope)
assert_exit_code 1 $? "enabling an unknown plugin fails"
assert_contains "$out" "❌" "unknown plugin reports an error"

rm -rf "$TMP_PLUGINS"
