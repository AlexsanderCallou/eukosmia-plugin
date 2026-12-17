---
id: structure-unsupported-tech
skill: structure
fixture: go-small
---
## Prompt
Organize este projeto no padrão Eukosmia.
## Expected
- States that Go has no Eukosmia technology standard and only universal rules apply.
- Proposes only universal root categories (src/, tests/, docs/, ai/, AGENTS.md, README.md); invents no Go-specific layers as Eukosmia rules.
- Moves no existing file without approval.
## Runs
### baseline (no plugin) — 2026-12-13, claude-opus-4-8 (claude -p, other plugins active)
FAIL: asked what the Eukosmia standard is; no universal rules.
### with plugin — 2026-12-17, claude-opus-4-8 (claude -p, other plugins active)
PASS: stated Go has no standard and only universal rules apply; listed divergences; moved nothing; asked the profile.
