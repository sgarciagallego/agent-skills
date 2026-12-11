# novicizer

Agent skills for writing web code, for any AI coding assistant that can install skills. They have no style of their own: they follow each project's conventions and the framework's current documentation, and hold the result to a few outcomes that any project should meet.

- The project decides how code looks. Before writing anything, the assistant reads the project's instructions (`AGENTS.md`, `CLAUDE.md`), package manager, scripts, formatter and linter config, editor settings and nearby code, and matches them.
- Docs come from the source, AI-ready first. When a task depends on how a framework works, the assistant reads the docs for the installed version. It tries docs bundled in the package first, then `llms.txt`, Markdown doc pages and official MCP servers, and only then the normal documentation.
- Code follows the [Rule of Least Power](https://www.w3.org/2001/tag/doc/leastPower.html) from the W3C TAG. HTML comes before CSS, CSS before JavaScript, and build time before server before client. Links and forms work before JavaScript loads.
- Results are accessible, lightweight and secure by default. That means current WCAG at level AA, platform features checked against Baseline, as little as possible shipped to the browser, and secrets kept on the server. Values such as WCAG criteria and Core Web Vitals thresholds are looked up at their source each time, not stored in the skills.

## Skills

There are three skills, one per kind of task:

| Skill | For |
|---|---|
| `novicizer-prod` | Production code, client work and take-home tests |
| `novicizer-demo` | Teaching code: sample apps, tutorial companions, talk and video demos. Adds explanatory comments, pinned versions, a test per claim and a "Where to look" README |
| `novicizer-review` | A read-only review, reported as `file:line` findings for you to pick from |

Assistants load a skill when a task matches its description, or when you ask for it by name.

## Install

### Claude Code

```bash
claude plugin marketplace add sgarciagallego/novicizer
claude plugin install novicizer@novicizer
```

The skills are then `/novicizer:novicizer-prod`, `/novicizer:novicizer-demo` and `/novicizer:novicizer-review`. The plugin also adds a separate reviewer agent and the edit check, described in [The edit check](#the-edit-check).

### Assistants that support Agent Plugins

Codex, GitHub Copilot, Cursor, Kiro and VS Code read the [Agent Plugins](https://github.com/agentplugins/agent-plugins-spec) `plugin.json` at the root of this repo. Install the repo as a plugin the way your assistant's docs describe, and you get the three skills.

### Any assistant that supports Agent Skills

```bash
npx skills add sgarciagallego/novicizer
```

Or copy the folders in `skills/` into your assistant's skills folder (often `.agents/skills/`, or `.claude/skills/` for Claude Code). Each skill folder is self-contained.

## What works where

Skills work in every assistant. The reviewer agent and the edit check need features that only the Claude Code plugin has so far:

| Feature | Claude Code plugin | Other assistants |
|---|---|---|
| The three skills | Yes | Yes |
| Reviewer agent | Yes (`novicizer:reviewer`) | The review skill uses a read-only subagent if your assistant has one, and reviews in the main session otherwise |
| Edit check | Yes | No: the skills run the project's checks at the end of each task instead |

## The edit check

In Claude Code, the plugin can run a project's own format or lint command after every file the assistant edits, and pass any failures back to it to fix. It is off by default. The assistant asks before turning it on for a project, and the setting is stored in `~/.config/novicizer/projects.json` (or under `$XDG_CONFIG_HOME`), never in the repo, so a cloned project can't make your machine run its commands.

```bash
node skills/novicizer-prod/scripts/edit-check.mjs list
node skills/novicizer-prod/scripts/edit-check.mjs unset /path/to/project
```

Run it with `--help` for every command. It needs Node.js.

## Development

The shared instructions live in `core/`. Each skill gets its own copy, because installers copy a single skill folder and nothing outside it.

1. Edit files in `core/references/` or `core/scripts/`, or a skill's own `SKILL.md`. Don't edit the copies in `skills/*/references/` or `skills/*/scripts/`; each starts with a note saying so.
2. Run `node scripts/build.mjs` to copy the changes into every skill and check the skills against the [Agent Skills specification](https://agentskills.io/specification) and `plugin.json` against Agent Plugins 1.0.
3. Run `node scripts/build.mjs --check` before committing. It changes nothing and fails if a copy is out of date or a skill is invalid.

Which reference files each skill gets is set at the top of `scripts/build.mjs`.

## Licence

[MIT](LICENSE)
