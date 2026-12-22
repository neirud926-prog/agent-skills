# agent-skills

Personal skills repository (`neirud926-prog/agent-skills`, private) packaged in the standard Agent Skills layout (`skills/<name>/SKILL.md`).

## Structure

- `skills/setup-dev-workflow/` — narrowly model-invoked **Setup Skill** (`scripts/check-deps.sh`, `scripts/test-check-deps.sh`, `references/workflow-rules-snippet.md`, `references/dependency-sources.md`).
- `skills/dev-workflow/` — model-invoked **Workflow Skill** with setup precondition gate and ticketed implementation flow.
- `GLOSSARY.md` and `docs/adr/` — domain vocabulary and architecture decisions for this repository.

## Conventions

- Follow `writing-for-agents` and `SKILL-MECHANICS.md` when editing any `SKILL.md` or reference doc.
- Keep `scripts/check-deps.sh` read-only with zero side effects; ask the user before running any external skill installer.
- Verify script edits with `bash skills/setup-dev-workflow/scripts/test-check-deps.sh`.
- Never commit secrets, internal UNC/NAS paths, or machine-local harness settings.

## Workflow Rules

Run `dev-workflow` across planning, root-cause debugging, UI edits, and post-dev cleanup (`no-comments` + real verification).

- **Language**: Traditional Chinese prose; keep technical terms, paths, symbols, and domain terms in English.
- **Frontend UI**: N/A (Agent Skills and shell scripts only).
- **Git Push**: manual only unless explicitly requested.
