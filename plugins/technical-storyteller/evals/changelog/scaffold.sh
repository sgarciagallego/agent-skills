#!/usr/bin/env bash
set -euo pipefail
cat > CHANGELOG.md <<'J'
# Changelog

All notable changes to this project are documented in this file.

## [1.3.0] - 2026-10-02

### Added

- `--prefix` option to name generated tokens.
J
cat > NOTES.txt <<'J'
release 2.0.0, date 2026-12-16
- removed the old config-file mode, CSS output only now (users of tailwind.config.js must run the CLI instead)
- added rem output for breakpoints
- fixed: running the CLI twice duplicated the :root block
- deprecated --px flag, use --unit px, goes away in 3.0
J
