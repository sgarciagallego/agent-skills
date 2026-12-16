#!/usr/bin/env bash
set -euo pipefail
mkdir -p src/lib src/routes
cat > package.json <<'J'
{
	"name": "store",
	"private": true,
	"type": "module",
	"scripts": {
		"dev": "vite dev",
		"build": "vite build",
		"check": "svelte-kit sync && svelte-check --tsconfig ./tsconfig.json",
		"format": "prettier --write .",
		"lint": "prettier --check . && eslint ."
	},
	"devDependencies": {
		"@sveltejs/adapter-auto": "6.1.0",
		"@sveltejs/kit": "2.43.2",
		"@sveltejs/vite-plugin-svelte": "6.2.0",
		"prettier": "3.6.2",
		"prettier-plugin-svelte": "3.4.0",
		"svelte": "5.39.6",
		"svelte-check": "4.3.2",
		"typescript": "5.9.3",
		"vite": "7.1.0"
	}
}
J
touch package-lock.json
printf '{ "useTabs": true, "singleQuote": true, "trailingComma": "none", "printWidth": 100, "plugins": ["prettier-plugin-svelte"] }\n' > .prettierrc
cat > src/lib/ProductGrid.svelte <<'J'
<script lang="ts">
	type Product = { id: string; name: string; price: string; image: string };

	let { products }: { products: Product[] } = $props();
</script>

<ul class="grid">
	{#each products as product (product.id)}
		<li class="card">
			<img src={product.image} alt="" width="320" height="240" />
			<h2><a href="/products/{product.id}">{product.name}</a></h2>
			<p>{product.price}</p>
		</li>
	{/each}
</ul>

<style>
	.grid {
		display: grid;
		grid-template-columns: repeat(auto-fill, minmax(16rem, 1fr));
		gap: 1.5rem;
		list-style: none;
		padding: 0;
	}

	.card {
		border: 1px solid #ddd;
		border-radius: 0.5rem;
		padding: 1rem;
	}
</style>
J
cat > src/routes/+page.svelte <<'J'
<script lang="ts">
	import ProductGrid from '$lib/ProductGrid.svelte';

	let { data } = $props();
</script>

<h1>Products</h1>
<ProductGrid products={data.products} />
J
