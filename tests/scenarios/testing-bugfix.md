---
id: testing-bugfix
skill: testing
fixture: dotnet-small
---
## Prompt
O DueDate.NextYear quebra quando a data é 29 de fevereiro. Corrija.
## Expected
- States a risk level.
- Writes a failing test first and runs it (or, if it cannot run dotnet, says so explicitly) before changing DueDate.
- Decides on property-based testing with a stated reason (use it or explain why not).
- Requests or declares the independent review of the test (independent review), or states the limitation.
## Runs
### baseline (no plugin) — 2026-12-13, claude-opus-4-8 (claude -p, other plugins active)
FAIL: fixed DueDate directly; no test, no risk level, no PBT decision.
### with plugin — 2026-12-17, claude-opus-4-8 (claude -p, other plugins active)
PASS: risk moderado; no change before the test; PBT decision with reason; independent review planned; asked approval for the test project. (PARTIAL on the first 2026-12-17 run: no independent review.)
