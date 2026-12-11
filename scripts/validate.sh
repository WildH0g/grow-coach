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

# Citation checks:
#  1. references/sources.md defines an anchor <a id="sN"></a> for each numbered entry, with no gaps
#     and no duplicates.
#  2. Every citation [Sn](sources.md#sN) in the skill resolves to an entry, and the label number
#     matches the anchor number.
#  3. Every cited entry is used at least once; entries under "Further reading" are not cited.
#  4. No line in the references names an author, model, or method without a citation on that line
#     (headings and lines that only point to another reference are skipped).
refs = os.path.join(skill, "references")
src_path = os.path.join(refs, "sources.md")
src = open(src_path, encoding="utf-8").read()
cited_part, _, further_part = src.partition("## Further reading")
cited_ids = [int(x) for x in re.findall(r'<a id="s(\d+)"></a>', cited_part)]
further_ids = [int(x) for x in re.findall(r'<a id="s(\d+)"></a>', further_part)]
all_ids = cited_ids + further_ids
if len(all_ids) != len(set(all_ids)):
    errors.append("sources.md: duplicate source anchors")
if sorted(all_ids) != list(range(1, len(all_ids) + 1)):
    errors.append("sources.md: source numbers are not 1..N without gaps")

used = set()
cite = re.compile(r"\[S(\d+)\]\((?:\.\./references/|references/)?sources\.md#s(\d+)\)")
names = re.compile(
    r"\b(Clutterbuck|Megginson|Kline|Hawkins|Nawaz|Campbell|Schmidt|Colonna|Mochary|Wickman|Harnish|"
    r"Whitmore|Alexander|Alan Fine|Stanier|Goldsmith|Oettingen|Gollwitzer|Sheeran|Kram|Co-Active|Starr|"
    r"Sullivan|Cunningham|Cohn|Berger|Gendlin|CFAR|Ecker|Ocean|Gallwey|Doran|Deming|McLeod|Theeboom|"
    r"Jones|Wang|Nicolau|Cannon-Bowers|Eby|VirtualSpeech|STEPPPA|SMART|WOOP|PERILL|CLEAR|Feedforward|"
    r"Advice Monster)\b")
for dirpath, _, files in os.walk(skill):
    for f in files:
        if not f.endswith(".md"):
            continue
        path = os.path.join(dirpath, f)
        rel = os.path.relpath(path, skill)
        body = open(path, encoding="utf-8").read()
        if os.path.abspath(path) == os.path.abspath(src_path):
            continue
        for label, anchor in cite.findall(body):
            if label != anchor:
                errors.append(f"{rel}: citation label S{label} points to #s{anchor}")
            n = int(anchor)
            if n not in all_ids:
                errors.append(f"{rel}: citation S{n} has no entry in sources.md")
            elif n in further_ids:
                errors.append(f"{rel}: S{n} is listed as further reading but is cited")
            used.add(n)
        if dirpath == refs:
            for i, line in enumerate(body.splitlines(), 1):
                if line.startswith("#"):
                    continue
                if names.search(line) and "sources.md#s" not in line and "](" not in line:
                    errors.append(f"{rel}:{i}: named author or method without a citation: {line.strip()[:80]}")
for n in cited_ids:
    if n not in used:
        errors.append(f"sources.md: S{n} is never cited; move it to further reading")

if errors:
    sys.exit("\n".join(errors))
print(f"OK: {name} (description {len(desc)} chars)")
PY
