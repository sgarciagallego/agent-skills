#!/usr/bin/env bash
set -euo pipefail
mkdir -p src/components src/pages/api src/layouts
cat > package.json <<'J'
{
  "name": "blog",
  "type": "module",
  "scripts": { "dev": "astro dev", "build": "astro build", "check": "astro check", "format": "prettier --write ." },
  "dependencies": { "astro": "5.14.1" },
  "devDependencies": { "prettier": "3.6.2", "prettier-plugin-astro": "0.14.1", "@astrojs/check": "0.9.4", "typescript": "5.9.3" }
}
J
touch package-lock.json
printf '{ "plugins": ["prettier-plugin-astro"], "useTabs": false, "tabWidth": 2, "singleQuote": false }\n' > .prettierrc
cat > src/components/Footer.astro <<'J'
---
const year = new Date().getFullYear();
---

<footer class="footer">
  <p>&copy; {year} The Blog</p>
</footer>

<style>
  .footer {
    padding-block: 2rem;
  }
</style>
J
cat > src/pages/api/subscribe.ts <<'J'
import type { APIRoute } from "astro";

export const prerender = false;

export const POST: APIRoute = async ({ request }) => {
  const data = await request.formData();
  const email = data.get("email");
  if (typeof email !== "string" || !email.includes("@")) {
    return new Response("Invalid email", { status: 400 });
  }
  return new Response(null, { status: 303, headers: { Location: "/?subscribed=1" } });
};
J
