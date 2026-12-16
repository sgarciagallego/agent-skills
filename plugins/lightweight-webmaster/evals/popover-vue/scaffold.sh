#!/usr/bin/env bash
set -euo pipefail
mkdir -p src/components
cat > package.json <<'J'
{
  "name": "basket",
  "private": true,
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "vue-tsc -b && vite build",
    "lint": "eslint .",
    "format": "prettier --write src/"
  },
  "dependencies": { "vue": "3.5.22" },
  "devDependencies": {
    "@vitejs/plugin-vue": "6.0.1",
    "eslint": "9.36.0",
    "eslint-plugin-vue": "10.5.0",
    "prettier": "3.6.2",
    "typescript": "5.9.3",
    "vite": "7.1.0",
    "vue-tsc": "3.1.0"
  }
}
J
touch package-lock.json
printf '{ "semi": false, "singleQuote": true, "printWidth": 100 }\n' > .prettierrc.json
cat > src/components/PriceSummary.vue <<'J'
<script setup lang="ts">
defineProps<{ subtotal: string; delivery: string }>()
</script>

<template>
  <dl class="summary">
    <dt>Subtotal</dt>
    <dd>{{ subtotal }}</dd>
    <dt>Delivery</dt>
    <dd>{{ delivery }}</dd>
  </dl>
</template>

<style scoped>
.summary {
  display: grid;
  grid-template-columns: 1fr auto;
  gap: 0.5rem 1rem;
}
</style>
J
cat > src/App.vue <<'J'
<script setup lang="ts">
import PriceSummary from './components/PriceSummary.vue'
</script>

<template>
  <main>
    <h1>Your basket</h1>
    <PriceSummary subtotal="£32.00" delivery="£3.95" />
  </main>
</template>
J
