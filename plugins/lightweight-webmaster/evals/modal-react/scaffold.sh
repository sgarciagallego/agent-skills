#!/usr/bin/env bash
set -euo pipefail
mkdir -p src/components
cat > package.json <<'J'
{
  "name": "tees",
  "private": true,
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "tsc -b && vite build",
    "lint": "eslint .",
    "format": "prettier --write ."
  },
  "dependencies": { "react": "19.2.0", "react-dom": "19.2.0" },
  "devDependencies": {
    "@vitejs/plugin-react": "5.0.4",
    "eslint": "9.36.0",
    "prettier": "3.6.2",
    "typescript": "5.9.3",
    "vite": "7.1.0"
  }
}
J
touch package-lock.json
printf '{ "semi": false, "singleQuote": true }\n' > .prettierrc
cat > src/components/ProductPage.tsx <<'J'
import './ProductPage.css'

type Props = { name: string; price: string }

export default function ProductPage({ name, price }: Props) {
  return (
    <main className="product">
      <h1>{name}</h1>
      <p className="product__price">{price}</p>
      <button type="button" className="product__add">
        Add to basket
      </button>
    </main>
  )
}
J
cat > src/components/ProductPage.css <<'J'
.product {
  max-inline-size: 40rem;
  margin-inline: auto;
  padding: 2rem;
}
J
cat > src/main.tsx <<'J'
import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import ProductPage from './components/ProductPage'

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <ProductPage name="Organic cotton tee" price="£24.00" />
  </StrictMode>,
)
J
printf '{ "compilerOptions": { "strict": true, "jsx": "react-jsx", "module": "ESNext", "moduleResolution": "bundler", "target": "ES2022", "noEmit": true }, "include": ["src"] }\n' > tsconfig.json
