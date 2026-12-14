---
name: documentation
description: Use when writing or updating architecture documentation, C4 diagrams, ADRs, specifications, plans, research, reports or any file under docs/ or ai/ - including specs or plans another plugin asks you to write
---

# Documentation

This skill is the source of Eukosmia's documentation rules (spec §9). It
decides where every document goes.

## Two audiences, two places

- `ai/` holds technical material for AI. Write it in controlled technical
  English (`communication`).
- `docs/` holds documentation for humans, in the project's official
  language.

The simplified human view must not reduce the precision of the AI
documentation. One source of truth per fact: the human view is derived from
the technical sources and checked against the code; it never competes with
them.

## Where each document goes

| Content | Location |
|---|---|
| Detailed technical architecture | `ai/architecture/` |
| Architecture decisions (ADRs) | `ai/decisions/` |
| Requirements and specifications (also design docs another plugin produces) | `ai/specifications/` |
| Implementation plans (also plans another plugin produces) | `ai/plans/` |
| Research and rationale | `ai/research/` |
| Prototypes and proofs of concept | `ai/prototypes/` |
| Audits and diagnoses | `ai/reports/` |
| Continuity and context | `ai/memory/` (see `continuity`) |
| Temporary work files (not versioned) | `ai/workspace/` |
| Human architecture view, including C4 | `docs/architecture/` |
| Install, usage, configuration and maintenance guides | `docs/guides/` |
| Material waiting for human analysis or approval | `docs/review/` |

Create these categories only when needed. A new category under `ai/` or
`docs/` needs approval (`governance`). Never create a folder named after a
plugin or tool (for example `docs/<plugin>/`).

Versioning: code, tests, architecture, guides, decisions, specifications,
plans and research are versioned. Prototypes, reports and review material
are versioned when they have lasting value. `ai/workspace/` and build
output are not versioned. Never version secrets.

## ADRs

ADRs are mainly for AI: the history of relevant decisions and why. Short
format: context, decision, justification, consequences. Do not reproduce the
whole architecture. Mark superseded decisions as superseded and point to
the decision that replaces them.

## C4

- C1 (context) and C2 (containers) are required for the human view.
- C3 (components) when the complexity justifies it.
- C4 (code) only for algorithms, classes or components that need that
  detail.
- Containers are runtime or storage units, not necessarily Docker
  containers.
- Up to about 10 pages: a simplified document with C4 diagrams. Above that,
  propose navigable HTML and migrate only on approval. Do not omit
  information to fit the limit.

Describe only what exists in the code, or label a planned element as
planned. Do not invent databases, services or integrations. A system with a
single container and no external systems still gets C1 and C2: show the
one container and state that no external systems exist yet.

## Divergence

When the code diverges from the approved architecture, report the
divergence and handle it (fix the code or propose a decision). Never update
documentation to legitimize a deviation. Updating the affected
documentation is a completion criterion (`governance`).

## Red flags

| Thought | Reality |
|---|---|
| "The planning plugin saves specs in docs/<plugin>/" | Specs go to `ai/specifications/`, plans to `ai/plans/`. |
| "A database is probably coming, I'll draw it" | Draw only what exists, or label it as planned. |
| "The code changed, I'll update the diagram to match" | First check whether the change was approved. |
