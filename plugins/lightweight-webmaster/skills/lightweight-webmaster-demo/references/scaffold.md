<!-- Generated from core/references/scaffold.md by scripts/build.mjs. Edit that file, not this copy. -->

# Scaffold a new project

Applies when starting a repo, a take-home test or a demo from scratch, where there are no conventions to discover yet.

## Contents
- Decide with the user
- Create it the official way
- Set up checks
- Document it

## Decide with the user

Ask, rather than choosing, unless a brief already says: the framework (if any), the package manager, the language (JavaScript or TypeScript), the styling approach, and the formatter and linter. Offer the framework's own recommendation as the default when the user has no preference.

## Create it the official way

Use the framework's current official starter or CLI (find it with `references/research.md`), not a hand-written setup. Keep what the starter generates unless the user asks otherwise.

## Set up checks

- Add scripts for formatting, linting, type-checking and tests, named the way the chosen tools document them.
- Keep secrets out of the repo: ignore local environment files, and provide an example file listing every variable with a one-line comment saying what it is and where to get it.
- Offer to turn on the edit check (`references/discover.md`) once the format script exists.

## Document it

A README that lets someone run the project with a few commands: install, environment setup, development server, checks. For a take-home, add a short section on the main decisions and trade-offs.
