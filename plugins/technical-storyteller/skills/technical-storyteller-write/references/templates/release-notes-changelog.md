<!-- Generated from core/references/templates/release-notes-changelog.md by scripts/build.mjs. Edit that file, not this copy. -->

# Release notes, changelog, migration guide, deprecation notice

**Based on:** Keep a Changelog 1.1.0; Semantic Versioning 2.0.0; devrel guidance adapted from Timonwa, techtrailhead and Postman-Devrel. Sources are in `../sources.md`.

## Changelog (`CHANGELOG.md`)

- Written for humans; never a dump of commits. Latest version first, with an `## [Unreleased]` section at the top.
- Each version is headed `## [1.4.0] - 2026-12-16` (ISO dates). Pulled releases are marked `[YANKED]`.
- Group changes as **Added, Changed, Deprecated, Removed, Fixed, Security**. Put breaking changes first and label them.
- State that the project follows SemVer: MAJOR for incompatible API changes, MINOR for backward-compatible features, PATCH for fixes. Deprecate in a minor release before removing in a major one.

## Release notes

- One audience per document. Two or three lines of highlights at the top.
- Include a change only if a reader would notice it or have to act on it.
- Each entry gives what changed from the reader's side, who it affects, and what to do ("No action needed" said explicitly), with a docs link.
- Describe fixes by their symptom: "Uploads over 10 MB failed silently".

## Migration guide

Who's affected → before and after → numbered steps → how to verify → how to roll back → dates.

## Deprecation notice

What's deprecated, what replaces it, the date it stops working, and what happens if you do nothing.

## Voice notes

Neutral register. No "We're excited to announce" and no emoji headings. The profile's `## release-notes-changelog` template note, if it has one, wins.
