#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="$SCRIPT_DIR/check-deps.sh"

bash -n "$TARGET"

TMP_ROOT="$(mktemp -d)"
trap 'rm -rf "$TMP_ROOT"' EXIT

run_check() {
  local skills_dir="$1"
  set +e
  OUT="$(
    cd "$TMP_ROOT" && \
    GEMINI_SKILLS_DIR="$skills_dir" \
    CLAUDE_SKILLS_DIR="$TMP_ROOT/empty-claude" \
    AGENTS_SKILLS_DIR="$TMP_ROOT/empty-agents" \
    CODEX_SKILLS_DIR="$TMP_ROOT/empty-codex" \
    CURSOR_SKILLS_DIR="$TMP_ROOT/empty-cursor" \
    bash "$TARGET"
  )"
  STATUS=$?
  set -e
}

run_check "$TMP_ROOT/empty-gemini"
[[ "$STATUS" -eq 2 ]] || { printf 'FAIL empty exit=%d\n%s\n' "$STATUS" "$OUT"; exit 1; }
[[ "$OUT" == *"SUMMARY: installed=0 missing_required=13 missing_optional=2"* ]] || { printf 'FAIL empty summary\n%s\n' "$OUT"; exit 1; }

PARTIAL="$TMP_ROOT/partial"
for s in setup-matt-pocock-skills poteto-mode impeccable; do
  mkdir -p "$PARTIAL/$s"
  printf -- '---\nname: %s\n---\n' "$s" > "$PARTIAL/$s/SKILL.md"
done
run_check "$PARTIAL"
[[ "$STATUS" -eq 2 ]] || { printf 'FAIL partial exit=%d\n%s\n' "$STATUS" "$OUT"; exit 1; }
[[ "$OUT" == *"SUMMARY: installed=3 missing_required=11 missing_optional=1"* ]] || { printf 'FAIL partial summary\n%s\n' "$OUT"; exit 1; }

FULL="$TMP_ROOT/full"
for s in setup-matt-pocock-skills grill-with-docs grilling domain-modeling to-spec to-tickets implement implement-spec poteto-mode no-comments diagnosing-bugs principle-fix-root-causes principle-redesign-from-first-principles impeccable ponytail-audit; do
  mkdir -p "$FULL/$s"
  printf -- '---\nname: %s\n---\n' "$s" > "$FULL/$s/SKILL.md"
done
run_check "$FULL"
[[ "$STATUS" -eq 0 ]] || { printf 'FAIL full exit=%d\n%s\n' "$STATUS" "$OUT"; exit 1; }
[[ "$OUT" == *"SUMMARY: installed=15 missing_required=0 missing_optional=0"* ]] || { printf 'FAIL full summary\n%s\n' "$OUT"; exit 1; }

printf 'PASS: check-deps.sh verified (syntax, empty=2, partial=2, full=0)\n'
