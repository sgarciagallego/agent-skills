#!/usr/bin/env node
/*
 * Copies the canonical install block from .agents/install-block.md into each
 * plugin's README, between <!-- install:start --> and <!-- install:end -->,
 * with <plugin> and <skills> filled in. With --check it changes nothing and
 * exits 1 if a README is out of date.
 */
import fs from 'node:fs';
import path from 'node:path';

const root = path.resolve(import.meta.dirname, '..');
const check = process.argv.includes('--check');
const source = fs.readFileSync(path.join(root, '.agents/install-block.md'), 'utf8');
const block = source.match(/<canonical-block name="install">\n([\s\S]*?)\n<\/canonical-block>/)?.[1].trim();

if (!block) {
	process.stderr.write('.agents/install-block.md: no <canonical-block name="install">\n');
	process.exit(1);
}

const START = '<!-- install:start: generated from .agents/install-block.md by scripts/install-block.mjs -->';
const END = '<!-- install:end -->';
const stale = [];

for (const plugin of fs.readdirSync(path.join(root, 'plugins'))) {
	const file = path.join(root, 'plugins', plugin, 'README.md');

	if (!fs.existsSync(file)) continue;

	const readme = fs.readFileSync(file, 'utf8');
	const rendered = block.replaceAll('<plugin>', plugin).replaceAll('<skills>', `plugins/${plugin}/skills`);
	const pattern = /<!-- install:start[^>]*-->[\s\S]*?<!-- install:end -->/;

	if (!pattern.test(readme)) {
		stale.push(`plugins/${plugin}/README.md: no ${START.slice(0, 22)}… ${END} markers`);
		continue;
	}

	const updated = readme.replace(pattern, `${START}\n\n${rendered}\n\n${END}`);

	if (updated === readme) continue;

	stale.push(`plugins/${plugin}/README.md`);

	if (!check) fs.writeFileSync(file, updated);
}

const verb = check ? 'Out of date' : 'Updated';

for (const file of stale) process.stderr.write(`${verb}: ${file}\n`);

if (check && stale.length) {
	process.stderr.write('Run `node scripts/install-block.mjs` to update the READMEs.\n');
	process.exit(1);
}
