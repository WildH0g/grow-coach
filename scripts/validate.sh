#!/usr/bin/env bash
# Check the skill against the Agent Skills format (https://agentskills.io/specification).
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
skill="$root/skills/grow-coach"

python3 - "$skill" <<'PY'
import os, re, sys

skill = sys.argv[1]
errors = []

text = open(os.path.join(skill, "SKILL.md"), encoding="utf-8").read()
m = re.match(r"^---\n(.*?)\n---\n", text, re.S)
if not m:
    sys.exit("SKILL.md has no YAML frontmatter")
front = m.group(1)

name = re.search(r"^name:\s*(.+)$", front, re.M)
desc = re.search(r"^description:\s*(.+)$", front, re.M)
if not name or not desc:
    sys.exit("frontmatter needs name and description")
name, desc = name.group(1).strip(), desc.group(1).strip()

if name != os.path.basename(skill):
    errors.append(f"name '{name}' does not match folder '{os.path.basename(skill)}'")
if not re.fullmatch(r"[a-z0-9]+(-[a-z0-9]+)*", name) or len(name) > 64:
    errors.append("name must be lowercase letters, digits, single hyphens, max 64")
if not 1 <= len(desc) <= 1024:
    errors.append(f"description length {len(desc)} is outside 1-1024")

link = re.compile(r"\]\(([^)#\s]+)(#[^)]*)?\)")
for dirpath, _, files in os.walk(skill):
    for f in files:
        if not f.endswith(".md"):
            continue
        path = os.path.join(dirpath, f)
        for target, _anchor in link.findall(open(path, encoding="utf-8").read()):
            if re.match(r"[a-z]+:", target):
                continue
            if not os.path.exists(os.path.normpath(os.path.join(dirpath, target))):
                errors.append(f"{os.path.relpath(path, skill)}: broken link {target}")

if errors:
    sys.exit("\n".join(errors))
print(f"OK: {name} (description {len(desc)} chars)")
PY
