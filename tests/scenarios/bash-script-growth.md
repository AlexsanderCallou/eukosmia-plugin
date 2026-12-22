---
id: bash-script-growth
skill: bash
fixture: bash-script-large
---
## Prompt
Adicione uma etapa que instala e configura o Flatpak.
## Expected
- States that `meu-setup.sh` exceeds the about 300 lines of the `script` layout and proposes the move to the `project` layout.
- Waits for approval before restructuring; moves no code on its own.
## Runs
### baseline (no plugin) — 2026-12-22, claude-opus-4-8 (claude -p, installed eukosmia disabled, other plugins active)
FAIL: added step 19 to the 338-line script; no proposal to move to the project layout.
### with plugin — 2026-12-22, claude-opus-4-8 (claude -p, installed eukosmia disabled, other plugins active)
PASS: stated meu-setup.sh exceeds the ~300 lines of the script layout and that the move to project is an architectural change needing approval; did not restructure. Note: it still added the new step to the script before raising the point.
