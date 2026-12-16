#!/usr/bin/env bash
set -euo pipefail
mkdir -p images fonts
cat > package.json <<'J'
{
  "name": "crumb-bakery",
  "private": true,
  "scripts": { "dev": "npx serve .", "format": "prettier --write ." },
  "devDependencies": { "prettier": "3.6.2" }
}
J
touch package-lock.json
printf '{ "singleQuote": false, "tabWidth": 2 }
' > .prettierrc
cat > index.html <<'J'
<!doctype html>
<html lang="en-GB">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Crumb Bakery</title>
    <link rel="stylesheet" href="styles.css" />
  </head>
  <body>
    <header class="site-header">
      <nav aria-label="Main">
        <a href="/" aria-current="page">Home</a>
        <a href="/menu.html">Menu</a>
      </nav>
    </header>
    <main id="main">
      <section class="intro">
        <h1>Crumb Bakery</h1>
        <p>Sourdough and pastries, baked every morning in Leeds.</p>
      </section>
    </main>
  </body>
</html>
J
cat > menu.html <<'J'
<!doctype html>
<html lang="en-GB">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Menu · Crumb Bakery</title>
    <link rel="stylesheet" href="styles.css" />
  </head>
  <body>
    <header class="site-header">
      <nav aria-label="Main">
        <a href="/">Home</a>
        <a href="/menu.html" aria-current="page">Menu</a>
      </nav>
    </header>
    <main id="main">
      <h1>Menu</h1>
      <ul>
        <li>Country sourdough, £5</li>
        <li>Cardamom bun, £3</li>
      </ul>
    </main>
  </body>
</html>
J
cat > styles.css <<'J'
body {
  margin: 0;
  font-family: system-ui, sans-serif;
  line-height: 1.5;
}

.site-header nav {
  display: flex;
  gap: 1rem;
  padding: 1rem;
}

main {
  padding: 1rem;
}
J
head -c 2048 /dev/urandom > images/hero.jpg
head -c 2048 /dev/urandom > fonts/fraunces-variable.woff2
