#!/usr/bin/env bash
set -euo pipefail
mkdir -p packages/web/src/lib packages/api/src
cat > package.json <<'J'
{
  "name": "monorepo",
  "private": true,
  "packageManager": "pnpm@10.12.1",
  "scripts": { "lint": "pnpm -r lint", "test": "pnpm -r test" },
  "devDependencies": { "prettier": "3.6.2", "typescript": "5.9.3" }
}
J
printf 'packages:\n  - "packages/*"\n' > pnpm-workspace.yaml
printf 'lockfileVersion: "9.0"\n' > pnpm-lock.yaml
printf '{ "semi": true, "singleQuote": false }\n' > .prettierrc.json
cat > packages/web/package.json <<'J'
{
	"name": "@monorepo/web",
	"private": true,
	"type": "module",
	"scripts": {
		"lint": "prettier --check src && tsc --noEmit",
		"format": "prettier --write src",
		"test": "vitest run"
	},
	"devDependencies": { "vitest": "3.2.4" }
}
J
printf '{ "semi": false, "singleQuote": true, "useTabs": true }\n' > packages/web/.prettierrc.json
cat > packages/web/src/lib/posts.ts <<'J'
export type Post = { title: string; slug: string; body: string }

export function toPost(title: string, body: string): Post {
	return { title, slug: title.toLowerCase().replaceAll(' ', '-'), body }
}
J
cat > packages/api/src/index.ts <<'J'
export const port = 3000;
J
