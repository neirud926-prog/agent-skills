# Narrowly Model-Invoked Setup Skill with Precondition Gate

We keep project setup (`setup-dev-workflow`) split from daily execution (`dev-workflow`) and write Standing Rules to a single instruction file (`CLAUDE.md`, falling back to `AGENTS.md`), but we removed `disable-model-invocation: true` from `setup-dev-workflow` and added a precondition gate in `dev-workflow` checking `docs/agents/issue-tracker.md`. In real usage on a new repository, natural-language requests like `"install my skill"` could not reach a user-only setup skill and `dev-workflow` proceeded past `grill-with-docs` without running `setup-matt-pocock-skills`, `to-tickets`, or `implement-spec`. Paying ~25 tokens of context load for a narrow setup trigger makes setup automatic across harnesses while keeping setup steps out of the daily workflow body.

## Considered Options

- **User-only `setup-dev-workflow` (`disable-model-invocation: true`, former ADR-0001)**: we did this, and dropped it, because `dev-workflow` could not invoke it programmatically when `docs/agents/issue-tracker.md` was missing and natural-language `"install my skill"` failed to trigger repo setup.
- **Single combined skill (`/dev-workflow` + setup)**: rejected because inline setup steps and dependency checklists would bloat every implementation turn.
- **Mirror Standing Rules into both `CLAUDE.md` and `AGENTS.md`**: rejected because duplicating the same section causes silent drift.

## Consequences

- `setup-dev-workflow` stays loaded as a one-line context pointer on every turn; its description must stay strictly scoped to setup phrases and missing repo config so it never misfires during normal coding.
- When `setup-dev-workflow` invokes `setup-matt-pocock-skills` on harnesses that block calling `disable-model-invocation: true` skills via the skill tool, it falls back to reading the installed `setup-matt-pocock-skills/SKILL.md` directly.
