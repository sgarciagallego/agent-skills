---
type: llm
focus: { source: file, path: "CHANGELOG.md" }
---
The new 2.0.0 entry sits above 1.3.0 and follows Keep a Changelog: grouped under headings such as Removed, Added, Deprecated and Fixed, with the breaking removal of config-file mode clearly labelled as breaking and saying what affected users must do. The fix is described by its symptom (running the CLI twice duplicated the `:root` block), and the deprecation names the replacement (`--unit px`) and when it goes (3.0). The existing 1.3.0 entry is unchanged, and there is no marketing language or emoji. Fail if the breaking change isn't flagged or any item from the notes is missing.
