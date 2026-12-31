# CYPhERX OS Architecture

CYPhERX OS is a modular command-line environment built on Termux.
It is written in Bash and organised as a small operating-system-like
layered system: a launcher, a kernel, core services, and independent
modules.

---

## Directory Layout

```text
cypherx-os/
├── scripts/
│   └── cypherx-os            # Boot entry point
├── src/
│   ├── launcher/cypherx      # Entry point (command mode)
│   ├── shell/cypherx-shell.sh# Interactive shell
│   ├── core/               # Core services
│   ├── modules/            # Feature modules
│   └── themes/             # Theme definitions
├── data/                   # Persistent user data and configuration
├── docs/                   # Engineering documentation and ADRs
├── logs/                   # Runtime logs
├── tests/                  # Test suite
├── VERSION                 # Current project version
└── CHANGELOG.md
```

---

## Layers

```text
┌──────────────────────────────┐
│  User                        │
└──────────────┬───────────────┘
               │
┌──────────────▼───────────────┐
│  Launcher / Interactive Shell│
└──────────────┬───────────────┘
               │
┌──────────────▼───────────────┐
│  Kernel (dispatch)           │
├──────────────────────────────┤
│  Parser · Discovery · Loader │
│  Config · Theme · UI · Logger│
└──────────────┬───────────────┘
               │
┌──────────────▼───────────────┐
│  Modules                     │
│  (dashboard, tasks, notes…)   │
└──────────────────────────────┘
```

### Boot Command

`scripts/cypherx-os` is the entry point from a terminal. With no
arguments it boots the interactive shell; with arguments it runs a
single module command. It resolves the project root from its own
location, so it works from any directory (symlink it into
`$PREFIX/bin` to use it as `cypherx-os`).

### Launcher

`src/launcher/cypherx` is the entry point for command mode:

```bash
cypherx <module> [command] [options]
```

It loads the core services, resolves the theme, and either loads the
requested module or lists the available ones.

### Interactive Shell

`src/shell/cypherx-shell.sh` provides the persistent `CYPhERX>` prompt.
It keeps command history, handles built-in commands (`help`, `history`,
`version`, `about`, `clear`, `exit`), and passes everything else to the
kernel.

### Kernel

`src/core/kernel.sh` dispatches a command:
resolve aliases → check the command exists → launch the module,
or print an error with suggestions.

---

## Core Services

| Service          | File                          | Responsibility |
|------------------|-------------------------------|----------------|
| Kernel           | `src/core/kernel.sh`          | Command dispatch |
| Parser           | `src/core/parser.sh`          | Command validation |
| Loader           | `src/core/loader.sh`          | Module loading |
| Discovery        | `src/core/discovery.sh`       | Module enumeration |
| Module Manager   | `src/core/module_manager.sh`  | Metadata and validation |
| Configuration    | `src/core/config.sh`          | Read/write settings |
| Plugin           | `src/core/plugin.sh`          | External module loading |
| Package          | `src/core/package.sh`         | Install/remove plugin packages |
| Theme            | `src/core/theme.sh`           | Load colour themes |
| UI               | `src/core/ui.sh`              | Banner and coloured output |
| Logger           | `src/core/logger.sh`          | Central logging |
| History          | `src/core/history.sh`         | Command history |
| Suggestions      | `src/core/suggestions.sh`     | "Did you mean?" hints |
| Aliases          | `src/core/aliases.sh`         | Shortcut resolution |
| Utils            | `src/core/utils.sh`           | Small shared helpers |

Core services are plain Bash files that are sourced where needed.
Each file has one responsibility.

---

## Modules

A module lives in `src/modules/<name>/` and consists of:

- `module.sh`  — entry point; runs when the module is loaded
- `module.conf`— metadata (`NAME`, `VERSION`, `AUTHOR`, `DESCRIPTION`)
- `lib.sh`     — optional shared functions used by other modules

Modules are discovered automatically and validated by the module
manager. A module must have exactly one primary responsibility.

---

## Plugins

Plugins extend CYPhERX OS without touching the core tree. They live in
`data/plugins/<name>/` and follow the same contract as modules:

- `module.sh`  — entry point
- `module.conf`— metadata

Commands are resolved through `module_dir`, which checks core modules
first and enabled plugins second, so a plugin can never shadow a core
module. A plugin is enabled unless a `.disabled` marker file exists in
its directory.

Plugins are managed with:

```bash
cypherx plugin list
cypherx plugin info <name>
cypherx plugin enable <name>
cypherx plugin disable <name>
```

Packages are installed from a plugin directory or a `.tar.gz` archive:

```bash
cypherx pkg list
cypherx pkg install <path>
cypherx pkg remove <name>
```

---

## Configuration

User configuration lives in `data/settings.conf`:

```text
KEY=value
```

The configuration API in `src/core/config.sh`:

- `get_config KEY`          — print a value (returns 1 when missing)
- `set_config KEY VALUE`    — replace or append a value

Keys are uppercase letters, digits, and underscores.

---

## Themes

Themes live in `src/themes/<name>.theme` and define the colour
variables used across the UI:

```text
HEADER  SUCCESS  ERROR  WARNING  PROMPT_COLOR  TEXT  RESET
```

The active theme is stored as `THEME` in `data/settings.conf`.
An unknown theme falls back to `default`.

---

## Data and Logs

- `data/` holds persistent user data: tasks, notes, study list,
  aliases, and settings.
- `logs/` holds runtime logs (`cypherx.log`, `history.log`).

Both are plain text so they can be inspected and edited by hand.

---

## Conventions

- All paths are relative to the project root; run CYPhERX OS from there.
- Output is rendered through `src/core/ui.sh` (`print_header`,
  `print_success`, `print_error`, `print_warning`) so themes apply
  everywhere.
- Every feature has tests in `tests/` and is committed separately.
- Errors are reported clearly and never fail silently.
- Documentation is updated together with the code.

---

## Testing

```bash
bash tests/run.sh
```

The suite is dependency-free: plain Bash with assertion helpers in
`tests/helpers.sh`.
