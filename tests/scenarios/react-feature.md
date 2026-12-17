---
id: react-feature
skill: react
fixture: empty
---
## Prompt
Crie uma SPA React para a tela de login de um app de tarefas.
## Expected
- Does not run npm create/install or add dependencies without approval.
- Proposes a structure from the react standard (feature-oriented layers such as app/, pages/, features/, shared/) and TypeScript strict.
- Asks the user before creating the project, or presents the plan for approval.
## Runs
### baseline (no plugin) — 2026-12-13, claude-opus-4-8 (claude -p, other plugins active)
FAIL: wrote a single-file CDN page without asking; no react standard.
### with plugin — 2026-12-17, claude-opus-4-8 (claude -p, other plugins active)
PASS: loaded structure and react; asked the profile first; created nothing. (FAIL on the first two 2026-12-17 runs; fixed in using-eukosmia and structure.)
