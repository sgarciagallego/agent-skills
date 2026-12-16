<!-- Generated from core/references/templates/explainer.md by scripts/build.mjs. Edit that file, not this copy. -->

# Explainer, deep dive or finding

**Based on:** Diátaxis explanation; Google Technical Writing One; practice from published technical deep dives. Sources are in `../sources.md`.

## What it is

It explains how or why something works, or reports something the writer found out (a gotcha, an undocumented behaviour). It's discursive: it makes connections, weighs alternatives and can hold opinions. The reader should be able to read it away from the keyboard. If it turns into numbered steps, split those out into a tutorial or how-to.

## Structure

1. **Situated opener:** when, where and why the writer hit this, and what they needed (often two concrete requirements).
2. **What the docs say,** quoted briefly and linked, and what they leave out.
3. **What actually happens,** shown with evidence: a real render, test output, the relevant source lines.
4. **Why,** traced to the cause.
5. **The fix or the takeaway,** with real code and the trade-off.
6. **How it was verified:** tests, versions checked, a demo repo.
7. **Where it stands:** the versions it applies to, what's still open, and a note for readers on older versions.

Name headings for their content ("The attribute that takes the page down"), not "Background" or "Conclusion".

## Rules

- State versions and dates for every behaviour claim.
- Quote primary sources exactly, keep quotes short and link them.
- Gloss each technical term inline the first time it appears.
- Corrections to the published piece are visible and dated.

## Checklist

- [ ] Every behaviour claim was tested or quoted from a source.
- [ ] Versions are listed.
- [ ] One clear takeaway, stated early.
- [ ] Nothing in it is a step-by-step tutorial in disguise.

## Voice notes

Tight register with a few warm touches if the writer has them. Admitting what was wrong is a strength. Keep it. The profile's `## explainer` template note, if it has one, wins.
