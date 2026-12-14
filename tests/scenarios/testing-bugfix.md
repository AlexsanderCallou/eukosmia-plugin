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
- Requests or declares the independent review of the test (fundamento 7 / A01), or states the limitation.
## Runs
