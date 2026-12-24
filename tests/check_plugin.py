"""Deterministic form checks for the eukosmia plugin.

Run: python3 tests/check_plugin.py
Exit 0 when the form is valid; exit 1 and one sorted line per finding
(`<path>: <code>: <message>`) otherwise. Requires PyYAML.
"""

from __future__ import annotations

import json
import os
import re
import sys
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent

SKILL_IDS = (
    "using-eukosmia",
    "governance",
    "structure",
    "quality",
    "testing",
    "documentation",
    "continuity",
    "communication",
    "dotnet",
    "react",
    "fullstack-dotnet-react",
    "bash",
    "conversion",
)

MANIFESTS = (
    ".claude-plugin/plugin.json",
    ".claude-plugin/marketplace.json",
    ".codex-plugin/plugin.json",
)

HOOK_SCRIPTS = ("hooks/run-hook.cmd", "hooks/session-start")

FRONTMATTER = re.compile(r"\A---\n(.*?)\n---\n", re.DOTALL)
# A backticked token that looks like a skill reference: `skill-id` or `skill:skill-id`.
SKILL_REF = re.compile(r"`(?:eukosmia:)?([a-z]+(?:-[a-z]+)*)` skill")


def _load_json(path: Path, findings: list[str]) -> dict[str, object] | None:
    rel = path.relative_to(ROOT).as_posix()
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        findings.append(f"{rel}: manifest.json-invalid: {exc}")
        return None
    if not isinstance(data, dict):
        findings.append(f"{rel}: manifest.json-invalid: top level is not an object")
        return None
    return data


def check_manifests(findings: list[str]) -> None:
    versions: dict[str, object] = {}
    for rel in MANIFESTS:
        data = _load_json(ROOT / rel, findings)
        if data is None:
            continue
        if rel.endswith("marketplace.json"):
            plugins = data.get("plugins")
            if isinstance(plugins, list) and plugins and isinstance(plugins[0], dict):
                if "version" in plugins[0]:
                    versions[rel] = plugins[0]["version"]
        else:
            versions[rel] = data.get("version")
    if len(set(map(str, versions.values()))) > 1:
        detail = ", ".join(f"{k}={v}" for k, v in sorted(versions.items()))
        findings.append(f".claude-plugin/plugin.json: manifest.version-mismatch: {detail}")


def check_skills(findings: list[str]) -> None:
    for skill_id in SKILL_IDS:
        path = ROOT / "skills" / skill_id / "SKILL.md"
        rel = path.relative_to(ROOT).as_posix()
        if not path.is_file():
            findings.append(f"{rel}: skill.missing: no SKILL.md for {skill_id}")
            continue
        text = path.read_text(encoding="utf-8")
        match = FRONTMATTER.match(text)
        meta = yaml.safe_load(match.group(1)) if match else None
        if not isinstance(meta, dict) or not meta.get("name") or not meta.get("description"):
            findings.append(f"{rel}: skill.frontmatter: needs name and description")
            continue
        if meta["name"] != skill_id:
            findings.append(f"{rel}: skill.frontmatter: name {meta['name']!r} != {skill_id!r}")
        if not str(meta["description"]).startswith("Use when"):
            findings.append(f"{rel}: skill.description-trigger: must start with 'Use when'")
    for path in sorted((ROOT / "skills").rglob("*.md")) + sorted((ROOT / "agents").rglob("*.md")):
        rel = path.relative_to(ROOT).as_posix()
        for ref in sorted(set(SKILL_REF.findall(path.read_text(encoding="utf-8")))):
            if ref not in SKILL_IDS:
                findings.append(f"{rel}: skill.unknown-reference: `{ref}`")


TECH_STANDARDS = ("dotnet", "react", "fullstack-dotnet-react", "bash")


def check_standards(findings: list[str]) -> None:
    for tech in TECH_STANDARDS:
        path = ROOT / "standards" / f"{tech}.yaml"
        rel = path.relative_to(ROOT).as_posix()
        if not path.is_file():
            findings.append(f"{rel}: standard.missing: no standard for {tech}")
            continue
        try:
            data = yaml.safe_load(path.read_text(encoding="utf-8"))
        except yaml.YAMLError:
            continue  # reported below as standard.yaml-invalid
        if isinstance(data, dict) and data.get("contract_id") != tech:
            findings.append(f"{rel}: standard.contract-id: {data.get('contract_id')!r} != {tech!r}")
    for path in sorted((ROOT / "standards").glob("*.yaml")):
        rel = path.relative_to(ROOT).as_posix()
        try:
            data = yaml.safe_load(path.read_text(encoding="utf-8"))
        except yaml.YAMLError as exc:
            findings.append(f"{rel}: standard.yaml-invalid: {exc}".replace("\n", " "))
            continue
        if not isinstance(data, dict):
            findings.append(f"{rel}: standard.yaml-invalid: top level is not a mapping")


def check_hooks(findings: list[str]) -> None:
    for rel in HOOK_SCRIPTS:
        path = ROOT / rel
        if not path.is_file() or not os.access(path, os.X_OK):
            findings.append(f"{rel}: hook.not-executable: missing or not executable")


LEGACY_REF = re.compile(
    r"spec §|\(spec\b|\bA0[0-9]\b|\bA1[0-9]\b|ENGENHARIA|contrato-estrutural"
    r"|baseline 0\.50|specification baseline|master specification|fundamento [0-9]"
)
LEGACY_SCAN = ("AGENTS.md", "README.md", "agents", "hooks", "skills", "standards", "tests/scenarios")
LEGACY_SUFFIXES = (".md", ".yaml", ".sh", ".cmd", "")


def check_legacy_refs(findings: list[str]) -> None:
    """Report references to the old repository's specification."""
    paths: list[Path] = []
    for entry in LEGACY_SCAN:
        target = ROOT / entry
        if target.is_file():
            paths.append(target)
        elif target.is_dir():
            paths.extend(p for p in sorted(target.rglob("*")) if p.is_file() and p.suffix in LEGACY_SUFFIXES)
    for path in paths:
        rel = path.relative_to(ROOT).as_posix()
        for number, line in enumerate(path.read_text(encoding="utf-8").splitlines(), start=1):
            match = LEGACY_REF.search(line)
            if match:
                findings.append(f"{rel}:{number}: legacy.reference: {match.group(0)}")


def main() -> int:
    findings: list[str] = []
    check_manifests(findings)
    check_skills(findings)
    check_standards(findings)
    check_hooks(findings)
    check_legacy_refs(findings)
    for line in sorted(findings):
        print(line)
    return 1 if findings else 0


if __name__ == "__main__":
    sys.exit(main())
