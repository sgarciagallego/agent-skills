#!/usr/bin/env bash
set -euo pipefail
mkdir -p src/components
cat > package.json <<'J'
{
  "name": "store",
  "private": true,
  "scripts": { "dev": "vite", "build": "vite build", "lint": "eslint ." },
  "dependencies": { "react": "19.2.0", "react-dom": "19.2.0", "lodash": "4.17.21" },
  "devDependencies": { "vite": "7.1.0", "eslint": "9.36.0", "typescript": "5.9.3" }
}
J
touch package-lock.json
cat > src/components/ProductCard.tsx <<'J'
import { useState, useEffect } from "react";
import _ from "lodash";

type Props = { id: string; name: string; price: number; image: string };

export function ProductCard({ id, name, price, image }: Props) {
  const [label, setLabel] = useState("");

  useEffect(() => {
    setLabel(_.capitalize(name));
  }, [name]);

  return (
    <div className="card" onClick={() => (window.location.href = `/products/${id}`)}>
      <img src={image} />
      <div className="title" style={{ color: "#aaa" }}>{label}</div>
      <span>£{price}</span>
    </div>
  );
}
J
