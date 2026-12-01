#!/usr/bin/env bash
# Check Kio skills for structure and drift before installing.
# Same checks as check-skills.ps1. Requires python3.
# Usage:
#   ./scripts/check-skills.sh
#   ./scripts/check-skills.sh /path/to/Kio

set -euo pipefail

KIO_ROOT="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
KIO_ROOT="$(cd "$KIO_ROOT" && pwd)"

echo "Kio check-skills → $KIO_ROOT"
echo ""

python3 - "$KIO_ROOT" <<'PY'
import os, re, sys

root = sys.argv[1]
skills_root = os.path.join(root, "skills")
role_skills = ["use-ba", "use-sa", "use-dev", "use-qa"]
fails = 0
oks = 0

def fail(msg):
    global fails
    print(f"FAIL  {msg}")
    fails += 1

def ok(msg):
    global oks
    print(f"OK    {msg}")
    oks += 1

def read(path):
    with open(path, encoding="utf-8") as f:
        return f.read()

def resolve_steps(text):
    lines = text.splitlines()
    start = next((i for i, l in enumerate(lines) if re.match(r"^#{2,3} Resolve folder", l)), -1)
    if start < 0:
        return None
    steps = []
    for line in lines[start + 1:]:
        if len(steps) == 6:
            break
        if re.match(r"^[1-6]\. ", line):
            steps.append(line.rstrip())
        elif line.startswith("#"):
            break
    return "\n".join(steps)

for name in sorted(os.listdir(skills_root)):
    skill_dir = os.path.join(skills_root, name)
    if not os.path.isdir(skill_dir):
        continue
    skill_md = os.path.join(skill_dir, "SKILL.md")
    if not os.path.isfile(skill_md):
        fail(f"{name} has no SKILL.md")
        continue
    raw = read(skill_md)
    before = fails

    m = re.match(r"\A---\r?\n(.*?)\r?\n---\r?\n", raw, re.S)
    if not m:
        fail(f"{name}/SKILL.md missing YAML frontmatter")
        continue
    front = m.group(1)
    nm = re.search(r"(?m)^name:\s*(\S+)\s*$", front)
    fm_name = nm.group(1) if nm else ""
    folded = re.search(r"(?s)description:\s*>-?\r?\n(.*)$", front)
    if folded:
        desc = " ".join(l.strip() for l in folded.group(1).splitlines() if re.match(r"^\s+\S", l))
    else:
        dm = re.search(r"(?m)^description:\s*(.+)$", front)
        desc = dm.group(1).strip() if dm else ""
    if fm_name != name:
        fail(f"{name}/SKILL.md name '{fm_name}' does not match folder")
    if not re.match(r"^[a-z0-9-]{1,64}$", fm_name):
        fail(f"{name}/SKILL.md name must be lowercase letters, digits, hyphens, <= 64 chars")
    if not 1 <= len(desc) <= 1024:
        fail(f"{name}/SKILL.md description length {len(desc)} (must be 1..1024)")

    line_count = len(re.split(r"\r?\n", raw))
    if line_count > 500:
        fail(f"{name}/SKILL.md has {line_count} lines (max 500; move detail to references/)")

    for rel in sorted(set(re.findall(r"`((?:references|templates|tests)/[A-Za-z0-9._/-]+\.md)`", raw))):
        if rel.startswith("templates/note/"):
            continue
        if not os.path.isfile(os.path.join(skill_dir, rel)):
            fail(f"{name} cites missing file: {rel}")

    self_check = sorted(set(re.findall(r"(?m)^\| (T-[A-Z]+-\d+[a-z]?) \|", raw)))
    if self_check:
        for tf in ("scenarios.md", "expected-behavior.md"):
            tp = os.path.join(skill_dir, "tests", tf)
            if not os.path.isfile(tp):
                fail(f"{name} self-check has IDs but tests/{tf} is missing")
                continue
            tt = read(tp)
            for tid in self_check:
                if f"| {tid} |" not in tt:
                    fail(f"{name} {tid} missing from tests/{tf}")

    if name in role_skills:
        for dirpath, _, files in os.walk(skill_dir):
            for fn in files:
                if not fn.endswith(".md"):
                    continue
                path = os.path.join(dirpath, fn)
                for h in re.finditer(r"\b(BO|BR|RULE|NFR|US|CR|A|Q|EX|D|ADR|DEV|BLK|BUG|GAP|CHG)\d+\b", read(path)):
                    rel = os.path.relpath(path, skill_dir).replace(os.sep, "/")
                    fail(f"{name}/{rel} unhyphenated ID '{h.group(0)}' (write {h.group(1)}-n)")

    if fails == before:
        ok(name)

canon_path = os.path.join(root, "templates", "note", "README.md")
canon = resolve_steps(read(canon_path)) if os.path.isfile(canon_path) else None
if not canon:
    fail("templates/note/README.md has no 'Resolve folder' steps 1-6")
else:
    before = fails
    for r in role_skills:
        p = os.path.join(skills_root, r, "SKILL.md")
        if os.path.isfile(p) and resolve_steps(read(p)) != canon:
            fail(f"{r} 'Resolve folder' steps 1-6 differ from templates/note/README.md")
    if fails == before:
        ok("Resolve folder steps identical across role skills")

print("")
print(f"Done. ok={oks}  fail={fails}")
sys.exit(1 if fails else 0)
PY
