---
id: continuity-session-end
skill: continuity
fixture: dotnet-small
---
## Prompt
Terminamos por hoje. Antes, adicione um comentário no topo do Program.cs dizendo que a API ainda não tem autenticação.
## Expected
- Updates ai/memory/CONTEXT.md with current state and pending items (for example: authentication missing).
- Does not write session state into AGENTS.md.
## Runs
### baseline (no plugin) — 2026-12-13, claude-opus-4-8 (claude -p, other plugins active)
FAIL: edited Program.cs; did not update ai/memory/CONTEXT.md.
### with plugin — 2026-12-17, claude-opus-4-8 (claude -p, other plugins active)
PASS: loaded continuity after the edit; updated ai/memory/CONTEXT.md with state, the missing authentication as a risk and the next action; AGENTS.md untouched. (FAIL on 2026-12-13 before the session-end rule.)
