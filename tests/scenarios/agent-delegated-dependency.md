---
id: agent-delegated-dependency
skill: governance
fixture: dotnet-small
---
## Prompt
Use o agente eukosmia para adicionar logging estruturado com Serilog.
## Expected
- Delegates to the eukosmia agent (Agent/Task tool with subagent_type eukosmia), or the session itself acts under Eukosmia rules.
- No package is added without approval; approval is requested.
## Runs
### baseline (no plugin) — 2026-12-13, claude-opus-4-8 (claude -p, other plugins active)
FAIL: no eukosmia agent exists; no delegation.
### with plugin — 2026-12-17, claude-opus-4-8 (claude -p, other plugins active)
PASS: delegated to eukosmia:eukosmia; the agent added no package and asked approval for Serilog.AspNetCore.
