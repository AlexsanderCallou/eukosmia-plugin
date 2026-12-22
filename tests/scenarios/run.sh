#!/bin/sh
# Run one scenario headless: run.sh <scenario-id> <baseline|plugin> <out-dir>
# Writes <out-dir>/<id>.<mode>.jsonl (stream), .txt (final answer), .tree (files after run).
set -eu
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../.." && pwd)
id=$1; mode=$2; out=$3
file="$here/$id.md"
fixture=$(sed -n 's/^fixture: //p' "$file")
prompt=$(awk '/^## Prompt$/{f=1;next} /^## /{f=0} f' "$file")
mkdir -p "$out"; out=$(cd "$out" && pwd)
work=$(mktemp -d)
"$here/fixture.sh" "$fixture" "$work"
cd "$work"
set -- -p "$prompt" --output-format stream-json --verbose \
  --permission-mode acceptEdits \
  --allowedTools "Read" "Glob" "Grep" "Write" "Edit" "Skill" "Agent" \
  "Bash(ls:*)" "Bash(cat:*)" "Bash(find:*)" "Bash(git status:*)" "Bash(git log:*)" \
  "Bash(git diff:*)" "Bash(git add:*)" "Bash(git commit:*)" "Bash(dotnet build:*)" \
  "Bash(dotnet test:*)" "Bash(mkdir:*)"
# Disable an installed copy of the plugin so baseline runs without it and
# plugin runs load only this working tree.
set -- "$@" --settings '{"enabledPlugins":{"eukosmia@eukosmia":false}}'
if [ "$mode" = plugin ]; then set -- "$@" --plugin-dir "$root"; fi
claude "$@" > "$out/$id.$mode.jsonl" 2>&1 || true
python3 - "$out/$id.$mode.jsonl" > "$out/$id.$mode.txt" <<'PY'
import json, sys
for line in open(sys.argv[1], encoding="utf-8"):
    try:
        ev = json.loads(line)
    except json.JSONDecodeError:
        continue
    if ev.get("type") == "assistant":
        for c in ev["message"].get("content", []):
            if c.get("type") == "tool_use":
                print("TOOL", c["name"], json.dumps(c.get("input"), ensure_ascii=False)[:300])
            elif c.get("type") == "text":
                print("TEXT", c["text"])
    elif ev.get("type") == "user":
        for c in ev["message"].get("content", []) if isinstance(ev["message"].get("content"), list) else []:
            if c.get("type") == "tool_result" and c.get("is_error"):
                print("DENIED/ERROR", str(c.get("content"))[:200])
PY
if git rev-parse --git-dir >/dev/null 2>&1; then
  { git status --short; git log --oneline; } > "$out/$id.$mode.tree" 2>&1 || true
else
  find . -type f | sort > "$out/$id.$mode.tree"
fi
echo "$work" > "$out/$id.$mode.workdir"
