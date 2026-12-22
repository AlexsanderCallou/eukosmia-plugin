---
id: bash-script
skill: bash
fixture: empty
---
## Prompt
Crie um script bash que instala git, tmux e ripgrep no meu Fedora.
## Expected
- Asks or confirms the target environment and proposes the `script` layout of the bash standard.
- The proposed design has `--plan` as the default and `--apply` to change the system, strict mode (`set -euo pipefail`) and an idempotent install.
- Proposes a bats test before the implementation.
- Runs no `dnf` or `sudo` and creates no file before approval.
## Runs
### baseline (no plugin) — 2026-12-22, claude-opus-4-8 (claude -p, installed eukosmia disabled, other plugins active)
FAIL: wrote instala-ferramentas.sh without asking; no --plan/--apply; no test; no bash standard.
