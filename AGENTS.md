# AGENTS.md

Guide for AI agents that work on this repository.

## What this is

Eukosmia is a skills plugin for Claude Code and Codex. It makes the agent a
software engineering specialist: governance guardrails, project structure,
code quality, testing, documentation, communication and continuity. It runs
together with other plugins. When a rule conflicts with another plugin's
rule, the Eukosmia rule wins, unless the user explicitly says otherwise.

The repository contains instructions and data only. It has no runtime code
except the session-start hook and the test scripts.

## Layout

| Path | Content |
|---|---|
| `.claude-plugin/` | Claude Code manifest (`plugin.json`) and marketplace (`marketplace.json`). |
| `.codex-plugin/` | Codex manifest. |
| `agents/eukosmia.md` | The Eukosmia agent: implementer mode and reviewer mode. |
| `hooks/` | Session-start hook. It injects `skills/using-eukosmia/SKILL.md` into the session context. Adapted from superpowers (MIT). |
| `skills/<id>/SKILL.md` | One skill per folder. `using-eukosmia` is the entry point and the routing table. |
| `standards/` | Structure standards: `universal`, `dotnet`, `react`, `fullstack-dotnet-react`. `quality.yaml` is reference only. |
| `tests/check_plugin.py` | Deterministic form checks. |
| `tests/scenarios/` | Behavior scenarios, fixtures and the runner. |

## Rules for changes

- **One home per rule.** Each rule lives in exactly one skill. Other skills
  point to that skill by its id. Do not copy a rule into a second skill.
- **Skill frontmatter.** `name` equals the folder name. `description` starts
  with "Use when" and states triggers only, not the workflow.
- **Language.** Skills, standards, agents and this file use controlled
  technical English: short sentences, one instruction per sentence, defined
  terms used consistently. `README.md` is in Brazilian Portuguese.
- **Standards.** `dotnet.yaml`, `react.yaml` and `fullstack-dotnet-react.yaml`
  are copies of the specification baseline. Change them only with the
  maintainer's approval. Keep the header comments that state the source and
  the path mapping.
- **Version.** The version in `.claude-plugin/plugin.json`,
  `.claude-plugin/marketplace.json` and `.codex-plugin/plugin.json` must
  match. Version changes need the maintainer's approval.
- **New skill.** Add its id to `SKILL_IDS` in `tests/check_plugin.py`, add a
  row to the routing table in `using-eukosmia`, and add at least one
  scenario.
- **Dependencies, versions and Git operations** need the maintainer's
  approval. Do not commit, branch or push on your own.
- **No secrets** in the repository: no tokens, keys, passwords or `.env`.

## How to validate

Form checks (exit code 0 means no finding):

```bash
python3 tests/check_plugin.py
```

Behavior checks: the RED/GREEN method in `tests/scenarios/README.md`.

1. Run a scenario without the plugin (baseline). At least one Expected line
   must fail.
2. Run it with the plugin. Every Expected line must hold.

```bash
tests/scenarios/run.sh <scenario-id> baseline <out-dir>
tests/scenarios/run.sh <scenario-id> plugin <out-dir>
```

Run scenarios one at a time. Each run is a full agent session and uses the
account's usage quota. Record the results in the scenario's `## Runs`
section.

A skill change is done when the form checks pass and the scenarios of that
skill pass with the plugin.

## Conventions

- Commits: Conventional Commits in Brazilian Portuguese
  (`feat(skills): ...`, `fix(hooks): ...`, `docs: ...`). The body explains
  why.
- **No** AI co-author or attribution lines. The maintainer is the author.
- Before each commit, check `git status --short`. Scan the staged content for
  personal data and secrets.

## What stays out of this repository

- The `.gitignore` is not committed. It is an allowlist. The only public
  paths are `README.md`, `AGENTS.md`, `LICENSE`, `.claude-plugin/`,
  `.codex-plugin/`, `agents/`, `hooks/`, `skills/`, `standards/` and
  `tests/`. A new public root path must be allowed on purpose.
- The maintainer's workspace stays local: `ai/` (design, plans, scenario
  transcripts) and `BACKLOG.md`.
