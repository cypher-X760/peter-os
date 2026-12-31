# CYPhERX OS Future Ideas

Ideas that are not part of the current milestone live here so they are
not lost and not implemented prematurely.

---

## Extensibility

- Remote plugin repositories: `pkg install` from a git URL.
- `pkg update` to reinstall a plugin from its source.
- Plugin signing or checksum verification before install.
- A package index file describing available plugins.

## Interface

- Tab completion in the interactive shell.
- A full-screen TUI dashboard with widgets.
- More themes and a theme preview command.
- Configurable banner styles.

## Architecture

- Centralise path handling (`DATA_DIR`, `THEME_DIR`, `LOG_DIR`) so
  every component can run from any working directory.
- Structured logging levels and log rotation.
- A settings schema with defaults and validation.

## Modules

- Calendar and reminders.
- Password generator and vault.
- Network and connectivity tools.
- Notes with tags and full-text search.
