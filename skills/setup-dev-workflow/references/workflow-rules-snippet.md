# Standing Rules Snippet

Merge the block below into the project's single instruction file (`CLAUDE.md`, or `AGENTS.md` when only `AGENTS.md` exists). Replace an existing `## Workflow Rules` section in place; preserve all other sections untouched.

```markdown
## Workflow Rules

Follow `dev-workflow` across planning, debugging, UI updates, and delivery.

- **Language**: Communicate in Traditional Chinese while keeping technical terms, file paths, symbol names, and domain terms in English.
- **Planning & Domain Docs**: Run `grill-with-docs` before non-trivial features or architectural changes; keep `GLOSSARY.md` and `docs/adr/` current.
- **Root-Cause Rigor**: Apply `diagnosing-bugs` + `principle-fix-root-causes` for bugs/performance issues and `principle-redesign-from-first-principles` for new design requirements, following `poteto-mode` (evidence-backed claims, short declarative sentences, real verification).
- **Frontend UI** *(frontend projects)*: Follow `impeccable` craft checks, inspect rendered UI visually, and run `impeccable detect --json --changed` after UI edits.
- **Mandatory Quality Gate**: After developing new features or fixes, run `no-comments` over the diff and execute the project's test and build checks before reporting done. Use `ponytail-audit` for periodic whole-repo audits when requested.
- **Git Push Policy**: Commit and push only when explicitly requested or authorized elsewhere in this file.
```
