<!-- Generated from core/references/templates/rfc-design-doc.md by scripts/build.mjs. Edit that file, not this copy. -->

# RFC or design doc

**Based on:** Malte Ubl, "Design Docs at Google"; the Rust RFC template. Sources are in `../sources.md`.

## Structure

1. **Summary:** one paragraph.
2. **Context and scope:** objective background on the landscape. This isn't the requirements.
3. **Goals and non-goals:** a non-goal is something reasonable that you're choosing not to do.
4. **The design:** an overview first, then detail. Focus on the trade-offs. A diagram helps; pasting whole APIs or schemas doesn't. Include code only for something novel.
5. **Alternatives considered:** often the most important section. Each alternative with why it lost.
6. **Cross-cutting concerns:** security, privacy, accessibility, performance, observability.
7. **Drawbacks** and **unresolved questions.**
8. **Prior art** and **future possibilities,** optionally (from the Rust template).

## Rules

- Fit the doc to the project: 1–3 pages for an incremental change, longer for a big one.
- Don't write one if there are no trade-offs; that's an implementation manual.
- Keep it current until the design ships, and re-read it later.

## Voice notes

Tight register. Name versions and quote the docs. The profile's `## rfc-design-doc` template note, if it has one, wins.
