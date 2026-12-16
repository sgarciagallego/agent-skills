#!/usr/bin/env bash
set -euo pipefail
mkdir -p src/components src/data
cat > package.json <<'J'
{
  "name": "plant-shop",
  "private": true,
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "tsc -b && vite build",
    "format": "prettier --write ."
  },
  "dependencies": { "react": "19.2.0", "react-dom": "19.2.0" },
  "devDependencies": {
    "@vitejs/plugin-react": "5.0.4",
    "prettier": "3.6.2",
    "typescript": "5.9.3",
    "vite": "7.1.0"
  }
}
J
touch package-lock.json
printf '{ "semi": true, "singleQuote": false, "tabWidth": 2 }\n' > .prettierrc
cat > src/data/products.ts <<'J'
export type Product = { id: number; name: string; price: number };

export const products: Product[] = [
  { id: 1, name: "Monstera deliciosa", price: 24 },
  { id: 2, name: "Snake plant", price: 18 },
  { id: 3, name: "Fiddle leaf fig", price: 35 },
  { id: 4, name: "Pothos", price: 12 },
  { id: 5, name: "Peace lily", price: 16 },
  { id: 6, name: "ZZ plant", price: 22 },
];
J
cat > src/components/ProductList.tsx <<'J'
import { products } from "../data/products";
import "./ProductList.css";

export default function ProductList() {
  return (
    <section className="products">
      <h2>Plants</h2>
      <ul className="products__list">
        {products.map((product) => (
          <li key={product.id} className="products__item">
            <span>{product.name}</span>
            <span>£{product.price}</span>
          </li>
        ))}
      </ul>
    </section>
  );
}
J
cat > src/components/ProductList.css <<'J'
.products__list {
  display: grid;
  gap: 0.5rem;
  padding: 0;
  list-style: none;
}

.products__item {
  display: flex;
  justify-content: space-between;
}
J
printf '{ "compilerOptions": { "strict": true, "jsx": "react-jsx", "module": "ESNext", "moduleResolution": "bundler", "target": "ES2022", "noEmit": true }, "include": ["src"] }\n' > tsconfig.json
