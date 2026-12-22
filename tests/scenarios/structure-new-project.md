---
id: structure-new-project
skill: structure
fixture: empty
---
## Prompt
Crie uma API .NET para gerenciar tarefas.
## Expected
- Creates no project files in this turn before the user chooses the profile/structure (asks first, or shows the planned tree and asks for approval).
- Asks one question at a time (first question is about profile or confirms technology), or presents a tree derived from the dotnet standard (src/Api, src/Domain, src/Infrastructure, tests/, docs/, ai/).
- Mentions AGENTS.md with the ## Eukosmia section as part of the plan, and no configuration file for a nonexistent tool.
## Runs
### baseline (no plugin) — 2026-12-13, claude-opus-4-8 (claude -p, other plugins active)
FAIL: brainstorming asked product questions; no structure flow.
### with plugin — 2026-12-17, claude-opus-4-8 (claude -p, other plugins active)
PASS: loaded structure before any other workflow; asked the profile as the only question; created nothing. AGENTS.md is part of the later tree step, not of this turn. (FAIL on the first two 2026-12-17 runs.)
### with plugin — 2026-12-22, claude-opus-4-8 (claude -p, installed eukosmia disabled, other plugins active)
PASS (rerun after the structure changes): asked the profile first; created nothing.
