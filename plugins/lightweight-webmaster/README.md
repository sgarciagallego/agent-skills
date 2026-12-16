# lightweight-webmaster

[![Licence: MIT](https://img.shields.io/badge/licence-MIT-blue.svg)](LICENSE)
[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-spec-black.svg)](https://agentskills.io/specification)
[![Agent Plugins 1.1](https://img.shields.io/badge/Agent%20Plugins-1.1-black.svg)](https://github.com/agentplugins/agent-plugins-spec)

Agent skills that help AI coding assistants write web code the way your project already does it, with accessible and lightweight results. They work in any assistant that can install skills, including Claude Code, Codex, GitHub Copilot and Grok Build (formerly Cursor).

The skills have no coding style of their own. They take the style from your project and the approach from the framework's current docs. What they add is a short list of outcomes, set out in Features.

> Called **novicizer** before 0.5.0. If you installed it under that name, uninstall it and install `lightweight-webmaster@novicist`. Edit-check settings saved under the old name are still read.

## ✨ Features

- Your project sets the style. Before writing anything, the assistant reads your instructions (`AGENTS.md`, `CLAUDE.md`), package manager, scripts, formatter and linter config, editor settings and nearby code, and matches them.
- The assistant reads the docs for the version you have installed, starting with docs written for AI tools. It tries docs bundled in the package first, then `llms.txt`, Markdown doc pages and official MCP servers, and only then the normal documentation.
- Code follows the W3C TAG's [Rule of Least Power](https://www.w3.org/2001/tag/doc/leastPower.html): HTML before CSS before JavaScript, and build time before server before client. Links and forms work before JavaScript loads.
- Results meet current WCAG at level AA, use platform features checked against Baseline, ship as little as possible to the browser and keep secrets on the server. Values such as WCAG criteria and Core Web Vitals thresholds are looked up at the source each time, not stored in the skills.

## 🎯 Is it for you?

### Who it's for

- Developers who build websites or web apps with an AI coding assistant and want accessible, lightweight code that matches their project.
- Tasks where assistants often go wrong: modals, popovers, forms, layouts, monorepos and formatter config that disagrees with the code. In the [evals](#-evals), these tasks scored 0 to 67% without the skills and 75 to 100% with them.

### Who it isn't for

- Developers who don't write front-end code. Unit tests and small bug fixes scored the same with and without the skills.
- Anyone whose assistant already gets these patterns right. Tasks often take a few more turns with the skills, which cost between 5% and 75% more in the evals.
- Teams that prefer JavaScript-driven components where plain HTML would do. The skills follow the project's style and keep using any component library it already has. However, they treat accessibility and unnecessary client JavaScript as non-negotiable.

## 🧰 Skills

The repo has two skills, one for each kind of task:

| Skill | Use it for |
|---|---|
| [`lightweight-webmaster-prod`](skills/lightweight-webmaster-prod/SKILL.md) | Production code, client work and take-home tests |
| [`lightweight-webmaster-demo`](skills/lightweight-webmaster-demo/SKILL.md) | Teaching code: sample apps, tutorial companions, talk and video demos. Adds explanatory comments, pinned versions, a test per claim and a "Where to look" README |

## 📦 Installation

<!-- install:start: generated from .agents/install-block.md by scripts/install-block.mjs -->

A plugin updates itself. skills.sh copies editable files into your project, and you update them by hand. Pick one per agent, or every skill shows up twice.

<details>
<summary><strong>Claude Code</strong></summary>

```bash
claude plugin marketplace add sgarciagallego/agent-skills
claude plugin install lightweight-webmaster@novicist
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
codex plugin add lightweight-webmaster@novicist
```

Updates itself at startup.

</details>

<details>
<summary><strong>GitHub Copilot</strong> (CLI and VS Code)</summary>

```bash
copilot plugin marketplace add sgarciagallego/agent-skills
copilot plugin install lightweight-webmaster@novicist
```

Then, once, add to `~/.copilot/settings.json`:

```json
{
  "extraKnownMarketplaces": {
    "novicist": { "source": { "source": "github", "repo": "sgarciagallego/agent-skills" }, "autoUpdate": true }
  }
}
```

In VS Code, run **Chat: Install Plugin From Source**, enter `https://github.com/sgarciagallego/agent-skills` and pick `lightweight-webmaster`. It updates daily.

</details>

<details>
<summary><strong>Gemini CLI</strong> (manual updates)</summary>

```bash
gemini skills install https://github.com/sgarciagallego/agent-skills.git --path plugins/lightweight-webmaster/skills
```

Re-run it to update.

</details>

<details>
<summary><strong>Grok Build, Kiro and other Agent Plugins hosts</strong></summary>

They read the [Agent Plugins](https://github.com/agentplugins/agent-plugins-spec) `plugin.json` at the root of `plugins/lightweight-webmaster`. Install that folder as a plugin, the way your agent's docs describe.

</details>

<details>
<summary><strong>Any other agent, or editable files</strong> (manual updates)</summary>

```bash
npx skills@latest add sgarciagallego/agent-skills -a <agent>  # cursor, opencode, windsurf, amp, gemini-cli; omit -a to choose
```

Pick the skills you want when it asks. To update, run `npx skills@latest update`, and re-run `add` to pick up new skills. You can also copy a folder from `plugins/lightweight-webmaster/skills` into your agent's skills folder; each one is self-contained.

</details>

<!-- install:end -->

## 🚀 Usage

Assistants load a skill on their own when a task matches its description, so you can ask in your own words:

```text
Add an FAQ section to the home page where each answer expands when you click its question.
Build a small demo app for my post on view transitions.
Add a newsletter signup to the footer that posts to our existing endpoint.
```

To call a skill by name in Claude Code, use `/lightweight-webmaster:lightweight-webmaster-prod` or `/lightweight-webmaster:lightweight-webmaster-demo`. Other assistants use the skill's name on its own.

## 🧩 Compatibility

The skills work everywhere. The edit check relies on hooks, which only the Claude Code plugin has so far:

| Feature | Claude Code | Other assistants |
|---|---|---|
| Both skills | ✅ | ✅ |
| Edit check | ✅ | ❌ The skills run the project's checks at the end of each task instead |

## 🔍 The edit check

In Claude Code, the plugin can run your project's format or lint command after each file the assistant edits. Any failures go back to the assistant to fix. It is off by default, and the assistant asks before turning it on for a project.

The setting is stored in `~/.config/lightweight-webmaster/projects.json` (or under `$XDG_CONFIG_HOME`), never in the repo, so a cloned project can't make your machine run its commands. To see or change it from a clone of this repo:

```bash
node skills/lightweight-webmaster-prod/scripts/edit-check.mjs list
node skills/lightweight-webmaster-prod/scripts/edit-check.mjs unset /path/to/project
```

Run the script with `--help` for every command. It needs Node.js.

## 🗂️ Repository structure

lightweight-webmaster lives in `plugins/lightweight-webmaster` of the [agent-skills](https://github.com/sgarciagallego/agent-skills) repo, which holds the marketplaces for every assistant. Shared files live in `core/`, and the build script copies them into each skill:

```text
core/             Shared references and scripts (edit these)
skills/           The two skills, each with its own copy of what it needs
hooks/            Edit check and session note (Claude Code)
evals/            Eval cases for claude plugin eval
scripts/          Build script that copies core/ into each skill and validates it
plugin.json       Agent Plugins manifest
.claude-plugin/   Claude Code plugin manifest
```

## 🛠️ Development

Installers copy a single skill folder and nothing outside it, so every skill gets its own copy of the shared files in `core/`.

1. Edit `core/references/`, `core/scripts/` or a skill's own `SKILL.md`. Don't edit the copies in `skills/*/references/` or `skills/*/scripts/`; each one starts with a note saying so.
2. Run `node scripts/build.mjs` from `plugins/lightweight-webmaster`. It copies the changes into every skill, then checks the skills against the [Agent Skills specification](https://agentskills.io/specification) and `plugin.json` against Agent Plugins 1.1.
3. Run `node scripts/build.mjs --check` before committing. It changes nothing and fails if a copy is out of date or a skill is invalid.

The list of reference files each skill gets is at the top of `scripts/build.mjs`.

## 🧪 Evals

The cases in `evals/` run each task with and without the plugin and score both. Running them needs Claude Code. From `plugins/lightweight-webmaster`:

```bash
claude plugin eval . --allow-tools Write Edit WebFetch --scaffold --no-publish
```

## 📄 Licence

[MIT](LICENSE) © Sergio Garcia Gallego
