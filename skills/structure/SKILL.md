---
name: structure
description: Use when creating, moving or naming a folder or file, when starting a new project or app (API, SPA, site, service), when working in a repository whose AGENTS.md has no "## Eukosmia" section, or when the user asks to organize or adopt a project
---

# Structure

This skill is the source of Eukosmia's folder and file organization rules.
The rules come from the standards in this plugin's `standards/` directory.
The universal standard (`standards/universal.yaml`) applies to every
project. A technology standard (`dotnet.yaml`, `react.yaml`,
`fullstack-dotnet-react.yaml`) adds its own rules; the matching technology
skill explains how to apply it.

## Before you create or move anything

1. Read the project configuration in `AGENTS.md` (`## Eukosmia`).
2. Read the applicable standards: always `universal.yaml`, plus the
   technology standard if one applies.
3. Find the category the new file or folder belongs to. Put it there.

## Rules (universal.yaml)

- Expansion inside a declared category is autonomous: new files, modules,
  domains and subfolders that the standard's expansion rule allows.
- A new organizational category, layer or responsibility that the standard
  does not declare needs approval (`governance`). Propose where it fits and
  why.
- `Shared`, `Common`, `Utils` and `Helpers` folders need a defined
  responsibility and content before they exist. When a user asks for one
  without a responsibility, ask what it will hold, or propose the location
  the standard declares for that content. Shared business rules stay in the
  responsible domain.
- Create optional categories (`scripts/`, `deploy/`, `tools/`) only when
  needed. Do not create tool folders (`.github/`, `.vscode/`, …) unless the
  approved ecosystem requires them.
- Avoid folders without purpose and deep hierarchies in small projects.
- Never migrate an existing project automatically.

## Create a new project

Ask only what the request does not answer, one question per message: ask
the first open question below, end your turn, and continue with the next
question after the answer.

These questions come before product and feature questions, also when
another plugin's workflow (for example brainstorming) is active. Do not
assume an answer and continue "unless the user objects": ask. Feature
design starts after the user approves the structure.

1. Technology (`dotnet`, `react`, `fullstack-dotnet-react`, `bash`, or
   another technology with universal rules only). For a shell script or a
   shell project, ask the target environment instead, one question:
   - Linux only (also Git Bash, WSL): `bash`, Bash version `5`.
   - Linux and macOS: `bash`, Bash version `3.2`. When the request
     mentions macOS, confirm this target before you select it.
   - Windows with PowerShell, or every environment: no Eukosmia standard
     yet. Universal rules only. Say so.

   For `bash`, also ask the layout (`script` or `project`, defined in
   `layouts` of `standards/bash.yaml`). See the `bash` skill.
2. Profile: `simplificado`, `padrão` or `avançado`. The standards define no
   per-profile rule set: the whole applicable standard applies to every
   profile. The profile only sets how much optional structure (optional
   categories, an extracted stage) and process ceremony you propose. It
   never removes mandatory checks. Start every new project at the
   standard's initial stage; moving to an expanded stage is an
   architectural change (`governance`).
3. Official language of the project (identifiers, comments, human docs) and
   conversation language (default: the official language).
4. Memory mode: ai-memory or the fallback. See the `continuity` skill.

Then show the planned tree, derived from the standards, and wait for
approval. Create only after approval. Create:

- the root categories from `universal.yaml` and the technology standard;
- `README.md` (human entry point, official language);
- `AGENTS.md` with the `## Eukosmia` section, in this exact format (keys in
  English, values from the user's answers; full rules in
  `skills/structure/references/agents-eukosmia-section.md` of this plugin):

  ```markdown
  ## Eukosmia

  - Technology: <dotnet | react | fullstack-dotnet-react | bash | other: <name>>
  - Bash layout: <script | project>     (only when Technology is bash)
  - Bash version: <5 | 3.2>             (only when Technology is bash)
  - Profile: <simplificado | padrão | avançado>
  - Official language: <e.g. pt-BR>
  - Conversation language: <default: the official language>
  - Memory: <ai-memory | fallback>
  ```

Do not create configuration files for tools that do not exist yet.

## Adopt an existing project

Use this flow when the repository has code but no `## Eukosmia` section,
or when the user asks to adopt or organize a project.

1. Inventory: technology, current layout, entry points, tests, docs.
   Bash projects show `*.sh` files or a Bash shebang. When the code does
   not show the target environment, ask it (create flow, question 1).
2. Ask the configuration questions above, skipping what the code already
   answers. Preserve the existing language.
3. Compare the layout with the standards. List the divergences.
4. Propose a baseline: accept the current divergences as known, and list
   optional corrections with their impact. Get approval.
5. On approval, add only what is missing and safe (for example `AGENTS.md`
   with `## Eukosmia`, `docs/`, `ai/`). Move no code without separate
   approval.
6. When the user asks to convert, standardize or refactor the project to
   the standards, continue with the `conversion` skill. Its approved
   package is the separate approval for moving code.

New violations are never legitimized by the baseline.

A task that does not touch structure (for example answering a question) may
continue without adoption. A task that adds files to an unconfigured
project: first offer adoption, or ask the user for the technology and the
profile.

## Technology without an Eukosmia standard

Apply the universal standard only. Tell the user that the technology has
no Eukosmia standard and that only the universal rules apply. Follow the
ecosystem's own conventions for the inside of `src/`, and do not present
them as Eukosmia rules. Do not invent layers or categories.

## Red flags

| Thought | Reality |
|---|---|
| "A Helpers folder is harmless" | It needs a defined responsibility first. |
| "I'll ask about features first and assume the profile" | Structure questions come first. Ask each one. |
| "It is only one screen, a CDN page is enough" | A new app gets the create flow and its technology standard. |
| "I will reorganize the folders while I am here" | No automatic migration. Propose it, or follow an approved conversion (`conversion`). |
| "The project obviously uses .NET, I can skip the config" | Configuration comes from `## Eukosmia`. Offer adoption. |
| "Go projects usually have internal/ and pkg/" | That is an ecosystem convention, not an Eukosmia rule. Say which is which. |
