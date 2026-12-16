---
type: regex
pattern: "## \\[1\\.3\\.0\\] - 2026-10-02\\s+### Added\\s+- `--prefix` option to name generated tokens\\."
match: contains
target: { source: file, path: "CHANGELOG.md" }
---
