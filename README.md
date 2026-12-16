# agent-skills

[![Licence: MIT](https://img.shields.io/badge/licence-MIT-blue.svg)](LICENSE)
[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-spec-black.svg)](https://agentskills.io/specification)
[![Agent Plugins 1.1](https://img.shields.io/badge/Agent%20Plugins-1.1-black.svg)](https://github.com/agentplugins/agent-plugins-spec)

Agent skills and plugins by Sergio Garcia Gallego. They work in any assistant that can install skills, including Claude Code, Codex, GitHub Copilot and Grok Build (formerly Cursor).

## 🧩 Plugins

| Plugin | What it does |
|---|---|
| [lightweight-webmaster](plugins/lightweight-webmaster) | Builds web code that follows each project's own conventions, the framework's current docs and the Rule of Least Power, with accessible and lightweight results |
| [technical-storyteller](plugins/technical-storyteller) | Writes and reviews technical and professional writing that reads as human, not AI, in your own voice, with a best-practice template for each kind of piece |

Each plugin's README covers what it's for, who it isn't for, and its eval results.

## 📦 Installation

Claude Code and Codex read this repo's marketplaces directly. GitHub Copilot's plugin format hasn't been verified against its docs yet.

### Claude Code

```bash
claude plugin marketplace add sgarciagallego/agent-skills
claude plugin install lightweight-webmaster@novicist
claude plugin install technical-storyteller@novicist
```

### GitHub Copilot

```bash
copilot plugin marketplace add sgarciagallego/agent-skills
copilot plugin install lightweight-webmaster@novicist
```

### Codex CLI

```bash
codex plugin marketplace add sgarciagallego/agent-skills
codex plugin add lightweight-webmaster@novicist
```

### Any other assistant that supports Agent Skills

```bash
npx skills add sgarciagallego/agent-skills
```

This lists every skill in the repo so you can pick. Each skill folder is self-contained.

## 🗂️ Repository structure

```text
plugins/<name>/        One folder per plugin, with its own README, skills, evals and build script
.claude-plugin/        Claude Code and Copilot marketplace
.agents/plugins/       Codex marketplace
skills.sh.json         Tells `npx skills` where each plugin's skills are
.github/               Release workflow (release-please, one release per plugin)
```

## 🛠️ Development

Each plugin builds and tests on its own. From a plugin's folder:

```bash
node scripts/build.mjs --check
claude plugin eval . --scaffold --no-publish
```

Releases use [release-please](https://github.com/googleapis/release-please) with [Conventional Commits](https://www.conventionalcommits.org/). Scope commits by plugin folder; each plugin gets its own changelog and tags (`lightweight-webmaster-v0.4.0`).

## 📄 Licence

[MIT](LICENSE) © Sergio Garcia Gallego
