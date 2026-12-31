# CYPhERX OS Changelog

## Unreleased

### Added
- `cypherx-os` boot command: boots the interactive shell from any
  directory, or runs a single module command

## v1.0.0

First stable release.

### Added
- Interactive shell tests, including EOF handling
- File and path assertions in the test helpers
- ShellCheck static analysis pass

### Changed
- Interactive shell rewritten for clarity
- Battery temperature no longer prints a trailing comma
- Alias usage lists the add command
- Test data files are asserted through dedicated helpers

### Fixed
- `history last`, `history search`, and `history clear` were never
  reachable because the shell never assigned the arguments

## v0.6.0

### Added
- Module tests for tasks, notes, settings, and alias
- `study` module (list/add) and `storage` module
- `docs/FUTURE.md` for ideas beyond the current milestone

### Changed
- Data-file helpers return safe defaults when files are missing
- Storage estimates are computed from `df -k` so units never break
- Module metadata is read in a subshell so it cannot leak into the
  caller

### Fixed
- `tasks done` rejects non-numeric and missing task numbers
- `notes list/search` handle a missing or empty notes file
- `alias list` handles an empty aliases file

## v0.5.0

### Added
- `doctor` checks configuration health (theme, username)

### Changed
- All modules render headers through the shared UI helpers, so the
  active theme applies everywhere
- Identity strings use the configured username instead of a
  hardcoded name
- Theme files use one consistent format

### Fixed
- The interactive prompt and banner now follow the active theme

## v0.4.0

### Added
- Plugin system: plugins live in `data/plugins` and extend CYPhERX OS
  without modifying the core tree
- `cypherx plugin` module (list, info, enable, disable)
- Package manager: install plugins from a directory or a `.tar.gz`
  archive and remove them again
- `cypherx pkg` module (list, install, remove)


## v0.3.0

### Added
- Configuration system (`src/core/config.sh`) with a `get_config` /
  `set_config` API shared by themes and modules
- Settings module commands: `settings get`, `settings set`,
  `settings theme`
- Core test suite (`tests/`) with a zero-dependency Bash runner

### Changed
- Theme selection now reads from `data/settings.conf` instead of a
  separate `data/theme.conf`
- README and ENGINEERING status updated to the current version

### Fixed
- Unknown themes fall back to the default theme instead of failing
- `get_config` reports a missing key with a non-zero exit code
- `set_config` escapes special characters and creates a missing file
- Module loader returns an error code for unknown modules
- Alias listing handles a missing aliases file gracefully

### Internal
- Removed empty placeholder files from the repository root
- Added `docs/ARCHITECTURE.md`

## v0.2.0

### Added
- Dashboard module
- Battery module
- Storage module
- Study module
- Tasks module
- Notes module

### Features
- Dynamic battery summary
- Dynamic storage summary
- Study reminder
- Task management (add, list, done)
- Notes management (add, list, search)
- Dashboard summaries

### Internal
- Modular architecture
- Module loader
- Module discovery
- Parser framework
- Shared libraries
