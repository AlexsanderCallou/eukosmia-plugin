---
name: react
description: Use when the project's configured technology is react, or when creating, placing or importing React/TypeScript frontend modules, folders, files or tests
---

# React frontend

The rules are in `standards/react.yaml` (contract 0.1.1). This skill says how
to apply them. Read the standard for the exact catalogs. Scope: React browser
applications with TypeScript; the default profile is a SPA backed by a
separate API.

## Default profile

- TypeScript with strict type checking, Vite, npm, client-side rendering,
  React Router when there are several routes.
- SSR, SSG, RSC or SEO requirements justify a framework profile instead.
  That needs a separately approved overlay; do not force SPA paths into
  framework-owned paths.
- Pin the Node version at initialization. Creating the project, installing
  packages and choosing versions need approval (`governance`). Present the
  plan before you run `npm create` or `npm install`.

## How to read the standard

| Section | Use it to decide |
|---|---|
| `root` | Required and conditional root files (package.json, one lockfile, tsconfig, vite.config, index.html, eslint config, …). |
| `stages` | Which layers are required (`app`, `pages`, `shared`) and optional (`features`, `entities`, `widgets`). |
| `source.layer_imports` | Which layer may import which. |
| `source.layers` | Purpose, expansion mode and categories of each layer and its slices. |
| `tests` | The test purpose catalog and constraints. |

## Layers and imports

- Six layers, top to bottom: `app` → `pages` → `widgets` → `features` →
  `entities` → `shared`. A layer imports only from layers below it.
  `shared` imports from no layer.
- `app`: composition, lifecycle, routing, global setup. No business
  implementations.
- Keep page-specific logic in the owning page. Extract into `features` or
  `entities` only when an independent responsibility or real reuse
  appears. Add `widgets` only for reusable composite UI blocks.
- Slices use the segment catalog the standard defines. No junk-drawer
  folders.

## Authority and security

- The backend is the authority on persisted rules, data, calculations and
  authorization. The frontend is not an authorization boundary. Route
  guards are UX only.
- No secrets in the bundle or in public environment variables.
- Accessibility and observable behavior are part of the acceptance.

## Enforcement today

No automated checker exists. Check layers and imports by reading the code
against the standard. Report "read against the standard", not "verified".
The testing method is in the `testing` skill.
