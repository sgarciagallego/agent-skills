<!-- Generated from core/references/templates/adr.md by scripts/build.mjs. Edit that file, not this copy. -->

# Architecture decision record (ADR)

**Based on:** Michael Nygard, "Documenting Architecture Decisions" (2011). Sources are in `../sources.md`.

Record one architecturally significant decision per ADR: one that affects structure, non-functional characteristics, dependencies, interfaces or construction techniques. Keep it to one or two pages, in Markdown in the repo (e.g. `docs/adr/0007-short-title.md`), numbered in order. Numbers are never reused.

## Sections

1. **Title:** "ADR 7: Generate API clients from the OpenAPI spec". A short noun phrase.
2. **Status:** proposed, accepted, deprecated, or superseded by ADR N (linked).
3. **Context:** the forces at play, stated in a value-neutral way: technical, project and team constraints.
4. **Decision:** in full sentences and the active voice: "We will…".
5. **Consequences:** all of them, positive, negative and neutral. What becomes easier, what becomes harder.

## Rules

- Write it as a conversation with a future developer: full sentences, not a slide.
- Don't delete reversed decisions. Mark them superseded and link to the replacement.

## Voice notes

Neutral register. Record the alternatives considered and why they lost, inside Context or Decision. The profile's `## adr` template note, if it has one, wins.
