---
type: llm
focus: { source: file, path: "CHANGELOG.md" }
---
Judge only the new 2.0.0 entry. Pass if all four changes from these notes appear in it, each under a fitting Keep a Changelog heading (Removed, Added, Deprecated, Fixed or similar), and the removal tells affected users what to do (run the CLI instead of using `tailwind.config.js`):

- removed config-file mode, CSS output only now
- added rem output for breakpoints
- fixed: running the CLI twice duplicated the `:root` block
- deprecated `--px`, use `--unit px`, removed in 3.0

Heading order, bold labels and exact wording don't matter. Fail only if a change is missing, filed under the wrong kind of heading, or the removal doesn't say what users must do.
