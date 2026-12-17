#!/usr/bin/env node
// Generated from core/scripts/prose-check.mjs by scripts/build.mjs. Edit that file, not this copy.
import fs from 'node:fs';

const HELP = `Usage: node scripts/prose-check.mjs [options] <file...>

Counts the deterministic signs of AI writing in Markdown or plain text, and
measures rhythm and punctuation rates. It reports; it never edits. Code blocks,
inline code, frontmatter and link targets are ignored.

With several files it also prints totals across them, which is how the profile
skill measures a writer's own rates from their samples.

Options:
  --locale <locale>       Flag spellings from the other side of the Atlantic.
                          en-GB, en-AU, en-NZ, en-IE and en-ZA use British
                          spelling; en-US uses American. en-CA mixes both, so
                          it isn't checked.
  --signature <phrase>    Count a phrase the writer uses (repeatable),
                          for example --signature "Now," --signature "..."
  --json                  Print the result as JSON
  --help                  Show this help

Exit codes: 0 report printed, 2 bad arguments or unreadable file.`;

// Word lists mirror references/ai-tells.md. Keep them in step when it changes.
const AI_WORDS = [
	'additionally', 'delve', 'delves', 'delving', 'tapestry', 'testament', 'intricate', 'intricacies', 'meticulous', 'meticulously',
	'pivotal', 'realm', 'embark', 'beacon', 'bustling', 'vibrant', 'fostering', 'foster', 'highlighting', 'showcasing', 'showcase',
	'emphasising', 'emphasizing', 'enhance', 'enhancing', 'robust', 'seamless', 'seamlessly', 'crucial', 'landscape', 'leverage',
	'leveraging', 'multifaceted', 'prioritise', 'prioritize', 'universally', 'underscore', 'underscores', 'empower', 'empowering',
];

