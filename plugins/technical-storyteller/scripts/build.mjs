#!/usr/bin/env node
import fs from 'node:fs';
import path from 'node:path';

const HELP = `Usage: node scripts/build.mjs [--check]

Copies the shared files in core/ into each skill, so every skill folder is
self-contained (installers copy a single skill folder), then validates the
skills against the Agent Skills spec and plugin.json against Agent Plugins 1.1.

Options:
  --check   Change nothing; exit 1 if any skill is out of date or invalid
  --help    Show this help

Exit codes: 0 valid and up to date, 1 out of date or invalid, 2 bad arguments.`;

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

const check = args.includes('--check');

// Which shared files each skill gets, as paths under core/references/ without
// ".md". A name ending in "/*" takes every file in that folder. Every skill
// gets every file in core/scripts/, if there is one.
const REFERENCES = {
	'technical-storyteller-write': ['routing', 'writing-rules', 'ai-tells', 'seo', 'sources', 'voice-profile.template', 'voice-samples.template', 'templates/*'],
	'technical-storyteller-review': ['routing', 'writing-rules', 'ai-tells', 'tells-refresh', 'sources', 'templates/*'],
	'technical-storyteller-profile': ['writing-rules', 'ai-tells', 'voice-profile.template', 'voice-samples.template'],
};

const expand = name =>
	name.endsWith('/*')
		? fs
				.readdirSync(path.join(root, 'core/references', name.slice(0, -2)))
				.filter(file => file.endsWith('.md'))
				.map(file => `${name.slice(0, -1)}${file}`)
		: [`${name}.md`];

const MARKER = 'Generated from core/';
const header = (file, comment) =>
	comment === 'md'
		? `<!-- ${MARKER}${file} by scripts/build.mjs. Edit that file, not this copy. -->\n\n`
		: `// ${MARKER}${file} by scripts/build.mjs. Edit that file, not this copy.\n`;

const errors = [];
const changed = [];

const read = file => fs.readFileSync(file, 'utf8');
const rel = file => path.relative(root, file);

// Shebang lines must stay first, so the header goes after one.
function withHeader(source, file) {
	if (file.endsWith('.md')) return header(file, 'md') + source;

	const [first, ...rest] = source.split('\n');

	return first.startsWith('#!')
		? [first, header(file, 'js').trimEnd(), ...rest].join('\n')
		: header(file, 'js') + source;
}

function sync(target, content) {
	const current = fs.existsSync(target) ? read(target) : null;

	if (current === content) return;

	changed.push(rel(target));

	if (!check) {
		fs.mkdirSync(path.dirname(target), { recursive: true });
		fs.writeFileSync(target, content);
	}
}

// Removes generated files that are no longer mapped. Hand-written files are left alone.
function prune(folder, keep) {
	if (!fs.existsSync(folder)) return;

	for (const name of fs.readdirSync(folder, { recursive: true })) {
		const file = path.join(folder, name);

		if (fs.statSync(file).isDirectory() || keep.includes(name) || !read(file).includes(MARKER)) continue;

		changed.push(`${rel(file)} (stale)`);

		if (!check) fs.rmSync(file);
	}
}

const scriptsDir = path.join(root, 'core/scripts');
const scripts = fs.existsSync(scriptsDir) ? fs.readdirSync(scriptsDir) : [];

for (const [skill, references] of Object.entries(REFERENCES)) {
	const dir = path.join(root, 'skills', skill);
	const referenceFiles = references.flatMap(expand);

	for (const file of referenceFiles) {
		const source = `references/${file}`;

		sync(path.join(dir, source), withHeader(read(path.join(root, 'core', source)), source));
	}

	for (const file of scripts) {
		const source = `scripts/${file}`;

		sync(path.join(dir, source), withHeader(read(path.join(root, 'core', source)), source));
	}

	prune(path.join(dir, 'references'), referenceFiles);
	prune(path.join(dir, 'scripts'), scripts);
}

// The routing table from core/references/routing.md goes into these skills' SKILL.md
// between <!-- routing:start --> and <!-- routing:end -->, so each template is linked
// one level from SKILL.md, as the Agent Skills best practices ask.
const ROUTING = ['technical-storyteller-write', 'technical-storyteller-review'];
const routingTable = read(path.join(root, 'core/references/routing.md'))
	.match(/^\| Kind of piece[\s\S]*?(?=\n\n)/m)[0]
	.replace(/`((?:templates\/)?[\w.-]+\.md)`/g, '`references/$1`');

for (const skill of ROUTING) {
	const file = path.join(root, 'skills', skill, 'SKILL.md');
	const text = read(file);
	const block = /<!-- routing:start[^>]*-->[\s\S]*?<!-- routing:end -->/;

	if (!block.test(text)) {
		errors.push(`${rel(file)}: missing <!-- routing:start --> and <!-- routing:end --> markers`);
		continue;
	}

	// Rows whose file this skill doesn't ship (SEO in review) are left out.
	const table = routingTable
		.split('\n')
		.filter(row => !/`(references\/[\w./-]+)`/.test(row) || fs.existsSync(path.join(root, 'skills', skill, row.match(/`(references\/[\w./-]+)`/)[1])))
		.join('\n');

	sync(file, text.replace(block, `<!-- routing:start: generated from core/references/routing.md by scripts/build.mjs -->\n\n${table}\n\n<!-- routing:end -->`));
}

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

const verb = check ? 'Out of date' : 'Updated';

for (const file of changed) process.stderr.write(`${verb}: ${file}\n`);
for (const error of errors) process.stderr.write(`Error: ${error}\n`);

if (errors.length || (check && changed.length)) {
	if (check && changed.length) process.stderr.write('Run `node scripts/build.mjs` to update the skills.\n');
	process.exit(1);
}

process.stderr.write(`Skills are up to date and valid (${changed.length} files written).\n`);
