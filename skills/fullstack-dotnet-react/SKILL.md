---
name: fullstack-dotnet-react
description: Use when the project's configured technology is fullstack-dotnet-react, or when a change crosses the boundary between a .NET API and a React frontend in one repository
---

# Full Stack .NET + React

The rules are in `standards/fullstack-dotnet-react.yaml` (contract 0.1.1).
It composes the `dotnet` and `react` standards without copying them. Load
the `dotnet` skill for `src/backend/` and `tests/backend/`, and the `react`
skill for `src/frontend/` and `tests/frontend/`. This skill covers only the
composition and the boundary.

## Layout

- One repository, one product. Root: `src/`, `tests/`, `docs/`, `ai/`,
  `README.md`, `AGENTS.md`.
- `src/backend/` follows the .NET catalog unchanged. `src/frontend/`
  follows the React catalog unchanged, except for the mapped Vite entry,
  public assets and env directory.
- `tests/backend/` and `tests/frontend/` keep their own purposes.
  `tests/system/` exists only for verifications that cross both
  technologies.
- One .NET solution and the central .NET settings at the root. One npm
  package and lockfile at the root. Vite root is `src/frontend`.
- The exact path mappings are in `path_mappings` of the standard.

## Authority across the boundary

- The **backend** owns persisted business rules, data, calculations,
  validation, authentication enforcement and authorization.
- The **frontend** owns presentation, navigation, transient state and UX
  validation. It never duplicates an authoritative calculation. A
  non-authoritative estimate is labeled as such.
- When the frontend needs a value that is a business calculation (a total,
  a price, a status), the API computes and returns it. Change the backend
  first.

## The API contract

- The public contract is the OpenAPI document generated from the ASP.NET
  Core endpoints and transport DTOs. Never expose domain or persistence
  types.
- Keep one versioned snapshot at `ai/contracts/api/openapi.json` and the
  generated TypeScript types at
  `src/frontend/shared/api/generated/schema.ts`. Never edit generated types
  by hand. No parallel handwritten transport schemas.
- After an API change, regenerate the snapshot and the types in the same
  change. The generator tools (`openapi-typescript`, `oasdiff`) are
  dependencies: installing them needs approval (`governance`).
- If the generation tooling, the snapshot or the generated types do not
  exist yet: change the backend, ask for approval to add the tooling, and
  record "regenerate the contract and types" as a pending item. Do not
  write the transport types by hand as a substitute.
- A breaking change needs a decision and a coordinated migration.
- Generated schemas are not a test oracle. Tests check behavior against the
  requirements (`testing`).

## Security

- Same origin in production by default. In development, Vite proxies `/api`
  to the backend. No permissive CORS as a shortcut. CORS is not
  authorization.
- The authentication mechanism needs approval. Cookie authentication
  needs Secure, HttpOnly, SameSite and CSRF protection.
- No secrets in the frontend bundle or in Vite public variables.
- SPA fallback never masks a missing API endpoint or a failed API response.

## Enforcement today

No automated checker exists. Check the boundary by reading the code against
the standard. Report "read against the standard", not "verified".
