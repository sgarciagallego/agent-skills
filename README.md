# novicizer

[![Licence: MIT](https://img.shields.io/badge/licence-MIT-blue.svg)](LICENSE)
[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-spec-black.svg)](https://agentskills.io/specification)
[![Agent Plugins 1.0](https://img.shields.io/badge/Agent%20Plugins-1.0-black.svg)](https://github.com/agentplugins/agent-plugins-spec)

Agent skills that help AI coding assistants write web code the way your project already does it, with accessible and lightweight results. They work in any assistant that can install skills, including Claude Code, Codex, GitHub Copilot and Grok Build (formerly Cursor).

The skills have no coding style of their own. They take the style from your project and the approach from the framework's current docs. What they add is a short list of outcomes, set out in Features.

## ✨ Features

- Your project sets the style. Before writing anything, the assistant reads your instructions (`AGENTS.md`, `CLAUDE.md`), package manager, scripts, formatter and linter config, editor settings and nearby code, and matches them.
- The assistant reads the docs for the version you have installed, starting with docs written for AI tools. It tries docs bundled in the package first, then `llms.txt`, Markdown doc pages and official MCP servers, and only then the normal documentation.
- Code follows the W3C TAG's [Rule of Least Power](https://www.w3.org/2001/tag/doc/leastPower.html): HTML before CSS before JavaScript, and build time before server before client. Links and forms work before JavaScript loads.
- Results meet current WCAG at level AA, use platform features checked against Baseline, ship as little as possible to the browser and keep secrets on the server. Values such as WCAG criteria and Core Web Vitals thresholds are looked up at the source each time, not stored in the skills.

## 🎯 Who it's for

The skills are for you if you build websites or web apps with an AI coding assistant. They steer it towards accessible, lightweight code that matches your project. They help most where assistants often go wrong, such as modals, popovers, forms and layouts. Projects that sit in a monorepo, or whose formatter config disagrees with the code, benefit too. In the [evals](#-evals), those tasks scored 0 to 67% without the skills and 75 to 100% with them.

If you don't write front-end code, expect little difference. Unit tests and small bug fixes scored the same with and without the skills. Tasks often take a few more turns as well, which cost between 5% and 75% more in the evals. If your assistant already gets these patterns right in your projects, that extra spend may not be worth it.

The skills are a poor fit if your team prefers JavaScript-driven components where plain HTML would do. They follow your project's style and keep using any component library you already have. However, they treat accessibility and unnecessary client JavaScript as non-negotiable.

## 🧰 Skills

The repo has two skills, one for each kind of task:

| Skill | Use it for |
|---|---|
| [`novicizer-prod`](skills/novicizer-prod/SKILL.md) | Production code, client work and take-home tests |
| [`novicizer-demo`](skills/novicizer-demo/SKILL.md) | Teaching code: sample apps, tutorial companions, talk and video demos. Adds explanatory comments, pinned versions, a test per claim and a "Where to look" README |

## 📦 Installation

### Claude Code

```bash
claude plugin marketplace add sgarciagallego/novicizer
claude plugin install novicizer@novicizer
```

The plugin adds the two skills and the optional edit check.

### GitHub Copilot CLI

```bash
copilot plugin marketplace add sgarciagallego/novicizer
copilot plugin install novicizer@novicizer
```

### Codex CLI

```bash
codex plugin marketplace add sgarciagallego/novicizer
codex plugin add novicizer@novicizer
```

### Grok Build (formerly Cursor), Kiro and VS Code

These assistants support [Agent Plugins](https://github.com/agentplugins/agent-plugins-spec) and read the `plugin.json` at the root of this repo. Install the repo as a plugin the way your assistant's docs describe.

### Any other assistant that supports Agent Skills

```bash
npx skills add sgarciagallego/novicizer
```

You can also copy the folders in `skills/` into your assistant's skills folder, usually `.agents/skills/`. Each skill folder is self-contained.

## 🚀 Usage

Assistants load a skill on their own when a task matches its description, so you can ask in your own words:

```text
Add an FAQ section to the home page where each answer expands when you click its question.
Build a small demo app for my post on view transitions.
Add a newsletter signup to the footer that posts to our existing endpoint.
```

To call a skill by name in Claude Code, use `/novicizer:novicizer-prod` or `/novicizer:novicizer-demo`. Other assistants use the skill's name on its own.

## 🧩 Compatibility

The skills work everywhere. The edit check relies on hooks, which only the Claude Code plugin has so far:

| Feature | Claude Code | Other assistants |
|---|---|---|
| Both skills | ✅ | ✅ |
| Edit check | ✅ | ❌ The skills run the project's checks at the end of each task instead |

## 🔍 The edit check

In Claude Code, the plugin can run your project's format or lint command after each file the assistant edits. Any failures go back to the assistant to fix. It is off by default, and the assistant asks before turning it on for a project.

The setting is stored in `~/.config/novicizer/projects.json` (or under `$XDG_CONFIG_HOME`), never in the repo, so a cloned project can't make your machine run its commands. To see or change it from a clone of this repo:

```bash
node skills/novicizer-prod/scripts/edit-check.mjs list
node skills/novicizer-prod/scripts/edit-check.mjs unset /path/to/project
```

Run the script with `--help` for every command. It needs Node.js.

## 🗂️ Repository structure

Shared files live in `core/`, and the build script copies them into each skill:

```text
core/             Shared references and scripts (edit these)
skills/           The two skills, each with its own copy of what it needs
hooks/            Edit check and session note (Claude Code)
evals/            Eval cases for claude plugin eval
scripts/          Build script that copies core/ into each skill and validates it
plugin.json       Agent Plugins manifest
.claude-plugin/   Claude Code plugin manifest and marketplace
.agents/plugins/  Codex marketplace
```

## 🛠️ Development

Installers copy a single skill folder and nothing outside it, so every skill gets its own copy of the shared files in `core/`.

1. Edit `core/references/`, `core/scripts/` or a skill's own `SKILL.md`. Don't edit the copies in `skills/*/references/` or `skills/*/scripts/`; each one starts with a note saying so.
2. Run `node scripts/build.mjs`. It copies the changes into every skill, then checks the skills against the [Agent Skills specification](https://agentskills.io/specification) and `plugin.json` against Agent Plugins 1.0.
3. Run `node scripts/build.mjs --check` before committing. It changes nothing and fails if a copy is out of date or a skill is invalid.

The list of reference files each skill gets is at the top of `scripts/build.mjs`.

## 🧪 Evals

The cases in `evals/` run each task with and without the plugin and score both. Running them needs Claude Code:

```bash
claude plugin eval . --allow-tools Write Edit WebFetch --scaffold --no-publish
```

## 📄 Licence

[MIT](LICENSE) © Sergio Garcia Gallego
