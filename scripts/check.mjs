#!/usr/bin/env node
/*
 * Checks that every assistant can install this repo's plugins:
 * - each plugin's own build check passes (skill copies up to date, Agent Skills spec)
 * - every SKILL.md frontmatter parses with `yaml`, the parser the skills installer
 *   uses, so a skill that would be skipped on install fails here first
 * - every skill has an agents/openai.yaml with a display name (Codex skill picker)
 * - the Claude Code and Codex marketplaces list the same plugins, and each entry
 *   matches that plugin's manifests
 * - skills.sh.json points at every plugin's skills folder
 * - each plugin README carries the canonical install block from .agents/install-block.md
 *
 * With --build, runs each plugin's build (updating copies) instead of its check.
 */
import { execFileSync } from 'node:child_process';
import fs from 'node:fs';
import path from 'node:path';
import { parseDocument } from 'yaml';

const root = path.resolve(import.meta.dirname, '..');
const build = process.argv.includes('--build');
const failures = [];
const json = file => JSON.parse(fs.readFileSync(path.join(root, file), 'utf8'));

const plugins = fs.readdirSync(path.join(root, 'plugins')).filter(name => fs.existsSync(path.join(root, 'plugins', name, '.claude-plugin/plugin.json')));

for (const plugin of plugins) {
	const dir = path.join(root, 'plugins', plugin);

	try {
		execFileSync('node', ['scripts/build.mjs', ...(build ? [] : ['--check'])], { cwd: dir, stdio: 'inherit' });
	} catch {
		failures.push(`plugins/${plugin}: build ${build ? 'failed' : 'check failed'}`);
	}

	const claude = json(`plugins/${plugin}/.claude-plugin/plugin.json`);
	const portable = json(`plugins/${plugin}/plugin.json`);

	if (claude.name !== plugin) failures.push(`plugins/${plugin}: .claude-plugin/plugin.json name is "${claude.name}"`);
	if (portable.name !== plugin) failures.push(`plugins/${plugin}: plugin.json name is "${portable.name}"`);

	for (const skill of fs.readdirSync(path.join(dir, 'skills'))) {
		const where = `plugins/${plugin}/skills/${skill}`;
		const match = fs.readFileSync(path.join(dir, 'skills', skill, 'SKILL.md'), 'utf8').match(/^---\r?\n([\s\S]*?)\r?\n---/);

		if (!match) {
			failures.push(`${where}/SKILL.md: no frontmatter`);
		} else {
			const doc = parseDocument(match[1], { strict: true, uniqueKeys: true });
			const data = doc.errors.length ? null : doc.toJS();

			if (doc.errors.length) failures.push(`${where}/SKILL.md: ${doc.errors[0].message.split('\n')[0]}`);

			for (const key of ['name', 'description']) {
				if (data && (typeof data[key] !== 'string' || !data[key].trim())) failures.push(`${where}/SKILL.md: missing \`${key}\``);
			}
		}

		const codex = path.join(dir, 'skills', skill, 'agents/openai.yaml');
		const meta = fs.existsSync(codex) ? parseDocument(fs.readFileSync(codex, 'utf8')).toJS() : null;

		if (!meta?.interface?.display_name || !meta?.interface?.short_description) {
			failures.push(`${where}/agents/openai.yaml: needs interface.display_name and interface.short_description`);
		}
	}
}

const claudeMarket = json('.claude-plugin/marketplace.json');
const codexMarket = json('.agents/plugins/marketplace.json');
const listed = market => market.plugins.map(entry => entry.name).sort();

for (const [file, market] of [['.claude-plugin/marketplace.json', claudeMarket], ['.agents/plugins/marketplace.json', codexMarket]]) {
	if (JSON.stringify(listed(market)) !== JSON.stringify([...plugins].sort())) {
		failures.push(`${file}: lists ${listed(market).join(', ')}; plugins/ has ${plugins.join(', ')}`);
	}

	for (const entry of market.plugins) {
		const source = typeof entry.source === 'string' ? entry.source : entry.source.path;

		if (source !== `./plugins/${entry.name}`) failures.push(`${file}: ${entry.name} source should be ./plugins/${entry.name}`);
	}
}

if (claudeMarket.name !== codexMarket.name) failures.push('The Claude Code and Codex marketplaces have different names');

try {
	execFileSync('node', ['scripts/install-block.mjs', ...(build ? [] : ['--check'])], { cwd: root, stdio: 'inherit' });
} catch {
	failures.push('README install blocks are out of date');
}

const skillPaths = json('skills.sh.json').paths;

for (const plugin of plugins) {
	if (!skillPaths.includes(`./plugins/${plugin}/skills`)) failures.push(`skills.sh.json: missing ./plugins/${plugin}/skills`);
}

if (failures.length) {
	process.stderr.write(`\n${failures.join('\n')}\n\n${failures.length} problem(s).\n`);
	process.exit(1);
}

process.stdout.write(`All ${plugins.length} plugins are installable: manifests, marketplaces, skills.sh.json and SKILL.md frontmatter agree.\n`);
