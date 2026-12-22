# External Dependency Sources

Present only the suites with `[MISSING]` items reported by `scripts/check-deps.sh`. Always ask the user for explicit confirmation before executing any install command.

| Suite | Skills Used | Source Repository | Install Command |
|---|---|---|---|
| `mattpocock` | `setup-matt-pocock-skills`, `grill-with-docs`, `grilling`, `domain-modeling`, `to-spec`, `to-tickets`, `implement`, `implement-spec` | `https://github.com/mattpocock/skills` | `npx skills add mattpocock/skills` |
| `pstack` | `poteto-mode`, `no-comments`, `diagnosing-bugs`, `principle-fix-root-causes`, `principle-redesign-from-first-principles` | `https://github.com/backnotprop/pstack` | `npx skills add backnotprop/pstack` *(Cursor: Cursor plugin `pstack` from `cursor/plugins`)* |
| `impeccable` *(frontend projects)* | `impeccable` | `https://github.com/pbakaus/impeccable` | `npx impeccable install` *(or `npx skills add pbakaus/impeccable`)* |
| `ponytail` *(optional audit)* | `ponytail-audit` | `https://github.com/DietrichGebert/ponytail` | `npx skills add DietrichGebert/ponytail` |

## Graceful Degradation (When User Declines or Offline)

- Missing `grill-with-docs` / `domain-modeling`: run round-by-round clarifying questions with recommended answers and update `GLOSSARY.md` / `docs/adr/` directly.
- Missing `to-spec` / `to-tickets` / `implement-spec`: draft numbered tracer-bullet tasks in the configured tracker or `.scratch/` before coding.
- Missing `poteto-mode` / `diagnosing-bugs`: trace root causes before editing, verify against real tests/builds, and write concise evidence-backed prose.
- Missing `no-comments`: manually audit `git diff` to remove narration/banner comments and fix workaround smells before finishing.
- Missing `impeccable`: review CSS tokens, accessibility, and rendered screenshots manually without claiming detector coverage.
