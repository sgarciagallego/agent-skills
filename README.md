# agent-skills

[![Licence: MIT](https://img.shields.io/badge/licence-MIT-blue.svg)](LICENSE)
[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-spec-black.svg)](https://agentskills.io/specification)
[![Agent Plugins 1.1](https://img.shields.io/badge/Agent%20Plugins-1.1-black.svg)](https://github.com/agentplugins/agent-plugins-spec)

Agent skills and plugins by Sergio Garcia Gallego. They work in any assistant that can install skills, including Claude Code, Codex, GitHub Copilot and Grok Build (formerly Cursor).

## 🧩 Plugins

| Plugin | What it does |
|---|---|
| [lightweight-webmaster](plugins/lightweight-webmaster) | Builds web code that follows each project's own conventions, the framework's current docs and the Rule of Least Power, with accessible and lightweight results |
| [technical-storyteller](plugins/technical-storyteller) | Turns your outline, notes or summary into technical and professional writing that gets your message across, in your own voice, free of AI tells and shaped by a best-practice template |
| [prompt-writer](plugins/prompt-writer) | Turns a rough request into a clear prompt for Claude that follows Anthropic's own prompting guide, keeps your meaning and aims to add nothing you didn't ask for |

Each plugin's README covers what it's for, who it isn't for, and its eval results.

## 📦 Installation

Every plugin installs the same way, from this repo's `novicist` marketplace. A plugin updates itself, while skills.sh copies editable files that you update by hand. Pick one per agent, or every skill shows up twice.

| Agent | Install | Updates itself? |
|---|---|---|
| Claude Code | `claude plugin marketplace add sgarciagallego/agent-skills`, then `claude plugin install <plugin>@novicist` | After a one-time opt-in |
| Codex | `codex plugin marketplace add sgarciagallego/agent-skills`, then `codex plugin add <plugin>@novicist` | Yes, at startup |
| GitHub Copilot | `copilot plugin marketplace add sgarciagallego/agent-skills`, then `copilot plugin install <plugin>@novicist` | After a one-time opt-in |
| Gemini CLI | `gemini skills install https://github.com/sgarciagallego/agent-skills.git --path plugins/<plugin>/skills` | No |
| Any other agent | `npx skills@latest add sgarciagallego/agent-skills -a <agent>` | No |

Each plugin's README has the full steps, including the one-time opt-ins.

## 🗂️ Repository structure

```text
plugins/<name>/        One folder per plugin, with its own README, skills, evals and build script
.claude-plugin/        Claude Code and Copilot marketplace (Codex's fallback)
.agents/plugins/       Codex marketplace
.agents/               Rules for agents working on this repo, including the canonical install block
skills.sh.json         Tells `npx skills` where each plugin's skills are
.github/               Release workflow (release-please, one release per plugin)
```

## 🛠️ Development

From the repo root:

```bash
npm install
npm run check   # every plugin's build check, the frontmatter, manifests, marketplaces and README install blocks
npm run build   # copy core/ into each skill and the install block into each README
```

Run each plugin's evals from its folder with `claude plugin eval . --scaffold --no-publish`. [AGENTS.md](AGENTS.md) has the rules for changing the repo, and for adding a plugin.

Releases use [release-please](https://github.com/googleapis/release-please) with [Conventional Commits](https://www.conventionalcommits.org/). Scope commits by plugin folder; each plugin gets its own changelog and tags (`lightweight-webmaster-v0.4.0`).

## 📄 Licence

[MIT](LICENSE) © Sergio Garcia Gallego
