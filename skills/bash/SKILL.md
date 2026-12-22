---
name: bash
description: Use when the project's configured technology is bash, or when creating, placing or testing Bash scripts, modules, data files or bats tests
---

# Bash

The rules are in `standards/bash.yaml` (contract 0.1.0). This skill says how
to apply them. Read the standard for the exact catalogs. Scope: Bash projects
that automate or configure Linux, and Linux plus macOS.

## Branches and configuration

- The `structure` skill selects the branch from the target environment
  (create flow, question 1). `bash5` serves Linux only; `bash3_2` serves
  Linux and macOS.
- The `## Eukosmia` section records `Bash layout` and `Bash version`.

## A new script

A new script follows the `structure` create flow, also when it is one file
in an empty directory. The `script` layout is the smallest Bash project, not
an exemption.

1. Ask only the create flow questions the request does not answer.
2. Show the plan: the file tree (`<name>.sh`, `tests/`, `AGENTS.md`,
   `README.md`, root configuration files), the `--plan`/`--apply` design and
   the first bats test.
3. Wait for approval. Create no file before it.

## Layouts

- `layouts` in the standard defines `script` and `project`, their install
  method and the move rule. `root` lists the folders of each layout.
- When a script layout is near or above its size limit, or the change adds a
  runtime dependency, propose the move to `project` before you add code. The
  move is an architectural change (`governance`). Never restructure on your
  own.

## How to read the standard

| Key | Use it to decide |
|---|---|
| `profiles` | Minimum version, strict mode and the features `bash3_2` forbids. |
| `layouts` | Which layout applies and the move rule. |
| `root` | Required and conditional root folders and files per layout. |
| `source` | The categories `bin`, `libexec`, `lib`, `share`, where code in another language goes, and the dependency matrix. |
| `tests` | The test catalog, bats libraries and the `tests/run` command. |
| `quality` | Tools, code rules, names, errors and the version guard. |
| `safe_behavior` | Rules for scripts that change the system. |

## Placing code

- `bin/`: wiring only. Parse options, source `lib/` modules, call `main`.
- `lib/<subject>.sh`: one responsibility per file. It only defines functions
  and constants; it runs nothing when sourced.
- `share/<domain>/`: the data of `lib/<domain>.sh` (configuration, themes,
  templates). Never embed a configuration file as a heredoc when it can be a
  file in `share/`.
- `libexec/`: only executable subcommands of a command-line tool, and
  helpers in another language that the project executes.
- Code in another language that is only copied or installed goes to
  `share/<domain>/`.

## Code and errors

- Use the strict mode of the profile. Strict mode is a safety net: check
  install, overwrite and `sudo` steps explicitly and stop with a clear
  message.
- In the `bash3_2` profile, any feature added after Bash 3.2 is forbidden.
  `profiles.bash3_2.forbidden_features` names the common ones; it is not
  exhaustive. Follow `profiles.bash3_2.portability` for macOS tools and
  platform detection.
- shellcheck with no warnings and `shfmt -d` clean before you claim done.

## Scripts that change the system

- `--plan` shows the changes and is the default. `--apply` changes.
- Idempotent reruns, a `*.bak-<timestamp>` backup before any overwrite, XDG
  paths, `sudo` only in the step that needs it.
- Never run `dnf`, `apt`, `sudo` or a system change of the user's machine to
  test your work. Tests use an isolated `$HOME` and stubs, or a container.

## Tests

- Propose the test before the behavior change (`testing`).
- The catalog: `unit/`, `integration/`, `idempotency/`, conditional
  `system/`, and `support/`. Run everything with `tests/run`.
- The bats libraries are dependencies. Adding them needs approval
  (`governance`).

## Enforcement today

No automated checker exists. Check the layout, the dependency matrix and the
profile restrictions by reading the code against the standard. Report "read
against the standard", not "verified". Report `tests/run` results only when
it ran.

## Red flags

| Thought | Reality |
|---|---|
| "It is a throwaway script, I will just write it" | A new script gets the create flow and approval first. |
| "I will offer tests and AGENTS.md later as an extra" | They are part of the plan you show before you create the file. |
| "The request says Fedora, so I can start writing" | The environment answers one question. The plan still needs approval. |
