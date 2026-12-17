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
