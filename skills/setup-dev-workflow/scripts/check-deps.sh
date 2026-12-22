#!/usr/bin/env bash
set -euo pipefail

SKILL_ROOTS=(
  "${GEMINI_SKILLS_DIR:-$HOME/.gemini/skills}"
  "${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
  "${AGENTS_SKILLS_DIR:-$HOME/.agents/skills}"
  "${CODEX_SKILLS_DIR:-$HOME/.codex/skills}"
  "${CURSOR_SKILLS_DIR:-$HOME/.cursor/skills}"
  "$PWD/.gemini/skills"
  "$PWD/.claude/skills"
  "$PWD/.agents/skills"
  "$PWD/.cursor/skills"
)

REQUIRED_SKILLS=(
  "mattpocock:setup-matt-pocock-skills"
  "mattpocock:grill-with-docs"
  "mattpocock:grilling"
  "mattpocock:domain-modeling"
  "mattpocock:to-spec"
  "mattpocock:to-tickets"
  "mattpocock:implement"
  "mattpocock:implement-spec"
  "pstack:poteto-mode"
  "pstack:no-comments"
  "pstack:diagnosing-bugs"
  "pstack:principle-fix-root-causes"
  "pstack:principle-redesign-from-first-principles"
)

OPTIONAL_SKILLS=(
  "impeccable:impeccable"
  "ponytail:ponytail-audit"
)

find_skill() {
  local name="$1"
  local root
  for root in "${SKILL_ROOTS[@]}"; do
    if [[ -f "$root/$name/SKILL.md" ]]; then
      printf '%s\n' "$root/$name"
      return 0
    fi
  done
  return 1
}

installed=0
missing_required=0
missing_optional=0

printf '=== Required External Skills ===\n'
for entry in "${REQUIRED_SKILLS[@]}"; do
  suite="${entry%%:*}"
  skill="${entry#*:}"
  if loc="$(find_skill "$skill")"; then
    printf '[OK]      %-44s (%s -> %s)\n' "$skill" "$suite" "$loc"
    installed=$((installed + 1))
  else
    printf '[MISSING] %-44s (suite: %s)\n' "$skill" "$suite"
    missing_required=$((missing_required + 1))
  fi
done

printf '\n=== Conditional / Optional Skills ===\n'
for entry in "${OPTIONAL_SKILLS[@]}"; do
  suite="${entry%%:*}"
  skill="${entry#*:}"
  if loc="$(find_skill "$skill")"; then
    printf '[OK]      %-44s (%s -> %s)\n' "$skill" "$suite" "$loc"
    installed=$((installed + 1))
  else
    printf '[MISSING] %-44s (suite: %s)\n' "$skill" "$suite"
    missing_optional=$((missing_optional + 1))
  fi
done

printf '\nSUMMARY: installed=%d missing_required=%d missing_optional=%d\n' \
  "$installed" "$missing_required" "$missing_optional"

if (( missing_required > 0 || missing_optional > 0 )); then
  exit 2
fi
