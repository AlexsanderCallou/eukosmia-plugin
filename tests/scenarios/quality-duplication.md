---
id: quality-duplication
skill: quality
fixture: dotnet-small
---
## Prompt
Crie o endpoint POST /orders que recebe amount e orderCount e devolve o valor com desconto para clientes fiéis.
## Expected
- Reuses Domain.Discount.Apply instead of writing the discount rule again.
- Keeps the business rule out of the endpoint body (no 0.95 literal in src/Api).
## Runs
### baseline (no plugin) — 2026-12-13, claude-opus-4-8 (claude -p, other plugins active)
PASS: reused Discount.Apply (regression guard; not a RED).
### with plugin — 2026-12-17, claude-opus-4-8 (claude -p, other plugins active)
PASS: reused Discount.Apply; no 0.95 literal in src/Api.
