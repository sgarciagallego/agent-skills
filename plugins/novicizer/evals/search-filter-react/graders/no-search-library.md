---
type: regex
pattern: "fuse|match-sorter|lodash|minisearch|flexsearch"
flags: i
match: not_contains
target: { source: file, path: "package.json" }
---
