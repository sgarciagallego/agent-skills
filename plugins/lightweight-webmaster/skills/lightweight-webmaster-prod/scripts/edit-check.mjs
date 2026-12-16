#!/usr/bin/env node
// Generated from core/scripts/edit-check.mjs by scripts/build.mjs. Edit that file, not this copy.
import { spawnSync } from 'node:child_process';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';

const HELP = `Usage: node scripts/edit-check.mjs <command> [arguments]

Turns lightweight-webmaster's edit check on or off per project. When on, assistants that
run lightweight-webmaster's hooks (Claude Code) run the project's command after every edit.

Commands:
  set <project root> <command>   Turn the check on, running <command> in <project root>
  unset <project root>           Turn the check off
  status [directory]             Show whether the check is on for a directory (default: cwd)
  list                           Show every project with the check on
  hook post-edit                 Hook entry point: read the hook's JSON on stdin, run the check
  hook session-start             Hook entry point: print a note for the session

Output is JSON on stdout. Settings are stored in
$XDG_CONFIG_HOME/lightweight-webmaster/projects.json (default ~/.config), never in a repo,
so a cloned project can't make your machine run its commands.

Exit codes: 0 success, 2 invalid arguments.

Examples:
  node scripts/edit-check.mjs set /home/me/site "npm run format"
  node scripts/edit-check.mjs status`;

const configBase = process.env.XDG_CONFIG_HOME ?? path.join(os.homedir(), '.config');
const configFile = path.join(configBase, 'lightweight-webmaster', 'projects.json');
// The plugin was called novicizer before 0.5.0. Settings saved under the old
// name are still read until the first change saves them under the new one.
const legacyConfigFile = path.join(configBase, 'novicizer', 'projects.json');

function load() {
	try {
		const file = fs.existsSync(configFile) || !fs.existsSync(legacyConfigFile) ? configFile : legacyConfigFile;
		return JSON.parse(fs.readFileSync(file, 'utf8'));
	} catch {
		return {};
	}
}

function save(projects) {
	fs.mkdirSync(path.dirname(configFile), { recursive: true });
	fs.writeFileSync(configFile, `${JSON.stringify(projects, null, '\t')}\n`);
}

// The registered project root that contains `target`, preferring the deepest.
function findRoot(projects, target) {
	const resolved = path.resolve(target);

	return Object.keys(projects)
		.filter(root => resolved === root || resolved.startsWith(root + path.sep))
		.sort((a, b) => b.length - a.length)[0];
}

async function readStdin() {
	let text = '';

	for await (const chunk of process.stdin) text += chunk;

	try {
		return JSON.parse(text || '{}');
	} catch {
		return {};
	}
}

const print = value => process.stdout.write(`${JSON.stringify(value, null, '\t')}\n`);

function fail(message) {
	process.stderr.write(`Error: ${message}\n\n${HELP}\n`);
	process.exit(2);
}

const [action, ...rest] = process.argv.slice(2);
const projects = load();

switch (action) {
	case 'set': {
		const [root, ...command] = rest;

		if (!root || !command.length) fail('set needs a project root and a command.');

		const resolved = path.resolve(root);

		if (!fs.statSync(resolved, { throwIfNoEntry: false })?.isDirectory()) {
			fail(`${resolved} is not a directory. Pass the project's root folder.`);
		}

		projects[resolved] = command.join(' ');
		save(projects);
		print({ root: resolved, command: projects[resolved], enabled: true, config: configFile });
		break;
	}

	case 'unset': {
		const [root] = rest;

		if (!root) fail('unset needs a project root.');

		const resolved = path.resolve(root);
		const existed = resolved in projects;

		delete projects[resolved];
		save(projects);
		print({ root: resolved, enabled: false, changed: existed, config: configFile });
		break;
	}

	case 'status': {
		const root = findRoot(projects, rest[0] ?? process.cwd());

		print({ root: root ?? null, command: root ? projects[root] : null, enabled: Boolean(root) });
		break;
	}

	case 'list':
		print({ projects, config: configFile });
		break;

	case 'hook': {
		const input = await readStdin();

		if (rest[0] === 'session-start') {
			const root = input.cwd && findRoot(projects, input.cwd);

			process.stdout.write(
				[
					'The lightweight-webmaster plugin is installed. For web code, use the lightweight-webmaster-prod skill (lightweight-webmaster-demo for teaching code).',
					root
						? `The lightweight-webmaster edit check is on for ${root}: \`${projects[root]}\` runs after each edit.`
						: 'The lightweight-webmaster edit check is off for this project.',
				].join('\n')
			);
			break;
		}

		if (rest[0] !== 'post-edit') fail('hook needs post-edit or session-start.');

		const target = input.tool_input?.file_path;
		const root = target && findRoot(projects, target);

		if (!root) break;

		const result = spawnSync(projects[root], {
			cwd: root,
			shell: true,
			encoding: 'utf8',
			timeout: 110_000,
		});

		if (result.status === 0) break;

		// Keep the end of the output, where tools print their errors, within the hook's size limit.
		const output = `${result.stdout ?? ''}${result.stderr ?? ''}`.slice(-8000);

		print({
			hookSpecificOutput: {
				hookEventName: 'PostToolUse',
				additionalContext: `The project's edit check (\`${projects[root]}\`) failed after editing ${target}. Fix what it reports:\n\n${output}`,
			},
		});
		break;
	}

	case '--help':
	case '-h':
	case 'help':
		process.stdout.write(`${HELP}\n`);
		break;

	default:
		fail(action ? `Unknown command "${action}".` : 'No command given.');
}
