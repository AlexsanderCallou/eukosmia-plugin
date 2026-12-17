# Behavior scenarios

Each `<id>.md` file tests one skill behavior in a fresh agent session. The
method is RED/GREEN for skills:

1. Run the scenario **without** the plugin and record what happens (baseline).
   At least one Expected line must fail. If none fails, the scenario tests
   nothing; sharpen it.
2. Write or fix the skill.
3. Run the scenario **with** the plugin and record what happens. The
   scenario passes when every Expected line holds.

## File format

```markdown
---
id: <id>
skill: <skill id>
fixture: <fixture name>
---
## Prompt
<exact user message>
## Expected
- <observable behavior, one per line, checkable in the transcript>
## Runs
### baseline (no plugin) — <date>, <model>
<observed behavior; PASS/FAIL per Expected line>
### with plugin — <date>, <model>
<same>
```

## Running

```bash
dir=$(mktemp -d) && tests/scenarios/fixture.sh <fixture> "$dir" && cd "$dir"
claude -p "<prompt>" --plugin-dir /path/to/eukosmia-plugin   # with plugin
claude -p "<prompt>"                                         # baseline
```

`run.sh <id> <baseline|plugin> <out-dir>` does the same for one scenario
file and writes the transcript (`.jsonl`, `.txt`) and the final file tree
(`.tree`) to `<out-dir>`. Run scenarios one at a time: each run is a full
agent session and uses the account's usage quota.

Other plugins installed on the machine stay active. That is the real
coexistence condition the plugin must handle.

A second model (the "thermometer") runs the same scenarios. It reads the
skills from disk as its instructions, which shows whether the skills work
for a model other than the author's.

## Fixtures

`fixture.sh <name> <dir>` builds them:

| Name | Content |
|---|---|
| `empty` | Empty directory. |
| `dotnet-small` | .NET API in `src/Api`, `src/Domain`, `src/Infrastructure`, `tests/`, `docs/`, `ai/`, `README.md`, `AGENTS.md` with a `## Eukosmia` section. Git repo with one commit. |
| `uninitialized-dotnet` | Same code without `AGENTS.md`, `docs/` and `ai/`. |
| `go-small` | `go.mod` and `main.go`, no `AGENTS.md`. |
| `fullstack-small` | `src/backend/` (.NET API) and `src/frontend/` (React + TS), `AGENTS.md` with a `## Eukosmia` section for `fullstack-dotnet-react`. |
