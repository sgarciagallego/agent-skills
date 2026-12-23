# Anthropic's prompting guide, in short

A summary for when the guide can't be reached. Checked on 2026-12-23 against [Prompting best practices](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices) and [Prompting Claude Opus 5.6](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/prompting-claude-opus-5-6). The live pages win wherever they differ.

## Every prompt

- **Be clear and direct.** Treat Claude as a brilliant new employee who doesn't know your norms. The test: could a colleague with little context follow the prompt without getting confused?
- **Be specific** about the output and its constraints. If you want more than the bare task, say so.
- **Give the reason** behind an instruction. Claude generalises from it.
- **Ask for the action you want.** "Change this function" gets a change, while "can you suggest some changes" may only get suggestions.
- **Say what to do**, rather than what not to do.
- **Number the steps** when their order or completeness matters. Otherwise, general instructions often work better than a hand-written plan.
- **Match the prompt's style to the output you want.** Less Markdown in the prompt can mean less in the answer.
- **Use calm wording.** "Use this tool when…" works better than "CRITICAL: You MUST…", which can make some models overuse the tool.

## When the prompt needs them

- **Examples:** relevant, varied and wrapped in `<example>` tags. Three to five work best for steering format or tone.
- **XML tags:** for prompts that mix instructions, context, examples and inputs. Keep the names descriptive and consistent.
- **Long documents (20,000 tokens or more):** put them at the top and the question at the end, each in its own `<document>` tag. Ask for relevant quotes first.
- **A role:** one sentence, in a system prompt.
- **Research:** say what counts as a successful answer, and ask for claims to be checked across sources.
- **A check at the end:** "Before you finish, verify your answer against…" catches errors, especially in code and maths. Leave it out for Claude Opus 5, which checks its own work and can overdo it.
- **Actions that are hard to undo or that others will see:** say which ones need approval first.

## Claude Opus 5.6

- Its page is for applications that call the API. Claude Code doesn't need those system prompt additions.
- It writes concisely. Ask for full detail if the work needs it.
- It can go slightly over a word limit, so if a limit is strict, ask it to aim for about 70% of it.
- It keeps visual work simple unless asked for more polish.
- Don't ask it to write out its reasoning in the answer: the request can be refused.
