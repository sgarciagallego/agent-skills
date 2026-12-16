# technical-storyteller

Write and review technical and professional writing that reads as human, not AI, and sounds like you.

## What it does

- **Spots the signs of AI writing.** A checklist distilled from Wikipedia's "Signs of AI writing" field guide and the humanizer plugin, sorted by model era. It also lists the signs of human writing to keep, so real quirks don't get sanded off.
- **Picks the right template.** It classifies the piece and loads a template built on a recognised source: Diátaxis for tutorials and explainers, STAR for interview answers, a one-page crib sheet, UK careers guidance for CVs and cover letters, Keep a Changelog and SemVer, Nygard's ADRs, Google design docs and the Rust RFC template, Make a README, Google's guidance on PR descriptions, Conventional Comments and Sessionize for talk abstracts.
- **Writes in your voice.** It follows a voice profile built from your own writing, with registers for different kinds of piece (warm, tight, spoken, neutral).
- **Never invents facts.** Missing opinions, numbers and anecdotes are asked for or flagged, never made up. Every draft is checked twice for AI tells before it's returned.

## Install

```
/plugin marketplace add <owner>/agent-skills
/plugin install technical-storyteller@novicist-skills
```

## Skills

| Skill | Use it to |
|---|---|
| `write` | Draft a new piece: classify → brief → template → draft → remove AI tells twice → self-audit |
| `review` | Check or rewrite existing text: report the tells, then fix them if asked |
| `profile` | Build or update your voice profile from your own writing samples |

## Your voice profile

The first time, ask Claude to "set up my voice profile" and give it two or more pieces you wrote **without** AI help (files, URLs or pasted text). It saves the profile to:

- `~/.claude/technical-storyteller/voice-profile.md`: every project
- `.claude/technical-storyteller/voice-profile.md`: one project (this one wins)

The profile stays on your machine and is never part of the plugin. Without a profile, the plugin writes in a plain, neutral voice. The format is in `skills/write/references/voice-profile.template.md`.

## Sources

All external sources are listed in `skills/write/references/sources.md`. The AI-tells checklist adapts material from Wikipedia (CC BY-SA 4.0) and from blader/humanizer (MIT).

## Licence

MIT
