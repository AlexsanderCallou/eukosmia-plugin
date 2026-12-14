---
name: dotnet
description: Use when the project's configured technology is dotnet, or when creating, placing or referencing .NET backend projects, folders, files or test projects
---

# .NET backend

The rules are in `standards/dotnet.yaml` (contract 0.7.1). This skill says
how to apply them. It does not copy the catalogs; read the standard for the
exact category lists. Scope: backend .NET (HTTP APIs, modular monoliths,
microservices, background workers). UI-native, desktop and mobile layouts
are not covered.

## How to read the standard

| Section | Use it to decide |
|---|---|
| `solution_root` | Required root folders and the root file catalog (solution, build props, SDK pin, editor and Git files). |
| `stages` | Which production projects exist and which project may reference which. |
| `rules` | Cross-cutting placement rules: one owner per business rule, no catch-all categories. |
| `projects.<Project>.directories` | The folder categories inside each project, their purpose and expansion mode. |
| `test_projects` | The closed catalog of test project types, allowed references and internal layout. |
| `expansion_modes` | What "closed", "hybrid", "contextual", "framework_controlled" allow. |

## Project layout and references

- **Initial stage:** `Api`, `Domain`, `Infrastructure`. Application is a
  logical layer inside `Api` (`Api/Application`).
  - `Api` → `Domain`, `Infrastructure`; `Infrastructure` → `Domain`;
    `Domain` → nothing.
  - `Api` → `Infrastructure` is for composition only (dependency
    injection wiring). Controllers, endpoints and business code must not
    use Infrastructure types directly.
- **Expanded stage:** extract `Application` into its own project when
  needed, without renaming the others. `Shared` and `Workers` are optional.
  Extracting a project is an architectural change (`governance`).
- Reference graphs are acyclic. A transitive reference never grants
  permission to bypass a layer.

## Placement

- Persistence (DbContext, repositories, migrations) belongs in
  `Infrastructure`. An endpoint never talks to the database directly, even
  when the user asks for a shortcut. Explain the rule and propose the
  compliant path.
- Domain invariants belong in entities or value objects when natural. One
  owner per rule: do not spread the same rule across Rules, Policies,
  Specifications and Validators.
- The standard lists catch-all names that are not pre-authorized in .NET
  projects (`Utils`, `Helpers`, `Common`, `Managers`, `Misc`, `General`,
  `Others`, `BusinessLogic`). The rule for them is in the `structure`
  skill.
- Technology folders (GraphQL, gRPC, CQRS, outbox, provider adapters) exist
  only for a real need and an approved technology.
- Prefer the standard library and existing approved packages. A new
  package needs approval (`governance`). Do not add packages to fill a
  category.
- No empty folders except the required root categories at initialization.

## Tests

- Test projects live in `tests/` and are named `<ProjectName>.<Type>`.
- The catalog is closed: UnitTests, IntegrationTests, FunctionalTests,
  ContractTests, EndToEndTests, ArchitectureTests, PerformanceTests,
  TestSupport. Create a project only when a real verification needs it.
- Follow `test_projects.production_references` for which production
  projects each test type may reference. Production never references test
  projects.
- The testing method is in the `testing` skill.

## Enforcement today

No automated checker exists. Check placement and references by reading the
standard and the `.csproj` files. Report "read against the standard", not
"verified".
