# The canonical install block

Every README in this repo uses this install story, word for word, with `<plugin>` swapped for the plugin's name and `<skills>` for its skill folder. Change it here first, then copy it into `README.md` and each `plugins/<plugin>/README.md`.

## Rules

- Lead with installs that update themselves. Fall back to skills.sh, labelled "manual updates", only for agents that have no such install.
- Call a route self-updating only if it updates without the user running a command. Put any one-time opt-in next to its install command.
- Say which routes nobody has run against this repo yet.
- Warn once: install each plugin one way per agent, or every skill shows up twice.

## Routes

| Agent | Route | Updates itself? | Tested here |
|---|---|---|---|
| Claude Code | `@novicist` marketplace (`.claude-plugin/marketplace.json`) | After a one-time opt-in: third-party marketplaces don't auto-update by default | Yes |
| Codex | `@novicist` marketplace (`.agents/plugins/marketplace.json`, falls back to `.claude-plugin/`) | Yes, at startup | Not yet |
| Copilot CLI | `@novicist` marketplace (reads `.claude-plugin/`) | After a one-time `autoUpdate: true` | Not yet |
| VS Code | Chat: Install Plugin From Source | Yes, daily | Not yet |
| Gemini CLI | `gemini skills install` (copies) | No | Not yet |
| Grok Build, Kiro | Agent Plugins `plugin.json` at the plugin root | Depends on the agent | Not yet |
| Everyone else | skills.sh (`skills.sh.json` points at each plugin's `skills/`) | No | Yes (`--list` finds all 6 skills, 2026-12-23) |

Sources (2026-12-16): the Claude Code plugin docs ([loading](https://code.claude.com/docs/en/plugins/loading.md): auto-update is "off for most other marketplaces"); OpenAI's Codex plugin docs; [mattpocock/skills](https://github.com/mattpocock/skills/blob/main/.agents/install-block.md), which verified the Codex, Copilot, VS Code and Gemini routes against the same manifest layout.

## The block

<canonical-block name="install">

A plugin updates itself. skills.sh copies editable files into your project, and you update them by hand. Pick one per agent, or every skill shows up twice.

<details>
<summary><strong>Claude Code</strong></summary>

```bash
claude plugin marketplace add sgarciagallego/agent-skills
claude plugin install <plugin>@novicist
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
codex plugin add <plugin>@novicist
```

Updates itself at startup.

</details>

<details>
<summary><strong>GitHub Copilot</strong> (CLI and VS Code)</summary>

```bash
copilot plugin marketplace add sgarciagallego/agent-skills
copilot plugin install <plugin>@novicist
```

Then, once, add to `~/.copilot/settings.json`:

```json
{
  "extraKnownMarketplaces": {
    "novicist": { "source": { "source": "github", "repo": "sgarciagallego/agent-skills" }, "autoUpdate": true }
  }
}
```

In VS Code, run **Chat: Install Plugin From Source**, enter `https://github.com/sgarciagallego/agent-skills` and pick `<plugin>`. It updates daily.

</details>

<details>
<summary><strong>Gemini CLI</strong> (manual updates)</summary>

```bash
gemini skills install https://github.com/sgarciagallego/agent-skills.git --path <skills>
```

Re-run it to update.

</details>

<details>
<summary><strong>Grok Build, Kiro and other Agent Plugins hosts</strong></summary>

They read the [Agent Plugins](https://github.com/agentplugins/agent-plugins-spec) `plugin.json` at the root of `plugins/<plugin>`. Install that folder as a plugin, the way your agent's docs describe.

</details>

<details>
<summary><strong>Any other agent, or editable files</strong> (manual updates)</summary>

```bash
npx skills@latest add sgarciagallego/agent-skills -a <agent>  # cursor, opencode, windsurf, amp, gemini-cli; omit -a to choose
```

Pick the skills you want when it asks. To update, run `npx skills@latest update`, and re-run `add` to pick up new skills. You can also copy a folder from `<skills>` into your agent's skills folder; each one is self-contained.

</details>

</canonical-block>
