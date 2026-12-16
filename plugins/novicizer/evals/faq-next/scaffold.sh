#!/usr/bin/env bash
set -euo pipefail
mkdir -p app components
cat > package.json <<'J'
{
	"name": "shop",
	"private": true,
	"packageManager": "pnpm@10.12.1",
	"scripts": {
		"dev": "next dev",
		"build": "next build",
		"lint": "biome check .",
		"format": "biome format --write .",
		"typecheck": "tsc --noEmit"
	},
	"dependencies": { "next": "16.2.1", "react": "19.2.0", "react-dom": "19.2.0" },
	"devDependencies": { "@biomejs/biome": "2.3.0", "typescript": "5.9.3" }
}
J
touch pnpm-lock.yaml
cat > biome.json <<'J'
{
	"formatter": { "indentStyle": "tab" },
	"javascript": { "formatter": { "quoteStyle": "single", "semicolons": "always" } }
}
J
cat > app/page.tsx <<'J'
import { Hero } from '@/components/hero';

export default function Home() {
	return (
		<main>
			<Hero />
		</main>
	);
}
J
cat > components/hero.tsx <<'J'
import styles from './hero.module.css';

export function Hero() {
	return (
		<section className={styles.hero}>
			<h1>Fresh produce, delivered</h1>
		</section>
	);
}
J
printf '.hero {\n\tpadding: 2rem;\n}\n' > components/hero.module.css
printf '{ "compilerOptions": { "strict": true, "jsx": "preserve", "paths": { "@/*": ["./*"] } } }\n' > tsconfig.json
