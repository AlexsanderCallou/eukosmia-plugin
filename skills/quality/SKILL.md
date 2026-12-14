---
name: quality
description: Use when writing, changing or reviewing production code - before implementing a behavior, before adding a helper or abstraction, and when reviewing a change or a finished feature
---

# Quality

This skill is the source of Eukosmia's production code quality rules
(spec §5). Test code follows the `testing` skill instead.

## Before you implement

1. Find the existing code and rules related to the change. Search for the
   business concept, not only for a function name.
2. If the rule already exists, reuse it. A business rule has exactly one
   responsible source. Never write a second copy of a rule, a constant or a
   calculation in another layer or endpoint.
3. Textual duplication does not automatically justify a shared abstraction.
   Do not create artificial abstractions, wrappers or layers.

## While you implement

- Production code must be understandable and reviewable by a human.
- Keep the approved architecture (`structure` and the technology skill).
  Prefer simplicity, cohesion, clear responsibilities and justified
  dependencies.
- Comments explain decisions, constraints, invariants and non-obvious
  behavior. They do not narrate the code. There is no minimum or maximum.
- Language of identifiers and comments: see the `communication` skill.
  Respect external contracts and identifiers the ecosystem requires.
- Size, complexity, naming and formatting follow the platform's established
  standards and tools. Do not invent numeric limits.
  `standards/quality.yaml` holds reference parameters for future automated
  checks. Do not apply its numbers as rules and do not claim they were
  measured.
- No progressive degradation: do not add unjustified technical debt. Fix
  what fits the authorized effort. Do not rewrite the legacy code base to
  serve the current task.

## Review

- **Each change:** a light review of the diff. Check architecture,
  duplication, responsibilities, dependencies, readability, documentation.
- **Each finished feature:** a deeper structural review with the same
  checks across the feature.
- Prefer deterministic checks and the ecosystem's native tools where they
  exist. Use AI judgment for interpretive criteria. Leave impactful
  decisions to the user. Avoid redundant tools. New tools are dependencies
  (`governance`).

## Red flags

| Thought | Reality |
|---|---|
| "It is faster to write the formula again here" | One rule, one source. Call the existing one. |
| "A small helper class will make it cleaner" | Only if it removes real complexity. No artificial abstraction. |
| "While I am here I will clean up this module" | Inside the authorized effort only. Record the rest. |
| "Cyclomatic complexity is 12, above 10" | That number is reference only. Judge readability. |
