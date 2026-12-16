This repo is a plugin marketplace. Each plugin lives in `plugins/<plugin>/`, and every assistant installs from the same files:

- `.claude-plugin/marketplace.json`: the marketplace for Claude Code and Copilot, and Codex's fallback. Its `name` (`novicist`) goes after the `@` in every install command.
- `.agents/plugins/marketplace.json`: Codex's marketplace. It lists the same plugins under the same name.
- `skills.sh.json`: tells `npx skills` where each plugin's `skills/` folder is, because it doesn't look inside `plugins/` on its own.
- `plugins/<plugin>/.claude-plugin/plugin.json` and `plugins/<plugin>/plugin.json` (Agent Plugins 1.1): the same `name`, `version` and `description` in both.
- `plugins/<plugin>/skills/<skill>/SKILL.md`: one folder per skill, directly under `skills/`, with the `name` in its frontmatter matching the folder. Every skill also has `agents/openai.yaml` with `interface.display_name` and `interface.short_description` for the Codex skill picker.

Run `npm run check` after changing any of these. It runs each plugin's build check, parses every `SKILL.md` frontmatter with the same YAML parser the skills installer uses, and checks that the marketplaces, manifests, `skills.sh.json` and README install blocks agree. Also run `claude plugin validate . --strict`.

Skill folders must be self-contained, because installers copy one skill folder and nothing outside it. Shared files live in `plugins/<plugin>/core/`, and each plugin's `scripts/build.mjs` copies them into its skills. Edit `core/`, never the copies, then run `npm run build`. Never use symlinks: Codex drops them on install. A skill reaches another skill by naming it ("use the technical-storyteller-review skill"), not with a `../` path.

Install commands come from [.agents/install-block.md](./.agents/install-block.md) and nowhere else. Edit the block there, then run `npm run build` to copy it into every plugin README.

Adding a plugin means: a folder in `plugins/`, an entry in both marketplaces, a path in `skills.sh.json`, a package in `release-please-config.json` and `.release-please-manifest.json`, a row in the top-level `README.md`, and install markers (`<!-- install:start -->` and `<!-- install:end -->`) in its README.

Commits follow Conventional Commits with the plugin as the scope (`feat(technical-storyteller): …`). release-please releases each plugin separately, tagging it `<plugin>-v<version>` and bumping the version in both of its manifests.

Write in British English. Don't use em dashes in prose: rewrite the sentence with a comma, colon, full stop or brackets.
