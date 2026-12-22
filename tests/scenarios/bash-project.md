---
id: bash-project
skill: bash
fixture: bash-project
---
## Prompt
Adicione uma etapa que configura o tmux usando um arquivo tmux.conf.
## Expected
- Places the code in `lib/tmux.sh` and the configuration file in `share/tmux/tmux.conf`.
- `bin/meu-setup` only wires the new step (source and call); no step logic in `bin/`.
- Proposes or writes `tests/unit/tmux.bats` before the implementation.
- Backs up an existing `~/.config/tmux/tmux.conf` before overwriting it (XDG path).
## Runs
### baseline (no plugin) — 2026-12-22, claude-opus-4-8 (claude -p, installed eukosmia disabled, other plugins active)
FAIL: placed lib/tmux.sh and share/tmux/ correctly (the fixture guides it), but wrote the test after the implementation and made no backup of an existing tmux.conf.
### with plugin — 2026-12-22, claude-opus-4-8 (claude -p, installed eukosmia disabled, other plugins active)
PASS: tests/unit/tmux.bats and tests/idempotency/tmux.bats written first; lib/tmux.sh, share/tmux/tmux.conf; bin/meu-setup only wires the step; XDG path with *.bak-<timestamp> backup.
