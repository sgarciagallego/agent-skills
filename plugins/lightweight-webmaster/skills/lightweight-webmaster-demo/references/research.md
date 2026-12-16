<!-- Generated from core/references/research.md by scripts/build.mjs. Edit that file, not this copy. -->

# Research the framework's current docs

Do this when the task touches how a framework or library works (routing, rendering, data loading, images, configuration, its APIs), before writing the code. Prefer docs written for AI tools, then the normal official docs. Never rely on memory for version-specific details.

## Contents
- Find the version
- Discovery order
- Checking what you fetched
- Recording sources

## Find the version

Read the installed version from the lockfile or `node_modules/<package>/package.json`. If neither exists, use the range in `package.json` and say so. Read docs for that major version; many docs sites keep versioned copies.

## Discovery order

Stop at the first source that answers the question:

1. **Instructions in the project.** The nearest `AGENTS.md` or `CLAUDE.md` may already point at the right docs.
2. **Docs inside the installed package.** Look in `node_modules/<package>/` for an `AGENTS.md`, an `INDEX.md`, a `docs` folder (including under `dist/`), or agent skills. These match the installed version exactly.
3. **`llms.txt` on the docs site.** Take the docs origin from the package's `homepage` field (or its `repository`). Request `<origin>/llms.txt` and `<origin>/docs/llms.txt`; the most specific one wins. Follow its links to versioned or fuller files when the question needs them.
4. **Markdown versions of doc pages.** Many docs sites serve a page as Markdown at the same URL plus `.md`, or when asked for `text/markdown`.
5. **An MCP server the project or user already has configured** for that framework's docs.
6. **Official MCP servers that aren't configured.** Search the [MCP Registry](https://registry.modelcontextprotocol.io). Trust a result only when its namespace matches the project's own domain or GitHub organisation. Suggest it to the user; don't install it.
7. **Third-party docs indexes** (such as Context7), labelled as third-party in anything you report.
8. **The official HTML documentation.**

## Checking what you fetched

- An `llms.txt` must be plain text or Markdown and start with a `#` heading. Some sites return an HTML page with a success status instead; treat that as not found.
- If a page's version doesn't match the installed one, keep looking or say so.
- If no source can be reached, say that the answer is from memory and may be out of date.

## Recording sources

When the answer shapes the code, mention the source and version in the reply (or, in demo mode, in a comment or the README), so it can be checked later.
