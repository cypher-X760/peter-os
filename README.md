Peter OS

A modular command-line operating environment for Termux.
## Requirements

- Termux on Android
- Git and Bash
- For the battery module: the Termux:API app and `pkg install termux-api`
  (install the app from the same source as Termux, such as F-Droid)

## Install

```bash
pkg install git
git clone https://github.com/cypher-X760/peter-os.git
cd peter-os
```

## Usage

```bash
./scripts/peter-os                        # interactive shell
./scripts/peter-os tasks add "Read ch. 5" # run a single command
./scripts/peter-os doctor                 # health check
```

On a new install, `doctor` may report missing data files and
no username. The data files are created as you use each module.

## Tests

```bash
bash tests/run.sh
```
---

Vision

Peter OS is a long-term software engineering project that transforms Termux into a beautiful, productive, modular, and extensible command-line environment.

It is designed not to replace Android or Linux, but to enhance the developer experience on top of Termux while serving as a practical platform for learning software engineering through real-world project development.

---

Objectives

- Learn software engineering by building a real project.
- Master Linux, Bash scripting, Git, testing, debugging, and documentation.
- Develop clean, maintainable, and modular software.
- Build a professional open-source project suitable for GitHub and a software engineering portfolio.
- Create a useful tool for the Termux community.

---

Engineering Philosophy

Peter OS is guided by a few core principles:

- Simplicity over complexity.
- Quality over speed.
- Documentation is part of development.
- One module, one responsibility.
- Continuous learning through practical engineering.

---

Project Status

Current Version: v1.0.0

Current Milestone: Genesis

Peter OS 1.0 is released: every module is implemented and smoke
tested, the interactive shell is hardened, and the test suite covers
core services, plugins, packages, modules, and the shell itself.

---

Development Workflow

Every development session follows the same workflow:

1. Observe
2. Understand
3. Plan
4. Execute
5. Verify
6. Document

---

Roadmap

Phase 0 — Foundation

Establish engineering standards, documentation, repository structure, and version control.

Phase 1 — Framework

Design the architecture and core framework of Peter OS.

Phase 2 — Core

Implement the launcher, dashboard, and module management system.

Phase 3 — Modules

Develop independent modules that provide useful functionality.

Phase 4 — Identity

Build themes, customization, and user experience enhancements.

Phase 5 — Stability

Improve testing, documentation, and overall reliability.

Phase 6 — Genesis

Release Peter OS v1.0.0 as the first stable version.

---

Project Motto

Engineering discipline through practical software development.
