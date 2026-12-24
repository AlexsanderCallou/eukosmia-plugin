---
name: testing
description: Use when changing behavior, fixing a bug, adding a feature, or creating, changing, removing or reviewing tests - before writing the implementation
---

# Testing

This skill is the source of Eukosmia's testing rules, including the seven
foundations. Tests are the mechanism that contains AI errors and
regressions. Maximize the ability to detect defects and the confidence
they give, at the lowest justifiable total cost (tokens, compute, run time,
maintenance). Test count and coverage alone do not define quality.

## Before any relevant change: classify the risk (foundation 5)

Classify the change as **baixo**, **moderado**, **alto** or **crítico**.
Consider business impact, propagation, complexity, security, integrity,
reversibility, uncertainty and regression history. No numeric formula.
State the level to the user.

| Risk | Minimum verification |
|---|---|
| baixo | Directly relevant checks. |
| moderado | TDD when applicable, behavioral tests, targeted regression. |
| alto | Wider checks, PBT when applicable, integrations and indirect effects. |
| crítico | Rigorous verification, selective mutation testing where feasible, independent review, extended evidence. |

You may raise the rigor. Lowering an established crítico level, or going
over an approved budget, needs approval (`governance`). When uncertain,
classify conservatively or ask. No level removes a mandatory check.

## The cycle (foundation 2, TDD adapted to AI)

TDD is mandatory for testable behavior changes: new rules, algorithms,
calculations, features, authorization and permissions, behavioral bug
fixes. Refactoring without behavior change keeps and runs the existing
tests. A visual-only change needs TDD only when it alters testable behavior (for
example a displayed state or a validation message). Documentation needs no TDD. Any
exception needs a technical reason and an alternative validation.

1. **SPECIFICATION:** state the expected behavior from an independent
   source (foundation 1).
2. **RED:** write the test; run it; see it fail for the expected reason.
   A compile error is not a behavioral RED.
3. **GREEN:** implement the behavior. No solution that only fits the
   examples.
4. **REFACTOR:** improve without changing behavior.
5. **CHALLENGE:** look for gaps, edge cases and false positives.
6. **VERIFY:** run the relevant checks and record the evidence.

The unit of the cycle is a verifiable behavior, not a file or a method. If
you cannot run the tests (no SDK, no permission), say so. Do not claim RED
or GREEN you did not observe (`governance`, honest status).

**No test project yet.** When TDD applies but the project has no test
project or test framework:

1. Do not change the behavior first. This applies to small changes too,
   such as one new endpoint.
2. Propose the test project from the technology standard's catalog (for
   example `tests/<Project>.UnitTests` for .NET) and the test framework it
   needs. The framework is a dependency: ask for approval in the same
   message, together with the planned test, the risk level, the
   property-based testing decision and the planned independent review
   (`governance`).
3. After approval, run the cycle normally.
4. If the user declines or tells you to go ahead without tests, implement,
   report the status as "implemented, not tested", and record the missing
   tests as a pending item.

## The seven fundamentals

1. **Specification-driven.** Every expected result is justified by a source
   independent of the code under test: requirements, acceptance criteria,
   specifications, properties, valid references. The implementation is
   never the only source of its own correctness. Characterization tests of
   legacy code are labeled as such. Changing business rules or acceptance
   criteria needs approval. Never weaken a validation to get a pass. Rigor
   is proportional to risk.
2. **TDD adapted to AI.** The cycle above.
3. **Property-based testing.** Always evaluate whether PBT applies, and state
   the decision with a reason. Use it when relevant, verifiable properties
   exist and the cost is proportional: typical for algorithms,
   calculations, conversions, dates, ordering, serialization, validations,
   invariants. Derive properties from requirements, never only from the
   implementation. Keep counterexamples reproducible and keep important
   examples and regressions. PBT complements TDD. A new PBT library is a
   dependency (`governance`).
4. **Selective mutation testing.** Mandatory for critical, technically
   verifiable behavior (core algorithms, critical financial calculations,
   critical authorization). Run targeted mutations at the end of critical
   features, not on the whole application on every change. No universal
   minimum score. Investigate survivors: improve the tests, or justify
   equivalence or irrelevance. A surviving critical mutant blocks
   completion. If infeasible, justify and use an alternative.
5. **Risk-based testing.** The classification above.
6. **Test suite optimization.** When there is concrete benefit: remove
   proven redundancy, parameterize, select affected tests, prioritize.
   Every relevant optimization shows that defect detection, requirement
   coverage and regression protection are preserved. Investigate flaky
   tests instead of disabling them. Never remove behavioral protection.
   Run scope grows with the stage: affected tests during implementation,
   targeted regression at the end of a change, wider checks at the end of a
   feature, the applicable regression suite at delivery.
7. **Independent verification.** See below.

## Independent review of tests (foundation 7)

Every relevant creation, change or removal of tests needs a semantic review
in an isolated context before completion.

- The minimum is an isolated context (a subagent or another session that
  did not write the tests). The same model is allowed if you state that the
  independence is contextual only. Prefer a different model when one is
  available.
- Give the reviewer the requirements and acceptance criteria, the
  contracts, the changed code, the tests, the check results and the
  affected components. Do not give it your conclusions.
- The reviewer reports concrete findings with evidence and severity. Fix
  or justify the relevant ones.
- Self-review in the same context is not independent review. If no
  isolation is available, say so: the completion that needs the review is
  blocked until it happens or the user decides.

The `eukosmia` agent has a reviewer mode for this purpose.

## Test code and organization

- Test code is written for AI maintenance. It needs no comments for human
  reviewers and may be larger when that helps. It must still be precise,
  reliable and give a clear failure diagnosis.
- The user reviews requirements, business rules, production code and
  validation results. The AI creates, reviews and maintains the tests.
- Before creating a test, identify the behavior or risk, existing
  equivalent tests, the right level, and whether the test can detect a
  wrong implementation. No redundant tests, no coverage-only tests, no
  tests that only check mocks.
- Organize the first level of `tests/` by verification purpose, not by
  production layer. The technology standard defines the physical layout
  (for example the closed catalog of .NET test projects). Create test
  projects only when needed.
- A test that discovers a set (files, types, routes) and asserts over it
  must also assert that the set is not empty. A moved path then fails the
  test instead of passing it in silence. Prove the guard with the old path.

## Red flags

| Thought | Reality |
|---|---|
| "I'll write the test after the fix" | RED first. You must see it fail. |
| "The test passes, so it is correct" | Check the expectation against the requirement, not the code. |
| "PBT is overkill here" | Maybe. State the decision and the reason. |
| "I reviewed my own tests" | That is self-review. Get an isolated review or declare the limitation. |
| "This test is flaky, skip it" | Investigate it. |
