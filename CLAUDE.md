# agent-skills

Personal skills repository (`neirud926-prog/agent-skills`, private) packaged in the standard Agent Skills layout (`skills/<name>/SKILL.md`).

## Structure

- `skills/setup-dev-workflow/` — user-invoked **Setup Skill** (`scripts/check-deps.sh`, `references/workflow-rules-snippet.md`, `references/dependency-sources.md`).
- `skills/dev-workflow/` — model-invoked **Workflow Skill**.
- `GLOSSARY.md` and `docs/adr/` — domain vocabulary and architecture decisions for this repository.

## Conventions

- Follow `writing-for-agents` and `SKILL-MECHANICS.md` when editing any `SKILL.md` or reference doc.
- Keep `scripts/check-deps.sh` read-only with zero side effects; ask the user before running any external skill installer.
- Never commit secrets, internal UNC/NAS paths, or machine-local harness settings.

## Workflow Rules

Follow `dev-workflow` across planning, debugging, UI updates, and delivery.

- **Language**: Communicate in Traditional Chinese while keeping technical terms, file paths, symbol names, and domain terms in English.
- **Planning & Domain Docs**: Run `grill-with-docs` before non-trivial features or architectural changes; keep `GLOSSARY.md` and `docs/adr/` current.
- **Root-Cause Rigor**: Apply `diagnosing-bugs` + `principle-fix-root-causes` for bugs/performance issues and `principle-redesign-from-first-principles` for new design requirements, following `poteto-mode` (evidence-backed claims, short declarative sentences, real verification).
- **Frontend UI**: N/A for this repository (pure Agent Skills and shell scripts).
- **Mandatory Quality Gate**: After developing new features or fixes, run `no-comments` over the diff and verify shell scripts (`bash -n` and live execution) before reporting done.
- **Git Push Policy**: Commit and push only when explicitly requested.
