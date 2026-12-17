<!-- Generated from core/references/voice-profile.template.md by scripts/build.mjs. Edit that file, not this copy. -->

---
name: <Your name>
locale: <en-GB | en-US | en-AU | …>
---

<!--
Voice profile for the technical-storyteller plugin.
Save it as ~/.config/technical-storyteller/voice-profile.md (all projects) or
.agents/technical-storyteller/voice-profile.md in a project (that project only; it wins there).
The technical-storyteller-profile skill can build it from your writing. Delete any section you don't need.
-->

# Voice

Who you are, who you write for, and what they need. One short paragraph.

## Always, in every register

- Spelling and phrasing habits (and informal grammar to keep, not "correct")
- Only what's particular to you: the general rules in `writing-rules.md` apply anyway, so don't repeat them here
- Connectives you actually use
- Words and phrases you never use

## Measured rates

Counted by `scripts/prose-check.mjs` from your writing done without AI help, so drafts can match your numbers instead of a guess. Write the date and which samples were measured. Leave out a register with fewer than about 300 words of samples.

| Register | Words measured | Sentence length (mean / spread / variation) | Em dashes per 1,000 words | Exclamations per 1,000 | Ellipses per 1,000 | Signature phrases |
|---|---|---|---|---|---|---|
| Warm | … | … | … | … | … | "Now," ×… |

## Registers

For each register you write in (warm, tight, warm-professional, spoken, neutral), list your own markers, quoting your writing where you can:

### Warm

- How you open (with a quoted example)
- Transitions, asides, humour, exclamations: what you do and how often
- How you sign off (several examples; never reuse one verbatim)

### Tight

- How you open, how you show evidence, how you end

## Feedback you keep giving

Corrections you find yourself making to AI drafts again and again. Every draft is checked against these.

1. …

# Samples

Short excerpts (two or three sentences each) from writing you did **without** AI help, each followed by a line saying what to copy. Mark any excerpts from AI-assisted pieces you approved separately: they show the register, but they may carry tells.

> …

*Copy:* …

## Patterns to watch in your AI-assisted pieces

Habits your approved AI-assisted writing keeps repeating (headings, closers), so new pieces vary them.

# Template notes

Optional per-template overrides, one `##` heading per template file name (for example `## cover-letter`). They beat the template's generic "Voice notes".
