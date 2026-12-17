<!-- Generated from core/references/routing.md by scripts/build.mjs. Edit that file, not this copy. -->

# Routing: kind of piece → template and register

<!-- scripts/build.mjs also copies this table into the write and review SKILL.md files. Edit it here, then run the build. -->

Pick one row. If two fit, ask which one the user means. Each register is a default, and the voice profile can change it. Template paths are relative to this `references/` folder.

| Kind of piece | Template | Register |
|---|---|---|
| Step-by-step build ("how to build X") | `templates/tutorial.md` | warm |
| Explaining how or why something works, a gotcha or a finding | `templates/explainer.md` | tight, with warm touches |
| Personal or opinion post, site news, a "why I…" | `templates/opinion-post.md` | warm |
| Case study | `templates/case-study.md` | tight |
| CV or CV section | `templates/cv.md` | tight |
| Cover letter | `templates/cover-letter.md` | warm-professional |
| Interview prep sheet | `templates/interview-crib-sheet.md` | notes |
| Answer to a behavioural question ("tell me about a time…") | `templates/star-answer.md` | spoken |
| README | `templates/readme.md` | neutral |
| Release notes, changelog, migration guide, deprecation | `templates/release-notes-changelog.md` | neutral |
| Architecture decision | `templates/adr.md` | neutral |
| RFC or design doc | `templates/rfc-design-doc.md` | tight |
| PR description or code review comments | `templates/pr-description.md` | neutral |
| Talk abstract or CFP | `templates/talk-abstract.md` | warm-professional |
| Talk outline, live demo or demo video script | `templates/talk-outline.md` | spoken |
| Social post or thread | `templates/social-post.md` | warm |
| Email | `templates/email.md` | warm |
| SEO for a post or docs page (titles, descriptions, slugs) | `seo.md` | n/a |

If nothing fits, use the closest template and say which one you used.

## Finding the voice profile

Use the first of these that exists:

1. In the current project: `.agents/technical-storyteller/voice-profile.md`, then `.claude/technical-storyteller/voice-profile.md`
2. For the user: `$XDG_CONFIG_HOME/technical-storyteller/voice-profile.md` (by default `~/.config/technical-storyteller/voice-profile.md`), then `~/.claude/technical-storyteller/voice-profile.md`

If one exists, it beats the generic voice guidance: its registers, its samples and its `# Template notes`. A writing sample the user gives in the conversation beats the profile. The order of strength is: a sample in the conversation, then the profile's template note, then the profile, then the template, then `writing-rules.md`.

The writer's voice samples live in `voice-samples.md` in the same folder as the profile you found. Read that one only; samples from a different folder belong to a different voice.

If you can't read files outside the project, ask the user to paste their profile.

## Finding the writer's tells file

`ai-tells.md` ships with the skill and only changes when the skill is updated. New tells, and corrections to old ones, go in a file of the writer's own, named `ai-tells.local.md`, next to their voice profile. Read every one that exists, not just the first:

1. For the user: `$XDG_CONFIG_HOME/technical-storyteller/ai-tells.local.md` (by default `~/.config/technical-storyteller/ai-tells.local.md`), then `~/.claude/technical-storyteller/ai-tells.local.md`
2. In the current project: `.agents/technical-storyteller/ai-tells.local.md`, then `.claude/technical-storyteller/ai-tells.local.md`

Check a piece against `ai-tells.md` and these files together. Where they disagree, a project file beats a user file, and both beat `ai-tells.md`. An entry under `## Don't flag` switches a bundled tell off.

If the newest `Last refreshed` date in these files, or the `Last checked` date in `ai-tells.md` when there's no file, is more than six months old, mention once that the review skill can refresh the tells. Don't refresh without being asked.