const PATTERNS = [
	['not-x-but-y', /\b(not (just|only|merely)\b[^.!?]*\bbut\b|(it|this|that)['’]?s not [^.!?]*, (it|this|that)['’]?s\b|\b(was|is|are|were)n['’]?t (just|only|merely)\b)/gi],
	['rather-than correction', /\brather than\b/gi],
	['trailing -ing rider', /,\s+(highlighting|ensuring|reflecting|underscoring|showcasing|fostering|emphasi[sz]ing|preserving|maintaining|demonstrating|cementing|solidifying)\b/gi],
	['inflated significance', /\b(stands as|serves as|a testament to|plays? a (pivotal|crucial|vital|key) role|evolving landscape|marks a shift|setting the stage|indelible mark|paradigm shift)\b/gi],
	['staged run-up', /\b(here['’]s the thing|let['’]s dive in|here['’]s what you need to know|the part nobody tells you|honestly\?)/gi],
	['one-line closer', /\b(that['’]s the real win|let that sink in|and that changes everything|that['’]s the point)\b/gi],
	['numbered triad', /\bfirst,[^]*?\bsecond,[^]*?\bthird,/gi],
	['summary opener', /^(in summary|in conclusion|overall|ultimately|wrapping up)\b/gim],
	['writing about the document', /\b(this (post|article|guide) (will|explores)|in this (section|post|article),? we['’]ll|the table below)\b/gi],
	['chatbot residue', /\b(certainly!|great question|i hope this helps|let me know if you['’]d like|as of my last update)\b/gi],
	['placeholder', /(\b20\d\d-XX-XX\b|INSERT_[A-Z_]+|\[(Company|Name|Your) [^\]]*\]|example\.com\/source)/g],
	['tool artefact', /(contentReference\[oaicite|utm_source=chatgpt)/g],
];

// Which spelling each locale follows. Canadian English mixes British and American
// (colour but organize), so a word list can't check it fairly.
const LOCALES = { 'en-GB': 'british', 'en-AU': 'british', 'en-NZ': 'british', 'en-IE': 'british', 'en-ZA': 'british', 'en-US': 'american', 'en-CA': null };

// Common words only; a full list would need a dictionary. Oxford -ize is valid en-GB, so -ize is a prompt to check, not an error.
const SPELLING = [
	['colour', 'color'], ['behaviour', 'behavior'], ['favourite', 'favorite'], ['honour', 'honor'], ['labour', 'labor'],
	['centre', 'center'], ['metre', 'meter'], ['theatre', 'theater'], ['catalogue', 'catalog'], ['dialogue', 'dialog'],
	['organise', 'organize'], ['realise', 'realize'], ['recognise', 'recognize'], ['analyse', 'analyze'], ['optimise', 'optimize'],
	['prioritise', 'prioritize'], ['customise', 'customize'], ['minimise', 'minimize'], ['summarise', 'summarize'], ['sanitise', 'sanitize'],
	['normalise', 'normalize'], ['initialise', 'initialize'], ['serialise', 'serialize'], ['utilise', 'utilize'], ['apologise', 'apologize'],
	['defence', 'defense'], ['licence', 'license'], ['grey', 'gray'], ['cosy', 'cozy'], ['travelled', 'traveled'], ['modelling', 'modeling'],
];

function parseArgs(argv) {
	const options = { locale: null, signatures: [], json: false, files: [] };

	for (let i = 0; i < argv.length; i++) {
		const arg = argv[i];

		if (arg === '--help' || arg === '-h') options.help = true;
		else if (arg === '--json') options.json = true;
		else if (arg === '--locale') options.locale = argv[++i];
		else if (arg === '--signature') options.signatures.push(argv[++i]);
		else if (arg.startsWith('--')) throw new Error(`unknown option ${arg}`);
		else options.files.push(arg);
	}

	if (options.locale && !(options.locale in LOCALES)) throw new Error(`--locale must be one of ${Object.keys(LOCALES).join(', ')}`);
	if (options.signatures.some(sig => !sig)) throw new Error('--signature needs a phrase');
	if (!options.help && !options.files.length) throw new Error('give at least one file');

	return options;
}

// Strips what isn't prose, keeping line breaks so line numbers still match the file.
function prose(text) {
	const blank = match => match.replace(/[^\n]/g, ' ');

	return text
		.replace(/^---\n[\s\S]*?\n---\n/, blank)
		.replace(/^(```|~~~)[\s\S]*?^\1/gm, blank)
		.replace(/`[^`\n]+`/g, 'CODE')
		.replace(/!?\[([^\]]*)\]\([^)]*\)/g, '$1')
		.replace(/<[^>\n]+>/g, ' ')
		.replace(/https?:\/\/\S+/g, 'URL');
}

const lineOf = (text, index) => text.slice(0, index).split('\n').length;

// Prose paragraphs only: headings, lists, tables and quotes have their own rhythm.
function paragraphs(text) {
	return text
		.split(/\n\s*\n/)
		.map(block => block.trim())
		.filter(block => block && !/^(#|[-*+] |\d+[.)] |\||>)/.test(block));
}

const ABBREVIATIONS = /\b(e\.g|i\.e|etc|vs|Mr|Mrs|Ms|Dr|approx|incl)\.$/i;

function sentences(paragraph) {
	const parts = paragraph.replace(/\s+/g, ' ').split(/(?<=[.!?…]["'’”)]?)\s+(?=["'‘“(]?[A-Z0-9])/);
	const merged = [];

	for (const part of parts) {
		if (merged.length && ABBREVIATIONS.test(merged.at(-1))) merged[merged.length - 1] += ` ${part}`;
		else merged.push(part);
	}

	return merged;
}

const countWords = text => (text.match(/[A-Za-z0-9’'-]+/g) ?? []).length;

const mean = values => (values.length ? values.reduce((a, b) => a + b, 0) / values.length : 0);
const spread = values => {
	const m = mean(values);
	return values.length > 1 ? Math.sqrt(mean(values.map(v => (v - m) ** 2))) : 0;
};
const round = value => Math.round(value * 10) / 10;

function analyse(raw, options) {
	const text = prose(raw);
	const paras = paragraphs(text);
	const sentenceList = paras.flatMap(sentences);
	const lengths = sentenceList.map(countWords).filter(Boolean);
	const words = countWords(text);
	const per1000 = count => round((count / Math.max(words, 1)) * 1000);

	// Even beat: four or more sentences in a row within three words of the run's first sentence.
	// Shorter runs are common in human writing too, so they aren't reported.
	const evenRuns = [];
	let start = 0;
	for (let i = 1; i <= lengths.length; i++) {
		if (i < lengths.length && Math.abs(lengths[i] - lengths[start]) <= 3) continue;
		if (i - start >= 4) evenRuns.push({ sentences: i - start, words: lengths.slice(start, i), first: sentenceList[start].slice(0, 60) });
		start = i;
	}

	// The same first word three or more times in a row.
	const repeatedOpeners = [];
	const openers = sentenceList.map(s => (s.match(/[A-Za-z’']+/) ?? [''])[0].toLowerCase()).map(w => (w === 'code' ? '' : w));
	let run = 1;
	for (let i = 1; i <= openers.length; i++) {
		if (i < openers.length && openers[i] && openers[i] === openers[i - 1]) {
			run++;
			continue;
		}
		if (run >= 3) repeatedOpeners.push({ word: openers[i - 1], times: run });
		run = 1;
	}

	const hits = [];
	const wordPattern = new RegExp(`\\b(${AI_WORDS.join('|')})\\b`, 'gi');
	for (const match of text.matchAll(wordPattern)) hits.push({ kind: 'ai vocabulary', text: match[0], line: lineOf(text, match.index) });
	for (const [kind, pattern] of PATTERNS) {
		for (const match of text.matchAll(pattern)) hits.push({ kind, text: match[0].slice(0, 80), line: lineOf(text, match.index) });
	}

	const spelling = LOCALES[options.locale];
	if (spelling) {
		const wrong = spelling === 'british' ? 1 : 0;
		for (const pair of SPELLING) {
			const pattern = new RegExp(`\\b${pair[wrong]}(s|d|r|rs|ing|ation|ations)?\\b`, 'gi');
			for (const match of text.matchAll(pattern)) {
				hits.push({ kind: `${spelling === 'british' ? 'American' : 'British'} spelling`, text: `${match[0]} (${pair[1 - wrong]})`, line: lineOf(text, match.index) });
			}
		}
	}

	const todos = [...raw.matchAll(/\[TODO[^\]]*\]/g)].map(match => ({ text: match[0].slice(0, 80), line: lineOf(raw, match.index) }));
	const paraLengths = paras.map(p => sentences(p).length);

	return {
		words,
		sentences: lengths.length,
		sentenceLength: { mean: round(mean(lengths)), spread: round(spread(lengths)), variation: Math.round((spread(lengths) / Math.max(mean(lengths), 1)) * 100) / 100, longest: Math.max(0, ...lengths), over30: lengths.filter(n => n > 30).length },
		paragraphLength: { mean: round(mean(paraLengths)), spread: round(spread(paraLengths)), paragraphs: paraLengths.length },
		per1000Words: {
			emDashes: per1000((text.match(/—| -- /g) ?? []).length),
			exclamations: per1000((text.match(/!(?!\[)/g) ?? []).length),
			ellipses: per1000((text.match(/\.\.\.|…/g) ?? []).length),
			questions: per1000((text.match(/\?/g) ?? []).length),
			brackets: per1000((text.match(/\(/g) ?? []).length),
		},
		signatures: Object.fromEntries(options.signatures.map(sig => [sig, (text.split(sig).length - 1)])),
		evenRuns,
		repeatedOpeners,
		hits: hits.sort((a, b) => a.line - b.line),
		todos,
	};
}

function print(name, r) {
	const out = [`# ${name}`, ''];
	out.push(`${r.words} words, ${r.sentences} sentences in ${r.paragraphLength.paragraphs} prose paragraphs`);
	out.push(`Sentence length: mean ${r.sentenceLength.mean}, spread ${r.sentenceLength.spread}, variation ${r.sentenceLength.variation}, longest ${r.sentenceLength.longest}, over 30 words: ${r.sentenceLength.over30}`);
	out.push(`Paragraph length (sentences): mean ${r.paragraphLength.mean}, spread ${r.paragraphLength.spread}`);
	out.push(`Per 1,000 words: ${Object.entries(r.per1000Words).map(([k, v]) => `${k} ${v}`).join(', ')}`);
	if (Object.keys(r.signatures).length) out.push(`Signatures: ${Object.entries(r.signatures).map(([k, v]) => `"${k}" ×${v}`).join(', ')}`);
	// A rough guide from a handful of pieces, not a rule: short pieces vary less, so they get no note.
	if (r.words >= 300 && r.sentenceLength.variation < 0.5) {
		out.push('', `Variation ${r.sentenceLength.variation} is on the low side: sentence lengths may read as even. Compare with the writer's own figure in the profile, which beats this rough guide.`);
	}
	if (r.evenRuns.length) {
		out.push('', 'Even beat (4+ sentences of about the same length in a row):');
		for (const run of r.evenRuns) out.push(`- ${run.sentences} sentences of ${run.words.join(', ')} words, from "${run.first}…"`);
	}
	if (r.repeatedOpeners.length) {
		out.push('', 'Same opening word in a row:');
		for (const run of r.repeatedOpeners) out.push(`- "${run.word}" ×${run.times}`);
	}
	if (r.hits.length) {
		out.push('', 'Possible tells (check each in context; one alone is weak):');
		for (const hit of r.hits) out.push(`- line ${hit.line}: ${hit.kind}: ${hit.text}`);
	}
	if (r.todos.length) {
		out.push('', 'TODOs:');
		for (const todo of r.todos) out.push(`- line ${todo.line}: ${todo.text}`);
	}
	return out.join('\n');
}

let options;
try {
	options = parseArgs(process.argv.slice(2));
} catch (error) {
	process.stderr.write(`Error: ${error.message}\n\n${HELP}\n`);
	process.exit(2);
}

if (options.help) {
	process.stdout.write(`${HELP}\n`);
	process.exit(0);
}

const results = {};
for (const file of options.files) {
	try {
		results[file] = analyse(fs.readFileSync(file, 'utf8'), options);
	} catch (error) {
		process.stderr.write(`Error: can't read ${file}: ${error.message}\n`);
		process.exit(2);
	}
}

if (options.files.length > 1) {
	results['(all files)'] = analyse(options.files.map(file => fs.readFileSync(file, 'utf8')).join('\n\n'), options);
}

process.stdout.write(options.json ? `${JSON.stringify(results, null, '\t')}\n` : `${Object.entries(results).map(([name, r]) => print(name, r)).join('\n\n')}\n`);
