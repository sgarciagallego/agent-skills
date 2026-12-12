#!/usr/bin/env bash
set -euo pipefail
mkdir -p src/lib
cat > package.json <<'J'
{
  "name": "notes",
  "private": true,
  "type": "module",
  "scripts": { "test": "vitest run", "format": "prettier --write ." },
  "devDependencies": { "prettier": "3.6.2", "typescript": "5.9.3", "vitest": "3.2.4" }
}
J
touch package-lock.json
printf '{ "semi": false, "singleQuote": true }\n' > .prettierrc
cat > src/lib/initials.ts <<'J'
export function initials(name: string): string {
  return name
    .split(/\s+/)
    .filter(Boolean)
    .map((part) => part[0].toUpperCase())
    .join('')
}
J
cat > src/lib/initials.test.ts <<'J'
import { describe, expect, it } from 'vitest'
import { initials } from './initials'

describe('initials', () => {
  it('takes the first letter of each word', () => {
    expect(initials('Ada Lovelace')).toBe('AL')
  })

  it('ignores extra spaces', () => {
    expect(initials('  grace   hopper ')).toBe('GH')
  })
})
J
cat > src/lib/slug.ts <<'J'
export function slug(text: string): string {
  return text
    .toLowerCase()
    .trim()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-|-$/g, '')
}
J
cat > src/lib/slug.test.ts <<'J'
import { describe, expect, it } from 'vitest'
import { slug } from './slug'

describe('slug', () => {
  it('lowercases and joins words with hyphens', () => {
    expect(slug('Hello World')).toBe('hello-world')
  })

  it('drops leading and trailing punctuation', () => {
    expect(slug('  ¡Hola!  ')).toBe('hola')
  })
})
J
printf '{ "compilerOptions": { "strict": true, "module": "ESNext", "moduleResolution": "bundler", "target": "ES2022", "noEmit": true }, "include": ["src"] }\n' > tsconfig.json
