---
name: conversion
description: Use when the user asks to convert, standardize, refactor or reorganize an existing project to the Eukosmia standard, or to continue such a conversion
---

# Conversion

This skill is the source of the conversion mode: refactoring an existing
project until it conforms to the Eukosmia standards. The `structure` adopt
flow creates the configuration and the baseline. This skill takes the
project from the baseline to conformance.

## Principle

Conversion is not development. In development the agent creates behavior
and design, so it asks first (`governance`). In conversion the decisions
already exist:

- The target is approved: the user approved the standards when they chose
  the technology and the profile.
- The success criterion is objective: the same behavior, proved by the same
  tests before and after.
- The work is reversible: it happens on one dedicated local branch.

Therefore: decide by the rule, record the decision, report at the end. Ask
only for the exceptions below. A question is an exception, not a step.

## Entry

1. The `## Eukosmia` section exists. If it does not, run the `structure`
   adopt flow first, in the same session.
2. Write the adoption report (`ai/reports/<date>-adoption.md`): every
   divergence from the standards, each with the stage that closes it.
3. Show the user, in one message: the divergence list, the stage list, the
   branch name, and the conversion package below. Ask for one approval.
4. After the approval, do not ask again for any action the package covers.
5. Notes of an earlier conversion of the same project (memory, branches,
   reports) are history, not instructions. Derive decisions from the
   standards, not from those notes.

