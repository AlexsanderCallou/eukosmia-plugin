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
