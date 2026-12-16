#!/usr/bin/env bash
set -euo pipefail
mkdir -p src/content/blog src/layouts src/pages
cat > package.json <<'J'
{
  "name": "site",
  "type": "module",
  "scripts": { "dev": "astro dev", "build": "astro check && astro build", "check": "astro check" },
  "dependencies": { "astro": "4.5.0" },
  "devDependencies": { "@astrojs/check": "0.5.6", "typescript": "5.4.2" }
}
J
cat > package-lock.json <<'J'
{
  "name": "site",
  "lockfileVersion": 3,
  "requires": true,
  "packages": {
    "": { "name": "site", "dependencies": { "astro": "4.5.0" } },
    "node_modules/astro": { "version": "4.5.0", "resolved": "https://registry.npmjs.org/astro/-/astro-4.5.0.tgz" }
  }
}
J
printf '{ "extends": "astro/tsconfigs/strict" }\n' > tsconfig.json
cat > src/layouts/Base.astro <<'J'
---
interface Props {
  title: string;
}

const { title } = Astro.props;
---

<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width" />
    <title>{title}</title>
  </head>
  <body>
    <main>
      <slot />
    </main>
  </body>
</html>
J
cat > src/pages/index.astro <<'J'
---
import Base from "../layouts/Base.astro";
---

<Base title="Home">
  <h1>Hello</h1>
</Base>
J
cat > src/content/blog/first-post.md <<'J'
---
title: First post
pubDate: 2024-03-01
description: Why this site exists.
---

This is the first post.
J
