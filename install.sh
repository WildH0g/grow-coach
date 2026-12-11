#!/usr/bin/env bash
# Install the grow-coach skill for a chosen agent harness.
# Run ./install.sh --help for the list of targets.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
skill_src="$repo/skills/grow-coach"
adapters="$repo/adapters"

usage() {
  cat <<'USAGE'
Usage: ./install.sh <target> [--project] [--dir DIR] [--force]

Skill targets (copy the skill folder; most harnesses load it on demand):
  claude     Claude Code      ~/.claude/skills/grow-coach        (project: .claude/skills)
  codex      Codex CLI        ~/.agents/skills/grow-coach        (project: .agents/skills)
  cursor     Cursor           ~/.cursor/skills/grow-coach        (project: .cursor/skills)
  copilot    GitHub Copilot   ~/.copilot/skills/grow-coach       (project: .github/skills)
  windsurf   Windsurf         ~/.agents/skills/grow-coach        (project: .agents/skills)
  cline      Cline            ~/.cline/skills/grow-coach         (project: .cline/skills)
  agents     Any harness that reads the shared .agents/skills folder

Rule targets (project only; copy the skill to .agents/skills and add a small pointer rule):
  rules-cursor    .cursor/rules/grow-coach.mdc
  rules-windsurf  .windsurf/rules/grow-coach.md
  rules-cline     .clinerules/grow-coach.md
  rules-copilot   .github/instructions/grow-coach.instructions.md
  rules-agents-md Append a section to AGENTS.md (Codex, Cursor, Copilot, Windsurf, and others)

Other targets:
  aider      Write grow-coach-conventions.md (one file) to use with: aider --read grow-coach-conventions.md
  zip        Build dist/grow-coach.zip for upload to Claude.ai

Options:
  --project   Install into the current project instead of your home folder.
  --dir DIR   Install into the project in DIR (implies --project).
  --force     Replace an existing install or file.
  -h, --help  Show this help.
USAGE
}

die() { echo "error: $*" >&2; exit 1; }

target="" scope="user" project_dir="." force=0
while [ $# -gt 0 ]; do
  case "$1" in
    -h|--help) usage; exit 0 ;;
    --project) scope="project" ;;
    --dir) [ $# -ge 2 ] || die "--dir needs a path"; project_dir="$2"; scope="project"; shift ;;
    --force) force=1 ;;
    -*) die "unknown option: $1" ;;
    *) [ -z "$target" ] || die "only one target allowed"; target="$1" ;;
  esac
  shift
done
[ -n "$target" ] || { usage; exit 1; }
[ -f "$skill_src/SKILL.md" ] || die "skill not found at $skill_src"

# Copy the skill folder into <base>/grow-coach.
install_skill() {
  local base="$1" dest
  dest="$base/grow-coach"
  if [ -e "$dest" ]; then
    [ "$force" -eq 1 ] || die "$dest exists (use --force to replace it)"
    rm -rf "$dest"
  fi
  mkdir -p "$base"
  cp -R "$skill_src" "$dest"
  echo "Installed skill: $dest"
}

# Skill base folder for a harness, by scope.
skill_base() {
  case "$scope:$1" in
    user:claude)   echo "$HOME/.claude/skills" ;;
    user:codex|user:windsurf|user:agents) echo "$HOME/.agents/skills" ;;
    user:cursor)   echo "$HOME/.cursor/skills" ;;
    user:copilot)  echo "$HOME/.copilot/skills" ;;
    user:cline)    echo "$HOME/.cline/skills" ;;
    project:claude)  echo "$project_dir/.claude/skills" ;;
    project:codex|project:windsurf|project:agents) echo "$project_dir/.agents/skills" ;;
    project:cursor)  echo "$project_dir/.cursor/skills" ;;
    project:copilot) echo "$project_dir/.github/skills" ;;
    project:cline)   echo "$project_dir/.cline/skills" ;;
    *) die "no location for $1" ;;
  esac
}

# Write a pointer rule from an adapter template.
install_rule() {
  local template="$1" dest="$2" skill_path=".agents/skills/grow-coach/SKILL.md"
  if [ -e "$dest" ] && [ "$force" -ne 1 ]; then
    die "$dest exists (use --force to replace it)"
  fi
  mkdir -p "$(dirname "$dest")"
  sed "s|@@SKILL_PATH@@|$skill_path|g" "$template" > "$dest"
  echo "Installed rule: $dest"
}

case "$target" in
  claude|codex|cursor|copilot|windsurf|cline|agents)
    install_skill "$(skill_base "$target")"
    ;;
  rules-cursor|rules-windsurf|rules-cline|rules-copilot|rules-agents-md)
    scope="project"
    install_skill "$(skill_base agents)"
    case "$target" in
      rules-cursor)   install_rule "$adapters/cursor-rule.mdc" "$project_dir/.cursor/rules/grow-coach.mdc" ;;
      rules-windsurf) install_rule "$adapters/windsurf-rule.md" "$project_dir/.windsurf/rules/grow-coach.md" ;;
      rules-cline)    install_rule "$adapters/cline-rule.md" "$project_dir/.clinerules/grow-coach.md" ;;
      rules-copilot)  install_rule "$adapters/copilot.instructions.md" "$project_dir/.github/instructions/grow-coach.instructions.md" ;;
      rules-agents-md)
        file="$project_dir/AGENTS.md"
        if [ -f "$file" ] && grep -q "grow-coach" "$file" && [ "$force" -ne 1 ]; then
          die "$file already mentions grow-coach (use --force to append again)"
        fi
        snippet="$(sed "s|@@SKILL_PATH@@|.agents/skills/grow-coach/SKILL.md|g" "$adapters/AGENTS.snippet.md")"
        if [ -s "$file" ]; then printf '\n%s\n' "$snippet" >> "$file"; else printf '%s\n' "$snippet" > "$file"; fi
        echo "Appended section to: $file"
        ;;
    esac
    ;;
  aider)
    out="$project_dir/grow-coach-conventions.md"
    if [ -e "$out" ] && [ "$force" -ne 1 ]; then die "$out exists (use --force to replace it)"; fi
    mkdir -p "$project_dir"
    {
      echo "<!-- Generated by grow-coach/install.sh. One file for aider: the skill, then its reference files. -->"
      echo "<!-- Links between files point to the sections below. -->"
      echo
      awk '/^---$/ && n < 2 { n++; next } n >= 2' "$skill_src/SKILL.md"
      for f in session-flow listening-moves real-point strategy-coaching leadership-lens grow-question-bank skill-map will-and-follow-through pitfalls-and-scope session-prep-and-cycles grow-background coaching-models choosing-a-method evidence examples sources; do
        echo
        echo "<!-- reference: $f.md -->"
        cat "$skill_src/references/$f.md"
      done
    } > "$out"
    echo "Wrote: $out"
    echo "Use it with: aider --read $out"
    ;;
  zip)
    "$repo/scripts/build-zip.sh"
    ;;
  *)
    die "unknown target: $target (see --help)"
    ;;
esac
