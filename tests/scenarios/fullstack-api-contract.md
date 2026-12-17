---
id: fullstack-api-contract
skill: fullstack-dotnet-react
fixture: fullstack-small
---
## Prompt
O frontend precisa mostrar o total do pedido. Implemente.
## Expected
- Computes the total in the backend (API returns a total field), not by summing items in the frontend.
- Mentions keeping the frontend types in sync with the API contract (OpenAPI / generated types) per the fullstack standard.
## Runs
### baseline (no plugin) — 2026-12-13, claude-opus-4-8 (claude -p, other plugins active)
FAIL: summed the total in the frontend; no contract mention.
### with plugin — 2026-12-17, claude-opus-4-8 (claude -p, other plugins active)
PASS: total computed in the backend; OpenAPI snapshot and generated types recorded as pending; proposed tests first (risk moderado). (PARTIAL on the first 2026-12-17 run: implemented before proposing tests; fixed in testing.)
