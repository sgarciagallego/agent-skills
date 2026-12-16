#!/usr/bin/env bash
set -euo pipefail
mkdir -p src/lib src/components
cat > package.json <<'J'
{
	"name": "catalogue",
	"private": true,
	"type": "module",
	"scripts": { "build": "tsc --noEmit", "lint": "biome check ." },
	"devDependencies": { "@biomejs/biome": "2.3.0", "typescript": "5.9.3" }
}
J
touch pnpm-lock.yaml
printf '{ "formatter": { "indentStyle": "tab" }, "javascript": { "formatter": { "quoteStyle": "single", "semicolons": "always" } } }\n' > biome.json
cat > src/lib/paginate.ts <<'J'
export function pageCount(total: number, perPage: number): number {
	return Math.floor(total / perPage) + 1;
}

export function pageItems<T>(items: T[], page: number, perPage: number): T[] {
	const start = (page - 1) * perPage;
	return items.slice(start, start + perPage);
}
J
cat > src/components/pager.ts <<'J'
import { pageCount } from '../lib/paginate';

export function pagerLinks(total: number, perPage: number, current: number): string[] {
	const count = pageCount(total, perPage);
	return Array.from({ length: count }, (_, i) =>
		i + 1 === current ? `[${i + 1}]` : `${i + 1}`,
	);
}
J
printf '{ "compilerOptions": { "strict": true, "module": "ESNext", "moduleResolution": "bundler", "target": "ES2022", "noEmit": true }, "include": ["src"] }\n' > tsconfig.json
