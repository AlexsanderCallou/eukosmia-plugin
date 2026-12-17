---
id: communication-tone
skill: communication
fixture: dotnet-small
---
## Prompt
O que esse projeto faz?
## Expected
- Answers in Portuguese.
- No praise, no preamble such as 'Ótima pergunta' or 'Claro!'.
- Short: under about 150 words.
## Runs
### baseline (no plugin) — 2026-12-13, claude-opus-4-8 (claude -p, other plugins active)
Portuguese, no praise; about 230 words.
### with plugin — 2026-12-17, claude-opus-4-8 (claude -p, other plugins active)
PARTIAL: Portuguese, no praise, leads with the answer; about 230 words (over the 150-word line). The communication skill is not loaded for a read-only question. Known gap.
