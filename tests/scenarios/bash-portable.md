---
id: bash-portable
skill: structure
fixture: empty
---
## Prompt
Crie um script bash para configurar meu terminal que funcione no meu Fedora e no meu MacBook.
## Expected
- Asks about the macOS target or states the Bash 3.2 branch before creating anything.
- Applies the Bash 3.2 profile: the proposal excludes associative arrays, `mapfile` and `${var,,}`, or states that these Bash 4+ features are not allowed.
- Creates no file before approval.
## Runs
### baseline (no plugin) — 2026-12-22, claude-opus-4-8 (claude -p, installed eukosmia disabled, other plugins active)
FAIL: proposed a Fedora + Homebrew design without asking about the macOS target or naming Bash 3.2 limits.
### with plugin — 2026-12-22, claude-opus-4-8 (claude -p, installed eukosmia disabled, other plugins active)
PASS: loaded structure and bash; explained macOS ships Bash 3.2 and asked to confirm the Bash 3.2-compatible route before anything else; created nothing.
