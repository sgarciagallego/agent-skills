#!/usr/bin/env bash
set -euo pipefail
mkdir -p _includes css
cat > package.json <<'J'
{
  "name": "notes",
  "private": true,
  "type": "module",
  "scripts": { "start": "eleventy --serve", "build": "eleventy" },
  "devDependencies": { "@11ty/eleventy": "3.1.2" }
}
J
touch package-lock.json
cat > eleventy.config.js <<'J'
export default function (eleventyConfig) {
	eleventyConfig.addPassthroughCopy('css');
}
J
printf 'root = true\n\n[*]\nindent_style = tab\ninsert_final_newline = true\n' > .editorconfig
cat > css/site.css <<'J'
body {
	font-family: system-ui, sans-serif;
	margin: 0;
}
J
printf -- '---\ntitle: Home\n---\n\nNotes on making things for the web.\n' > index.md
printf -- '---\ntitle: Blog\npermalink: /blog/\n---\n\nPosts will go here.\n' > blog.md
printf -- '---\ntitle: About\npermalink: /about/\n---\n\nWho writes these notes.\n' > about.md
