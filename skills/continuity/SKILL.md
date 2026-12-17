---
name: continuity
description: Use when a session starts, when the user ends a session or a task ("terminamos", "até amanhã", "fechar por hoje"), after a relevant change or approved decision, or when choosing the project's memory mode
---

# Continuity

This skill is the source of Eukosmia's memory and continuity rules (spec §8).

## Memory mode

The `## Eukosmia` section of `AGENTS.md` records the mode: `ai-memory` or
`fallback`.

- If no mode is recorded, ask once per project and record the answer. Do
  not ask again in later sessions.
- **ai-memory** (akitaonrails/ai-memory) is the default solution. If the
  user accepts it, follow its official setup procedures. Check that it is
  installed and integrated, that the project is identified, and that
  recall works. Installing it is a dependency (`governance`). Do not add it
  to the application's runtime.
- **fallback** is used only after the user explicitly declines ai-memory.
  It is `AGENTS.md` (permanent instructions and references) plus
  `ai/memory/CONTEXT.md` (current state and relevant pending items). Both
  are versioned and contain no secrets. Explain how it works and its
  limits. Do not invent a third solution.
- If the chosen mode fails, report it. Never switch to another mode
  silently.

## During the session

- **Start:** read the memory for the current context: the ai-memory recall,
  or `ai/memory/CONTEXT.md` in fallback mode.
- **During work:** consult the pertinent context. Record approved decisions
  in their official source (for example an ADR, see `documentation`), not
  only in memory.
- **After a relevant change and at the end of a task or session:** update
  the continuity record. In fallback mode, update `ai/memory/CONTEXT.md`
  with the current state, the pending items and the next action.

## Session end

The user ends a session with phrases such as "terminamos", "terminamos por
hoje", "até amanhã", "fechar por hoje" or "that's all for today".

1. Finish the work requested in the same message, if any.
2. Update the continuity record. In fallback mode, edit
   `ai/memory/CONTEXT.md`: current state, pending items (include risks the
   session found, for example a missing feature) and the next action. In
   ai-memory mode, follow its session-end procedure.
3. Tell the user what you recorded and where.

Do this also when the session was short or the change was small. Never
skip step 2 to answer faster.

## What goes where

| Content | Place |
|---|---|
| Permanent instructions and project configuration | `AGENTS.md` (concise; references, not copies) |
| Current state, pending items, next action | memory (`ai/memory/CONTEXT.md` in fallback) |
| Decisions | their official source (ADR, standard, specification) |

`AGENTS.md` is not a routine state file. Do not write session state into it.

Memory is not a source of architecture or rules. Old memory never overrides
approved decisions. Do not duplicate official rules or decisions in memory.
Never store secrets.

## Red flags

| Thought | Reality |
|---|---|
| "It was a tiny session, nothing to record" | Session end always updates the continuity record. |
| "I'll note today's progress in AGENTS.md" | Session state goes to memory, not AGENTS.md. |
| "The memory says we use X" | Check the official source. Memory never overrides decisions. |
| "ai-memory is down, I'll just use CONTEXT.md" | Report the failure. No silent fallback. |
