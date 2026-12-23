#!/usr/bin/env node
import fs from 'node:fs';
import path from 'node:path';

const HELP = `Usage: node scripts/build.mjs [--check]

Validates the skill against the Agent Skills spec and plugin.json against Agent
Plugins 1.1. This plugin has one skill, so there are no shared files to copy and
the script never changes anything.

Options:
  --check   Accepted so every plugin's script is called the same way
  --help    Show this help

Exit codes: 0 valid, 1 invalid, 2 bad arguments.`;

const root = path.resolve(import.meta.dirname, '..');
const args = process.argv.slice(2);

if (args.includes('--help') || args.includes('-h')) {
	process.stdout.write(`${HELP}\n`);
	process.exit(0);
}

const unknown = args.filter(arg => arg !== '--check');

if (unknown.length) {
	process.stderr.write(`Error: unknown option ${unknown.join(' ')}\n\n${HELP}\n`);
	process.exit(2);
}

const errors = [];

const read = file => fs.readFileSync(file, 'utf8');
const rel = file => path.relative(root, file);

// Agent Skills spec: https://agentskills.io/specification
const FIELDS = ['name', 'description', 'license', 'compatibility', 'metadata', 'allowed-tools'];
const NAME = /^[a-z0-9]+(-[a-z0-9]+)*$/;

function frontmatter(text, file) {
	const match = text.match(/^---\n([\s\S]*?)\n---\n/);

	if (!match) {
		errors.push(`${file}: missing YAML frontmatter`);
		return {};
	}

	const fields = {};

	for (const line of match[1].split('\n')) {
		const field = line.match(/^([^\s:][^:]*):\s*(.*)$/);

		if (field) fields[field[1]] = field[2].replace(/^(["'])(.*)\1$/, '$2');
	}

	return fields;
}

const words = text => text.split(/\s+/).filter(Boolean).length;

for (const skill of fs.readdirSync(path.join(root, 'skills'))) {
	const dir = path.join(root, 'skills', skill);
	const file = path.join(dir, 'SKILL.md');
	const where = rel(file);

	if (!fs.existsSync(file)) {
		errors.push(`${rel(dir)}: no SKILL.md`);
		continue;
	}

	const text = read(file);
	const fields = frontmatter(text, where);

	for (const key of Object.keys(fields)) {
		if (!FIELDS.includes(key)) errors.push(`${where}: "${key}" is not an Agent Skills field (allowed: ${FIELDS.join(', ')})`);
	}

	if (!NAME.test(fields.name ?? '') || fields.name.length > 64) {
		errors.push(`${where}: name must be 1-64 lowercase letters, digits and single hyphens`);
	}

	if (fields.name !== skill) errors.push(`${where}: name "${fields.name}" must match its folder "${skill}"`);

	if (!fields.description || fields.description.length > 1024) {
		errors.push(`${where}: description must be 1-1024 characters (has ${fields.description?.length ?? 0})`);
	}

	if (fields.compatibility !== undefined && (!fields.compatibility || fields.compatibility.length > 500)) {
		errors.push(`${where}: compatibility must be 1-500 characters`);
	}

	if (text.split('\n').length >= 500) errors.push(`${where}: keep SKILL.md under 500 lines`);

	// The spec recommends under 5,000 tokens; 0.75 words per token is a rough estimate.
	if (words(text) / 0.75 > 5000) errors.push(`${where}: SKILL.md is over about 5,000 tokens`);

	const markdown = [file, ...fs.globSync('references/**/*.md', { cwd: dir }).map(name => path.join(dir, name))];

	for (const doc of markdown) {
		const body = fs.existsSync(doc) ? read(doc) : '';

		// Paths must stay inside the skill, because installers copy only the skill's folder.
		for (const variable of body.match(/\$\{(CLAUDE_)?PLUGIN_(ROOT|DATA)\}/g) ?? []) {
			errors.push(`${rel(doc)}: ${variable} only exists inside a plugin; use a path relative to the skill`);
		}

		for (const [, target] of body.matchAll(/`((?:references|scripts|assets)\/[\w./-]+\.\w+)`/g)) {
			if (!fs.existsSync(path.join(dir, target))) errors.push(`${rel(doc)}: ${target} doesn't exist in ${skill}`);
		}

		if (doc !== file && body.split('\n').length > 100 && !/^## Contents$/m.test(body)) {
			errors.push(`${rel(doc)}: reference files over 100 lines need a "## Contents" list`);
		}
	}
}

// Agent Plugins 1.1: https://github.com/agentplugins/agent-plugins-spec
const MANIFEST_FIELDS = ['$schema', 'name', 'version', 'description', 'author', 'homepage', 'repository', 'license', 'keywords', 'extensions'];
const manifest = JSON.parse(read(path.join(root, 'plugin.json')));
const claude = JSON.parse(read(path.join(root, '.claude-plugin/plugin.json')));

if (manifest.$schema !== 'https://agent-plugins.org/schemas/1.1.0/plugin.schema.json') {
	errors.push('plugin.json: $schema must be the Agent Plugins 1.1.0 identifier');
}

for (const key of Object.keys(manifest)) {
	if (!MANIFEST_FIELDS.includes(key)) errors.push(`plugin.json: "${key}" is not an Agent Plugins field`);
}

if (!/^[a-z0-9]+([-.][a-z0-9]+)*$/.test(manifest.name ?? '')) errors.push('plugin.json: invalid name');

for (const key of ['name', 'version', 'description']) {
	if (manifest[key] !== claude[key]) errors.push(`plugin.json and .claude-plugin/plugin.json disagree on "${key}"`);
}

for (const error of errors) process.stderr.write(`Error: ${error}\n`);

if (errors.length) process.exit(1);

process.stderr.write('The skill is valid.\n');
