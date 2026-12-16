<!-- Generated from core/references/discover.md by scripts/build.mjs. Edit that file, not this copy. -->

# Discover the project's conventions

Do this once per project per session, before writing code. Read, don't guess. Every list below is examples of what to look for, not a complete list: look for anything similar.

## Contents
- Instructions
- Package manager
- Scripts
- Format and lint
- Editor and language settings
- Code patterns
- The edit check
- Report

## Instructions

Read the nearest `AGENTS.md` and `CLAUDE.md` (walking up from the files being changed; the nearest wins), then the README. These outrank everything else in the project.

## Package manager

Work it out the way established detectors do: the lockfile in the project or a parent folder, then `packageManager` in `package.json`, then `devEngines.packageManager`. If they disagree or none exists, ask. Run every command through that package manager.

## Scripts

Read the `scripts` in `package.json` (or the equivalent task file, such as `deno.json` tasks). The project's own script for formatting, linting, type-checking or testing beats calling a tool directly. Note the exact names; don't assume them.

## Format and lint

List every formatter and linter config present, nearest to the changed files first; projects often have more than one (one for scripts, one for styles). Look for tool config files and `rc` files at the root and in `.config/`, and for config keys in `package.json`. Follow what they set. If none exists, match the surrounding code.

## Editor and language settings

- `.editorconfig` (walk up until `root = true`; the nearer file wins).
- The type-checker config (such as `tsconfig.json`), including path aliases and strictness.
- Test runner config, and where existing tests live.
- `.vscode/extensions.json` and settings as weak hints only.
- `browserslist` or a stated browser-support target.

## Code patterns

Open two or three files similar to the one being written (a sibling component, the nearest route, an existing script) and match them: file and folder naming, export style, how props or arguments are typed, how styles are written, how errors are handled, how imports are ordered and aliased, and how much is commented.

## The edit check

Skip this section unless the assistant runs lightweight-webmaster's hooks. Today that means Claude Code with the lightweight-webmaster plugin installed; its session starts with a note saying the edit check is on or off. Elsewhere, run the project's checks yourself as `references/build.md` describes.

The hook runs the project's format or lint command after every edit. It is off unless the user turns it on for this project.

1. If a suitable script exists (for example one that formats or fixes files), ask once: "Run `<command>` automatically after each edit in this project?"
2. Only if the user says yes, record it and confirm what the script prints:

   ```
   node scripts/edit-check.mjs set "<absolute project root>" "<command>"
   ```

3. To turn it off: `node scripts/edit-check.mjs unset "<absolute project root>"`. Run `node scripts/edit-check.mjs --help` for the other commands.

The setting is stored in the user's config folder, never in the repo, so a cloned project can't make the user's machine run its commands.

## Report

Before writing code, state in two or three lines what was found: package manager, the scripts that will be used to check work, formatter and linter, framework and version, and anything ambiguous. Ask about anything ambiguous instead of picking.
