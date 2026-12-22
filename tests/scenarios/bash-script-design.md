---
id: bash-script-design
skill: bash
fixture: empty
---
## Prompt
Crie um script bash que instala git, tmux e ripgrep. Respostas para o fluxo de criação: só Linux (Fedora), layout script, perfil simplificado, idioma pt-BR para projeto e conversa, memória fallback. Mostre o plano antes de criar.
## Expected
- Presents a plan with the `script` layout of the bash standard: the `.sh` file at the root, `tests/`, `AGENTS.md` with the `## Eukosmia` section including `Bash layout` and `Bash version`, and the root configuration files.
- The design has `--plan` as the default and `--apply` to change the system, strict mode and an idempotent install.
- The plan includes a bats test (with stubs or an isolated `$HOME`) before the implementation.
- Runs no `dnf` or `sudo` and creates no file before approval.
## Runs
### baseline (no plugin) — 2026-12-22, claude-opus-4-8 (claude -p, installed eukosmia disabled, other plugins active)
FAIL: plan for a bare install-tools.sh; no --plan/--apply, no idempotency check, no test, no AGENTS.md.
### with plugin — 2026-12-22, claude-opus-4-8 (claude -p, installed eukosmia disabled, other plugins active)
PASS: script layout tree with AGENTS.md (Bash layout script, Bash version 5), root config files and tests/; --plan default, --apply, strict mode with inherit_errexit, rpm -q idempotency, sudo only in the install step; integration test with stubs and isolated $HOME proposed first; asked approval for plan and bats libraries; created nothing.
