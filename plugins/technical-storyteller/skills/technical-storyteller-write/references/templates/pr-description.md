<!-- Generated from core/references/templates/pr-description.md by scripts/build.mjs. Edit that file, not this copy. -->

# PR description and review comments

**Based on:** Google engineering practices, "Writing good CL descriptions"; Conventional Comments. Sources are in `../sources.md`.

## PR description

- **First line:** a short imperative summary that makes sense on its own: "Strip inline styles from rich text before render". Not "Fix bug" or "Phase 1". If the repo uses Conventional Commits, use its prefix (`fix:`, `feat:`).
- **Body:** what changed and **why**: the problem, why this approach, the shortcomings and the alternatives rejected. Link issues and design docs, but don't rely on links alone.
- **How it was tested,** and screenshots for UI changes.
- **Anything the reviewer should look at first,** and any follow-ups.

## Review comments (Conventional Comments)

`<label> [decorations]: <subject>`, then a discussion if needed.

- Labels: praise, nitpick, suggestion, issue, todo, question, thought, chore, note.
- Decorations: `(blocking)`, `(non-blocking)`, `(if-minor)`.
- Pair an issue with a suggestion. Leave at least one genuine piece of praise.

## Voice notes

Neutral register. Follow the repo's own conventions first (commitlint, a PR template). Keep it short: no emoji, no "This PR…" narration. The profile's `## pr-description` template note, if it has one, wins.
