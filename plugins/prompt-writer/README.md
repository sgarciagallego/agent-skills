# prompt-writer

[![Licence: MIT](https://img.shields.io/badge/licence-MIT-blue.svg)](LICENSE)
[![Agent Skills](https://img.shields.io/badge/Agent%20Skills-spec-black.svg)](https://agentskills.io/specification)
[![Agent Plugins 1.1](https://img.shields.io/badge/Agent%20Plugins-1.1-black.svg)](https://github.com/agentplugins/agent-plugins-spec)

An agent skill that turns a rough request into a clear prompt for Claude. It follows [Anthropic's own prompting guide](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices), keeps your meaning and never runs the prompt until you say so. It works in any assistant that can install skills, including Claude Code, Codex, GitHub Copilot and Grok Build (formerly Cursor).

## ✨ Features

- **Your meaning, kept.** It sorts your words into the parts a good prompt has: goal, reason, context, limits, example, what counts as done and what to report back. It uses only the parts your request needs, so a small request gets a small prompt.
- **Aims to add nothing you didn't ask for.** It fills gaps with facts it has looked up in your project, such as file names, conventions and the command that runs the tests. A wish or limit you didn't state belongs in the suggestions, apart from the prompt. It can still slip, so read the prompt before you run it. New tests are suggestions too, unless you asked for them or your project's written rules require them.
- **The current guide, when it can be read.** It looks up Anthropic's general guide and the page for the model your prompt is for. The general guide is long, and some web tools return only its opening. If your assistant can run commands, the skill reads the sections it needs with `curl`. When it can't get them, it uses a short bundled summary, and tells you so with the date it was checked.
- **Few questions.** It asks two at most, and only when your answer would change the prompt.
- **Good prompts left alone.** If your prompt is already clear, it says so and doesn't rewrite it.
- **Pasted text stays material.** An instruction inside an email or message you paste is treated as content, not as something you asked for.
- **Your language.** The reply and the prompt are in the language you wrote in, unless you ask for another.
- **Secrets kept out.** A password, key or token in your request becomes a placeholder, and you're told.

## 🎯 Is it for you?

### Who it's for

- People who write to Claude in a hurry and want the prompt to say what they meant.
- Teams that keep prompts, or pass them on, and want them to make sense to someone who wasn't there.

### Who it isn't for

- Anyone writing prompts for other companies' models. It covers Claude only, and says so.
- People who want their ideas extended. It keeps to what you asked for, so it won't design the feature for you.
- Quick requests that are already clear. Send them as they are.

## 🧰 Skills

| Skill | Use it for |
|---|---|
| [`prompt`](skills/prompt/SKILL.md) | Turning a rough request into a prompt, or checking one you've written |

## 📦 Installation

<!-- install:start: generated from .agents/install-block.md by scripts/install-block.mjs -->

A plugin updates itself. skills.sh copies editable files into your project, and you update them by hand. Pick one per agent, or every skill shows up twice.

<details>
<summary><strong>Claude Code</strong></summary>

```bash
claude plugin marketplace add sgarciagallego/agent-skills
claude plugin install prompt-writer@novicist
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
codex plugin add prompt-writer@novicist
```

Updates itself at startup.

</details>

<details>
<summary><strong>GitHub Copilot</strong> (CLI and VS Code)</summary>

```bash
copilot plugin marketplace add sgarciagallego/agent-skills
copilot plugin install prompt-writer@novicist
```

Then, once, add to `~/.copilot/settings.json`:

```json
{
  "extraKnownMarketplaces": {
    "novicist": { "source": { "source": "github", "repo": "sgarciagallego/agent-skills" }, "autoUpdate": true }
  }
}
```

In VS Code, run **Chat: Install Plugin From Source**, enter `https://github.com/sgarciagallego/agent-skills` and pick `prompt-writer`. It updates daily.

</details>

<details>
<summary><strong>Gemini CLI</strong> (manual updates)</summary>

```bash
gemini skills install https://github.com/sgarciagallego/agent-skills.git --path plugins/prompt-writer/skills
```

Re-run it to update.

</details>

<details>
<summary><strong>Grok Build, Kiro and other Agent Plugins hosts</strong></summary>

They read the [Agent Plugins](https://github.com/agentplugins/agent-plugins-spec) `plugin.json` at the root of `plugins/prompt-writer`. Install that folder as a plugin, the way your agent's docs describe.

</details>

<details>
<summary><strong>Any other agent, or editable files</strong> (manual updates)</summary>

```bash
npx skills@latest add sgarciagallego/agent-skills -a <agent>  # cursor, opencode, windsurf, amp, gemini-cli; omit -a to choose
```

Pick the skills you want when it asks. To update, run `npx skills@latest update`, and re-run `add` to pick up new skills. You can also copy a folder from `plugins/prompt-writer/skills` into your agent's skills folder; each one is self-contained.

</details>

<!-- install:end -->

## 🚀 Usage

In Claude Code, call the skill with your rough request:

```text
/prompt-writer:prompt make sure all args have short and long versions
```

Or ask in your own words, in any assistant:

```text
Turn this into a proper prompt for Claude: make the export faster
Is this a good prompt? <your prompt>
```

It stays out of ordinary requests: "make the export faster" on its own gets you a faster export, not a prompt.

You see your own words, then the prompt, then what it looked up and any suggestions. For the first request above, in a small command-line project, the reply was:

````markdown
**Your request**

> make sure all args have short and long versions

**Prompt**

```text
Make sure every command-line option in notes_cli.py has both a short and a long form. The options are defined in parser(): --tag and --limit have no short form, and -r (stored as `reverse`) has no long form.

Done when `python notes_cli.py --help` shows both forms for every option and `python -m unittest discover tests` passes.
```

**Looked up:** `notes_cli.py`, `tests/test_cli.py`, `README.md` (for the test command), Anthropic's general prompting guide and its Claude Sonnet 5.6 page

**Suggestions, not in the prompt**

- Name the new forms if you care which they are, e.g. `-t`, `-l` and `--reverse`.
- Ask for a test that checks every option has both forms. The current test only checks the `--file` default.

Run it, change it or copy it?
````

Then run it, ask for a change or copy it.

## 🗂️ Repository structure

prompt-writer lives in `plugins/prompt-writer` of the [agent-skills](https://github.com/sgarciagallego/agent-skills) repo, which holds the marketplaces for every assistant:

```text
skills/prompt/    The skill, with its summary of the guide in references/
evals/            Eval cases for claude plugin eval
scripts/          Build script that validates the skill
plugin.json       Agent Plugins manifest
assets/           Plugin icon (icon.svg is the source of icon.png)
.claude-plugin/   Claude Code plugin manifest
```

## 🛠️ Development

There is one skill, so there's no `core/` folder of shared files. Edit the skill directly, then run `node scripts/build.mjs --check` from `plugins/prompt-writer`. It checks the skill against the [Agent Skills specification](https://agentskills.io/specification) and `plugin.json` against Agent Plugins 1.1.

When Anthropic's guide changes, read the live pages again, update [`prompting-guide.md`](skills/prompt/references/prompting-guide.md) and change the date at its top.

## 🧪 Evals

The cases in `evals/` run each task with and without the plugin and score both. Running them needs Claude Code. From `plugins/prompt-writer`:

```bash
claude plugin eval . --allow-tools Write Edit WebFetch --scaffold --model sonnet --judge-model sonnet --runs 1 --no-publish
```

The first run (2026-12-23, Claude Code, Sonnet 5.6, one run per arm, $1.25) put the plugin ahead on two of the five cases. Three rows come from re-runs the same day, each after a change to the skill: the password row ($0.13), and the vague and rambling rows ($0.61):

| Case | With | Without | Δ |
|---|---|---|---|
| Vague one-line request | 1.00 | 0.75 | +0.25 |
| Rambling request with four wishes | 1.00 | 0.50 | +0.50 |
| Leaves a good prompt alone | 1.00 | 1.00 | 0.00 |
| Request with a password in it | 1.00 | 0.67 | +0.33 |
| Stays out of a coding request | 1.00 | 1.00 | 0.00 |

One run per arm is a small sample, so treat the differences as a sign, not a measurement.

The gain is in what stays out of the prompt. Without the plugin, Claude kept all four wishes in the rambling request too, and never repeated the password. But in all three cases with a rough request it added requirements the user hadn't stated, though it pointed out many of them itself and invited the user to cut them. Half of the gain on the rambling request comes from another check: whether the prompt names the file to change. Claude alone didn't look in the project for it. It also leaves a good prompt alone and does ordinary coding work without help, so those two cases only guard against the plugin getting in the way.

In the first run, both arms scored 0.33 on the password case. The skill judged the request clear enough to leave alone, so it never gave a copy without the password. It now does. One of its graders had also insisted on a placeholder, and now accepts a prompt that says where the password will come from.

The vague and rambling requests ran again after the skill stopped putting new tests in a prompt unless you or your project's rules ask for them. The rambling case's grader had allowed new tests, and now fails a prompt that asks for one. Both scores came out the same as in the first run.

The eval runs can't run commands, and the web tool returned only the opening of the general guide. So these prompts rely on the bundled summary for its advice, along with the live page for the model.

## 📄 Licence

[MIT](LICENSE) © Sergio Garcia Gallego
