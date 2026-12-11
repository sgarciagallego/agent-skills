#!/usr/bin/env bash
set -euo pipefail
mkdir -p src/lib
cat > package.json <<'J'
{
	"name": "checkout",
	"private": true,
	"type": "module",
	"packageManager": "pnpm@10.12.1",
	"scripts": {
		"lint": "prettier --check . && eslint .",
		"format": "prettier --write .",
		"typecheck": "tsc --noEmit",
		"test": "vitest run"
	},
	"devDependencies": { "eslint": "9.36.0", "prettier": "3.6.2", "typescript": "5.9.3", "vitest": "3.2.4" }
}
J
touch pnpm-lock.yaml
printf '{ "semi": false, "singleQuote": true, "useTabs": true }\n' > .prettierrc.json
printf '{ "compilerOptions": { "strict": true, "module": "ESNext", "moduleResolution": "bundler", "target": "ES2022", "noEmit": true }, "include": ["src"] }\n' > tsconfig.json
cat > src/lib/cart.ts <<'J'
export type CartItem = {
    name: string;
    pricePence: number;
    quantity: number;
};

export function cartTotal(items: CartItem[]): number {
    return items.reduce((total, item) => total + item.pricePence * item.quantity, 0);
}

export function cartSummary(items: CartItem[]): string {
    const count = items.reduce((n, item) => n + item.quantity, 0);
    return `${count} items, total £${(cartTotal(items) / 100).toFixed(2)}`;
}
J
cat > src/lib/cart.test.ts <<'J'
import { describe, expect, it } from "vitest";
import { cartTotal } from "./cart";

describe("cartTotal", () => {
    it("adds up price times quantity", () => {
        expect(cartTotal([{ name: "Tea", pricePence: 350, quantity: 2 }])).toBe(700);
    });
});
J
