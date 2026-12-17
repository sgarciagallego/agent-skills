# Changelog

## [0.5.0](https://github.com/sgarciagallego/agent-skills/compare/lightweight-webmaster-v0.4.0...lightweight-webmaster-v0.5.0) (2026-12-17)


### ⚠ BREAKING CHANGES

* **lightweight-webmaster:** install lightweight-webmaster@novicist instead of novicizer@novicizer, and call /lightweight-webmaster:lightweight-webmaster-prod instead of /novicizer:novicizer-prod.

### Features

* **lightweight-webmaster:** rename novicizer to lightweight-webmaster ([24f3a6c](https://github.com/sgarciagallego/agent-skills/commit/24f3a6c861b09b53af66a5c26594d7bc7691c6c1))

## [0.4.0](https://github.com/sgarciagallego/agent-skills/compare/lightweight-webmaster-v0.3.0...lightweight-webmaster-v0.4.0) (2026-12-12)


### Features

* `lightweight-webmaster-prod` now prefers the native `popover` attribute over a scripted dropdown, note or menu ([c337a49](https://github.com/sgarciagallego/agent-skills/commit/c337a4995d3110fa410a4aa9bcf30a49eaeebf7e)).
* `lightweight-webmaster-prod` uses the project's package manager in every command it runs or suggests, including its final report.
* `lightweight-webmaster-prod` names any mismatch between the formatter config and the existing code in its report.
* `lightweight-webmaster-prod` checks that animation respects `prefers-reduced-motion`.
* The build reference covers fonts (system or self-hosted with `font-display`, preloading only what the first view uses) and the main image in the first view (eager, `fetchpriority="high"`, set dimensions).


### Documentation

* "Who it's for" is now two bulleted lists: who it's for and who it isn't for.


### Tests

* Three eval cases: a hero image and custom font on a static site, a new page on a static site, and a new helper in a project that tests its helpers.

## [0.3.0](https://github.com/sgarciagallego/agent-skills/compare/lightweight-webmaster-v0.2.0...lightweight-webmaster-v0.3.0) (2026-12-12)


### Features

* Codex CLI can install the plugin from this repo's marketplace (`.agents/plugins/marketplace.json`).
* GitHub Copilot CLI can install the plugin from this repo's marketplace (`.claude-plugin/marketplace.json`).


### Documentation

* Install commands for GitHub Copilot CLI and Codex CLI.
* New "Who it's for" section with eval results and costs.
* Cursor is now listed as Grok Build.


### Tests

* Four neutral eval cases: a modal in a Radix project, a live search filter, a pagination bug fix and Vitest unit tests.


### Build

* Releases are automated with release-please.
