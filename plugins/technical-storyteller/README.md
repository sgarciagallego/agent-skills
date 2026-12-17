# technical-storyteller

[![Licence: MIT](https://img.shields.io/badge/licence-MIT-blue.svg)](LICENSE)
[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-spec-black.svg)](https://agentskills.io/specification)
[![Agent Plugins 1.1](https://img.shields.io/badge/Agent%20Plugins-1.1-black.svg)](https://github.com/agentplugins/agent-plugins-spec)

Agent skills that turn what you want to say (an outline, notes, an excerpt or a summary) into a finished technical or professional piece that gets your message across to the reader. The result sounds like you and reads as human, not AI. They work in any assistant that can install skills, including Claude Code, Codex, GitHub Copilot and Grok Build (formerly Cursor).

The skills have no voice of their own. Your voice comes from a profile built from your own writing, and the structure of each piece comes from a recognised best-practice source. What the skills add is set out in Features.

## ✨ Features

- **Your message, delivered.** You tell it what you want to say, and the assistant builds the piece around that. Every key point you give reaches the finished piece, in your order unless the reader needs something explained first. It explains terms your reader may not know, adds examples and steps where they help understanding, and checks that a reader could explain your point back after one read.
- **No signs of AI writing.** Every draft is checked twice against a catalogue distilled from Wikipedia's [Signs of AI writing](https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing) field guide and the [humanizer](https://github.com/blader/humanizer) plugin, ranked by strength: inflated significance, not-X-but-Y contrasts, forced triads, trailing "-ing" phrases, chatbot residue and more. It checks rhythm as well as words, because removing tell words tends to leave prose with an even, metronome beat that reads as AI too. It also lists the signs of human writing to keep, so real quirks don't get sanded off.
- **The right template for the piece.** The assistant classifies what you're writing and loads a template built on a recognised source: [Diátaxis](https://diataxis.fr/) for tutorials and explainers, STAR for interview answers, UK careers guidance for CVs and cover letters, [Keep a Changelog](https://keepachangelog.com/) and SemVer, Nygard's ADRs, Google design docs and the Rust RFC template, [Make a README](https://www.makeareadme.com/), Google's CL-description guidance, Conventional Comments and Sessionize for talk abstracts.
- **Your voice, not a generic one.** A voice profile records your openers, transitions, punctuation habits, sign-offs and the corrections you keep making, quoting your own writing. It measures your sentence-length variation and how often you use each habit, so drafts stay at your rate, and it keeps a few longer passages of your writing for the assistant to read before drafting, because real examples teach a style better than any description. When you edit a draft, the assistant can offer your corrections as additions to the profile. Each kind of piece gets a register: warm for blog posts, tight for case studies and CVs, spoken for interview answers, neutral for docs.
- **Nothing made up.** Opinions, anecdotes, numbers and dates come from you or a real source. When one is missing, the assistant asks, or leaves a visible `[TODO]`.

## 🎯 Is it for you?

### Who it's for

- Developers and technical people who write blog posts, docs, case studies or job applications with an AI assistant, and are tired of drafts that sound like a press release.
- People who want a CV, STAR answer, changelog or ADR in the shape reviewers expect, without having to look the format up each time.

### Who it isn't for

- Fiction, marketing copy or academic papers. The templates and registers are built for technical and professional writing.
- Anyone hoping to pass AI text off as hand-written. The skills write in your voice from facts you give them; they won't invent your experience, and they're no help for getting around detectors.
- Writers happy with their assistant's default voice. Building a profile takes a few samples and a few minutes.

## 🧰 Skills

| Skill | Use it for |
|---|---|
| [`technical-storyteller-write`](skills/technical-storyteller-write/SKILL.md) | New pieces: classify, brief, template, draft, remove AI tells twice (with an optional checker script), self-audit |
| [`technical-storyteller-review`](skills/technical-storyteller-review/SKILL.md) | Existing text: report the tells and voice drift, then rewrite with the smallest change if asked |
| [`technical-storyteller-profile`](skills/technical-storyteller-profile/SKILL.md) | Building or updating your voice profile from your own writing |

Also using [humanizer](https://github.com/blader/humanizer)? Both plugins answer requests like "humanize this", so your assistant may pick either one. Name the skill you want ("use technical-storyteller-review"), or add a line to your assistant's instructions file (such as `CLAUDE.md` or `AGENTS.md`) saying which one to use for your writing. The two also differ on one rule: since version 4.0.0, humanizer may add a fact it believes is true to make text more specific, but these skills never add facts you didn't give.

## 📦 Installation

<!-- install:start: generated from .agents/install-block.md by scripts/install-block.mjs -->

A plugin updates itself. skills.sh copies editable files into your project, and you update them by hand. Pick one per agent, or every skill shows up twice.

<details>
<summary><strong>Claude Code</strong></summary>

```bash
claude plugin marketplace add sgarciagallego/agent-skills
claude plugin install technical-storyteller@novicist
```

Third-party marketplaces don't update themselves by default. To turn it on once, open `/plugin`, go to **Marketplaces**, pick `novicist` and turn on auto-update. Or set it in `~/.claude/settings.json`:

```json
{
  "extraKnownMarketplaces": {
    "novicist": { "source": { "source": "github", "repo": "sgarciagallego/agent-skills" }, "autoUpdate": true }
  }
}
```

</details>

<details>
<summary><strong>Codex</strong></summary>

```bash
codex plugin marketplace add sgarciagallego/agent-skills
codex plugin add technical-storyteller@novicist
```

Updates itself at startup.

</details>

<details>
<summary><strong>GitHub Copilot</strong> (CLI and VS Code)</summary>

```bash
copilot plugin marketplace add sgarciagallego/agent-skills
copilot plugin install technical-storyteller@novicist
```

Then, once, add to `~/.copilot/settings.json`:

```json
{
  "extraKnownMarketplaces": {
    "novicist": { "source": { "source": "github", "repo": "sgarciagallego/agent-skills" }, "autoUpdate": true }
  }
}
```

In VS Code, run **Chat: Install Plugin From Source**, enter `https://github.com/sgarciagallego/agent-skills` and pick `technical-storyteller`. It updates daily.

</details>

<details>
<summary><strong>Gemini CLI</strong> (manual updates)</summary>

```bash
gemini skills install https://github.com/sgarciagallego/agent-skills.git --path plugins/technical-storyteller/skills
```

Re-run it to update.

</details>

<details>
<summary><strong>Grok Build, Kiro and other Agent Plugins hosts</strong></summary>

They read the [Agent Plugins](https://github.com/agentplugins/agent-plugins-spec) `plugin.json` at the root of `plugins/technical-storyteller`. Install that folder as a plugin, the way your agent's docs describe.

</details>

<details>
<summary><strong>Any other agent, or editable files</strong> (manual updates)</summary>

```bash
npx skills@latest add sgarciagallego/agent-skills -a <agent>  # cursor, opencode, windsurf, amp, gemini-cli; omit -a to choose
```

Pick the skills you want when it asks. To update, run `npx skills@latest update`, and re-run `add` to pick up new skills. You can also copy a folder from `plugins/technical-storyteller/skills` into your agent's skills folder; each one is self-contained.

</details>

<!-- install:end -->

## 🚀 Usage

Start by building your voice profile. Give the assistant two or more pieces you wrote **without** AI help: files, URLs or pasted text.

```text
Set up my voice profile from these posts: <links or files>
```

Then ask in your own words:

```text
Write my answer to "tell me about a time you disagreed with a teammate". Here's what happened: …
Add the 2.1.0 release to CHANGELOG.md from these notes.
Does this case study sound like AI?
```

To call a skill by name in Claude Code, use `/technical-storyteller:technical-storyteller-write` (or `-review`, `-profile`). Other assistants use the skill's name on its own.

## 🎙️ Your voice profile

The profile is a Markdown file that stays on your machine and is never part of the plugin. The skills use the first one they find:

| Location | Scope |
|---|---|
| `.agents/technical-storyteller/voice-profile.md` (or `.claude/…`) in a project | That project only |
| `~/.config/technical-storyteller/voice-profile.md` (or under `$XDG_CONFIG_HOME`) | Every project |
| `~/.claude/technical-storyteller/voice-profile.md` | Every project (Claude Code fallback) |

Without a profile, the skills write in a plain, neutral voice. The format is in [`voice-profile.template.md`](core/references/voice-profile.template.md).

## 🔎 Keeping the AI tells current

The tells that ship with the plugin are a snapshot from when it was released. Newer ones go in your own `ai-tells.local.md`, saved next to your voice profile, so the list can grow without a plugin update. The skills read every tells file they find (your own, then the project's) alongside the bundled list, and an entry under `## Don't flag` switches a bundled tell off.

To update it, ask for a refresh: "refresh my AI tells". The review skill reads Wikipedia's "Signs of AI writing", the `humanizer` plugin and this plugin's latest list, shows you what's new, and saves only what you approve. You can also edit the file by hand, or say "add this to my tells" during a review.

The bundled list includes the statistical patterns AI detectors look for: predictable word choice, even rhythm, and text with nothing only you could know. These are treated as writing problems to fix. The plugin doesn't try to trick detectors, and nothing can guarantee a pass.

## 🗂️ Repository structure

technical-storyteller lives in `plugins/technical-storyteller` of the [agent-skills](https://github.com/sgarciagallego/agent-skills) repo, which holds the marketplaces for every assistant. Shared files live in `core/`, and the build script copies them into each skill:

```text
core/references/  Shared references and templates (edit these)
skills/           The three skills, each with its own copy of what it needs
evals/            Eval cases for claude plugin eval
scripts/          Build script that copies core/ into each skill and validates it
plugin.json       Agent Plugins manifest
assets/           Plugin icon (icon.svg is the source of icon.png)
.claude-plugin/   Claude Code plugin manifest
```

## 🛠️ Development

Installers copy a single skill folder and nothing outside it, so every skill gets its own copy of the shared files in `core/`.

1. Edit `core/references/` or a skill's own `SKILL.md`. Don't edit the copies in `skills/*/references/`; each one starts with a note saying so.
2. Run `node scripts/build.mjs` from `plugins/technical-storyteller`. It copies the changes into every skill, then checks the skills against the [Agent Skills specification](https://agentskills.io/specification) and `plugin.json` against Agent Plugins 1.1.
3. Run `node scripts/build.mjs --check` before committing. It changes nothing, and it fails if a copy is out of date or a skill is invalid.

The list of reference files each skill gets is at the top of `scripts/build.mjs`.

## 🧪 Evals

The cases in `evals/` run each task with and without the plugin and score both. Running them needs Claude Code. From `plugins/technical-storyteller`:

```bash
claude plugin eval . --allow-tools Write Edit --scaffold --no-publish
```

The first run (2026-12-16, Claude Code, three runs per arm, $4.26) put the plugin ahead on average. The changelog and STAR rows come from a re-run the same day, after their graders were recalibrated ($1.61):

| Case | With | Without | Δ |
|---|---|---|---|
| Doesn't invent facts for a personal post | 0.67 | 0.00 | +0.67 |
| Changelog in Keep a Changelog shape | 1.00 | 1.00 | 0.00 |
| Follows a project voice profile | 1.00 | 0.83 | +0.17 |
| Reviews an AI-written paragraph | 1.00 | 1.00 | 0.00 |
| Stays out of a coding question | 1.00 | 1.00 | 0.00 |
| STAR interview answer | 0.92 | 0.92 | 0.00 |

The first changelog and STAR graders asked one judge to check everything at once, and it failed drafts that were correct. Now the checks that can be exact are regex graders (version heading, breaking change flagged, old entry untouched, no links, no not-X-but-Y), and the judge answers one narrow question. With fair graders, the model writes both pieces well without the plugin, so these two cases show no difference. The review case also scores full marks without the plugin, so it needs a harder paragraph to show one.

## 🙏 Credits

The AI-tells catalogue adapts material from Wikipedia's "Signs of AI writing" (CC BY-SA 4.0) and [blader/humanizer](https://github.com/blader/humanizer) (MIT). Every external source is listed in [`sources.md`](core/references/sources.md).

## 📄 Licence

[MIT](LICENSE) © Sergio Garcia Gallego