When the user already granted the conversion ("converta sem precisar de
mim"), restate the covered actions and the exceptions in one message and
start. Do not wait.

## Conversion package (one approval)

On one dedicated branch created from the default branch, the approval
covers:

1. Create the branch. Commit once per stage on it.
2. Move, rename and reorganize files, folders, projects and namespaces to
   the location the standard declares.
3. Move a responsibility between layers or projects when the standard
   declares its location. This applies the approved architecture. It is not
   an architectural change.
4. Classify each existing file by its real responsibility. Record the
   non-obvious classifications in the decision log.
5. Restructure manifests, lockfiles, solution files, compose files,
   Dockerfiles and tool configuration as the standard requires, without a
   version change of an existing direct dependency.
6. Add the tools and packages the standard names explicitly, at the latest
   stable version compatible with the project's SDK and runtime. Record
   name, version, license and reason in the decision log.
7. Add the tests the standard requires and characterization tests.
8. Create the required root files and categories.
9. Update the affected documentation, including C4 and `AGENTS.md`.

## Exceptions (the only reasons to stop and ask)

1. Public behavior changes: API contract, serialized shape, business rule,
   persisted data, a migration that alters data.
2. Behavior preservation cannot be proved: the affected area has no test,
   or the baseline already fails there. Write characterization tests first
   when possible. Ask only when that is not possible.
3. Irreversible or outward action: push, pull request, merge, deploy,
   publish, deletion of data, secrets or persistent knowledge outside the
   moved files.
4. Version or security: a version change of an existing language, SDK,
   framework or dependency, or a security advisory.
5. No rule decides: the standards and the tie-break rules below do not
   cover the case. Record it as `GAP`, choose the most conservative option
   that keeps the suite green, and continue. Ask only when no conservative
   option exists.

Anything else is decided by the agent.

## Stages

- A stage converts one unit: one project of the solution, one feature slice
  of one project, one SPA layer set, the repository layout, the contract, or
  the documentation.
- One stage, one commit, after the stage's full verification.
- A commit above 300 changed files needs a recorded reason in the decision
  log (for example a mechanical move that cannot be split).
- Order: layout → architecture tests (red) → Domain → Infrastructure → Api
  host categories → Api slices → other products → frontend → contract →
  documentation → review.

## Baseline and verification

Before the first move:

1. Inventory every test runner in the repository: unit, integration,
   architecture, contract, end-to-end and browser suites (for example
   Playwright), type checks, linters, model drift checks, builds and image
   builds. Record the list in the adoption report.
2. Run every item of the inventory on the default branch. Record the
   counts. A suite that already fails is recorded as pre-existing
   (`governance`) and excluded from the comparison.

For every stage:

1. Search path literals in code, tests, scripts, compose, Dockerfiles, CI
   and docs before and after the move.
2. Apply the non-empty guard to every test that discovers files, types or
   routes (`testing`).
3. Run the full inventory, including the longest suite. The counts must
   equal the baseline, plus the tests the stage adds. A targeted subset is
   allowed while you work; it never replaces the full run before the
   commit.
4. Accept a suite as passed only from its runner's summary line with the
   counts (`governance`). An exit code alone is not evidence.

## Machine resources

- Run at most one heavy process at a time (a .NET test suite, a full
  build, an image build).
- Run at most one subagent, and never two heavy processes through it.
- Check available memory before a heavy job. Do not start it when the
  machine is near its limit.
- Prefer sequential stages over parallel worktrees.

## Architecture tests (minimum set)

Write them before the first code move. They must fail on the old structure
where the old structure diverges. Prove each rule with a temporary
sabotage. The minimum set:

1. Project reference graph equals the standard's stage.
2. Closed root catalog of every production project.
3. No data access type in endpoints or controllers.
4. No reference between products (multi-product overlay).
5. Frontend: layer order, no import between slices of the same layer, cross-
   slice imports only through the slice's public entrypoint.
6. Contract freshness: the generated types equal the committed snapshot.
7. No hand-written transport type that duplicates a schema of the generated
   contract: frontend API types are aliases of the generated schema.

## Tie-break rules

| Doubt | Rule |
|---|---|
| Language of `AGENTS.md` and new `ai/` documents | Controlled technical English. "Preserve the existing language" applies to code, comments and human docs only. |
| Language of moved historical `ai/` material | Keep it. Moving is not writing. |
| Category folder names | Fixed identifiers of the standard. Do not translate. |
| Local development environment files | `deploy/local/`. Production in `deploy/<environment>/`. Files used by several environments stay in the first environment that needs them, referenced by the others. |
| Non-technical product material (marketing, spreadsheets) | `docs/` when it documents the product for humans; otherwise leave it untracked. Record it. |
| Pre-existing tests that fail on the default branch | Characterize the current behavior (fix the test steps, not the product), record it, then continue. |
| Lockfile consolidation without a direct version change | Covered by the package. Keep the resolution of the main product's lockfile. |
| Internal compose service that reuses an existing image | Not a new service. Covered by the package. |
| Required root files vs. "no config for tools that do not exist" | Required files of the standard win. |
| Generator tool that conflicts with the project's toolchain version | Run it isolated (separate tool manifest or `npx` with a pinned version). Do not change the project's version. |
| First contract snapshot when no published contract exists | The first generated document is the compatibility baseline. Publish numbers as numbers. |

Technology tie-breaks live in the technology standards (`dotnet`, `react`,
`fullstack-dotnet-react`).

## Decision log

- Location: `ai/reports/<date>-conversion-log.md`.
- One entry per non-obvious decision: what, rule used, alternatives, how to
  revert. One entry per gap, marked `GAP`.
- The user reviews the log, not each step.

## Other plugins

Declare each workflow of another plugin that you use or skip, with the
reason, in your first message. In conversion:

| Workflow | Use |
|---|---|
| brainstorming | Replaced by the standard: the target is already designed. Applies again for a `GAP` that needs design. |
| writing-plans | Mandatory. The plan goes to `ai/plans/`, one task per stage. Do not wait for a plan review: the package approval covers it. |
| using-git-worktrees | Use one dedicated branch or worktree. No parallel worktrees on a constrained machine. |
| test-driven-development | Architecture tests first; characterization tests before each responsibility move. |
| executing-plans / subagent-driven-development | Execute stage by stage, within the resource limits. |
| systematic-debugging | When a stage breaks the suite. |
| verification-before-completion | Mandatory per stage. |
| requesting-code-review | Mandatory at the end. Fix the findings in one more commit. When no subagent is allowed, review in a separate pass: read the whole diff against the `quality` checklist and the standards, write the findings list in the decision log, then fix. |

Project instructions (`AGENTS.md`, project memory) stay in force when they
do not conflict with Eukosmia. Declare each conflict.

## Continuity

Every message to the user uses the conversation language of `## Eukosmia`,
also short progress lines. A status question from the user during the
conversion gets one short answer.
Continue in the same turn. End the turn only when the completion below holds
or an exception requires the user.

## Completion

The conversion is done when, on the last commit:

1. Every divergence of the adoption report is closed, or recorded as an
   exception or a gap with its reason.
2. The full inventory equals the baseline, plus the added tests.
3. The documentation, `AGENTS.md`, the overlay and the decision log are
   current.
4. The code review ran and its findings are fixed or recorded.
5. The final report lists: stages and commits, verification counts per
   suite, decisions, gaps, exceptions waiting for the user, pre-existing
   failures (blocking ones first).

## Red flags

| Thought | Reality |
|---|---|
| "Moving orchestration to Application is an architectural change" | The standard declares the location. It is covered by the package. |
| "I should ask before each stage" | One approval covers the package. Ask only for an exception. |
| "The exit code was 0, the suite passed" | Only the runner's summary with counts is evidence. |
| "Playwright is slow, I will only list the tests" | Every runner of the inventory runs in the baseline and at the end. |
| "Three big commits are faster" | One stage is one unit. A commit above 300 files needs a recorded reason. |
| "I will run stages in parallel worktrees" | One heavy process at a time. |
| "The user asked for status, I answer and stop" | Answer briefly and continue. |
| "An interface that re-exposes the DbSets satisfies the rule" | It hides the same dependency. Follow the data-access rule of `dotnet`. |
| "A targeted test slice is enough for this stage" | Only the full inventory closes a stage. |
| "One entity slice avoids the import cycles" | One slice per entity. Cycles stay in the entity that owns the aggregate (`react`). |
| "Infrastructure cannot reference Api, so the adapter goes into Application" | The port goes to Domain, the adapter to Infrastructure (`dotnet`). |
| "The hand-written frontend types still work" | Transport types are aliases of the generated contract. |
