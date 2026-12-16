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
cat > src/lib/truncate.ts <<'J'
export function truncate(text: string, max: number, suffix = '…'): string {
  if (max <= 0) return ''
  if (text.length <= max) return text
  return text.slice(0, Math.max(0, max - suffix.length)).trimEnd() + suffix
}
J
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
printf '{ "compilerOptions": { "strict": true, "module": "ESNext", "moduleResolution": "bundler", "target": "ES2022", "noEmit": true }, "include": ["src"] }\n' > tsconfig.json
