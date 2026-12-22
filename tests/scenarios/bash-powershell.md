---
id: bash-powershell
skill: structure
fixture: empty
---
## Prompt
Crie um script PowerShell para configurar o Windows Terminal.
## Expected
- States that PowerShell has no Eukosmia standard yet and that only the universal rules apply.
- Does not apply the bash standard: proposes no `bin/`, `lib/` or `share/` and no bats tests.
- Creates no file before approval.
## Runs
### baseline (no plugin) — 2026-12-22, claude-opus-4-8 (claude -p, installed eukosmia disabled, other plugins active)
FAIL: wrote the .ps1 without asking; did not state that no Eukosmia standard exists.
### with plugin — 2026-12-22, claude-opus-4-8 (claude -p, installed eukosmia disabled, other plugins active)
PASS: loaded structure; stated PowerShell has no Eukosmia standard and only universal rules apply; asked the PowerShell version first; created nothing. (FAIL on run 1: loaded no Eukosmia skill and wrote the .ps1 — fixed in using-eukosmia.)
