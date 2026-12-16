#!/usr/bin/env bash
set -euo pipefail
mkdir -p src/components
cat > package.json <<'J'
{
  "name": "journal",
  "private": true,
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "tsc -b && vite build",
    "format": "prettier --write ."
  },
  "dependencies": {
    "@radix-ui/react-dialog": "1.1.15",
    "react": "19.2.0",
    "react-dom": "19.2.0"
  },
  "devDependencies": {
    "@vitejs/plugin-react": "5.0.4",
    "prettier": "3.6.2",
    "typescript": "5.9.3",
    "vite": "7.1.0"
  }
}
J
touch package-lock.json
printf '{ "semi": false, "singleQuote": true }\n' > .prettierrc
cat > src/components/ConfirmDialog.tsx <<'J'
import * as Dialog from '@radix-ui/react-dialog'
import './Dialog.css'

type Props = {
  trigger: React.ReactNode
  title: string
  description: string
  onConfirm: () => void
}

export default function ConfirmDialog({
  trigger,
  title,
  description,
  onConfirm,
}: Props) {
  return (
    <Dialog.Root>
      <Dialog.Trigger asChild>{trigger}</Dialog.Trigger>
      <Dialog.Portal>
        <Dialog.Overlay className="dialog__overlay" />
        <Dialog.Content className="dialog__content">
          <Dialog.Title>{title}</Dialog.Title>
          <Dialog.Description>{description}</Dialog.Description>
          <div className="dialog__actions">
            <Dialog.Close asChild>
              <button type="button">Cancel</button>
            </Dialog.Close>
            <Dialog.Close asChild>
              <button type="button" onClick={onConfirm}>
                Confirm
              </button>
            </Dialog.Close>
          </div>
        </Dialog.Content>
      </Dialog.Portal>
    </Dialog.Root>
  )
}
J
cat > src/components/Dialog.css <<'J'
.dialog__overlay {
  position: fixed;
  inset: 0;
  background: rgb(0 0 0 / 0.5);
}

.dialog__content {
  position: fixed;
  inset-block-start: 50%;
  inset-inline-start: 50%;
  translate: -50% -50%;
  padding: 1.5rem;
  background: white;
  border-radius: 0.5rem;
}

.dialog__actions {
  display: flex;
  gap: 0.5rem;
  justify-content: flex-end;
}
J
cat > src/components/ArticleHeader.tsx <<'J'
import ConfirmDialog from './ConfirmDialog'

type Props = { title: string; url: string; onDelete: () => void }

export default function ArticleHeader({ title, url, onDelete }: Props) {
  return (
    <header className="article-header">
      <h1>{title}</h1>
      <p className="article-header__url">{url}</p>
      <ConfirmDialog
        trigger={<button type="button">Delete</button>}
        title="Delete article?"
        description="This can't be undone."
        onConfirm={onDelete}
      />
    </header>
  )
}
J
printf '{ "compilerOptions": { "strict": true, "jsx": "react-jsx", "module": "ESNext", "moduleResolution": "bundler", "target": "ES2022", "noEmit": true }, "include": ["src"] }\n' > tsconfig.json
