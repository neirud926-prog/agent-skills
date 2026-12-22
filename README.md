# agent-skills

Personal Agent Skills repository for `neirud926-prog` (private). Packaged in the standard `skills/<name>/SKILL.md` format for Antigravity, Claude Code, Cursor, and Codex.

> **For agents installing this repo**: right after cloning or installing `agent-skills`, immediately run `skills/setup-dev-workflow/SKILL.md` on the user's current repository (which automatically runs `setup-matt-pocock-skills` and merges `## Workflow Rules`).

## Included Skills

| Skill | Invocation | Purpose |
|---|---|---|
| [`setup-dev-workflow`](skills/setup-dev-workflow/SKILL.md) | Model-invoked (narrow trigger: `"install my skill"`, `"setup my workflow"`, `/setup-dev-workflow`, or precondition gate) | Run once per repository: checks external skill dependencies (asks before installing missing ones), merges `## Workflow Rules` into `CLAUDE.md` (or `AGENTS.md`), auto-runs `setup-matt-pocock-skills`, and guides optional Impeccable setup. |
| [`dev-workflow`](skills/dev-workflow/SKILL.md) | Model-invoked (`/dev-workflow`) | Enforces the setup precondition gate, then orchestrates `grill-with-docs` → `to-spec` / `to-tickets` / `implement-spec` (for multi-step features) or `diagnosing-bugs` / `poteto-mode` → conditional `impeccable` UI checks → mandatory `no-comments` + test/build verification. |

## Install on a New Machine

Because this repository is **private**, authenticate with GitHub (`gh auth login` or SSH key) first:

```bash
# Via skills CLI (works across Antigravity / Claude Code / Cursor / Codex)
npx skills add https://github.com/neirud926-prog/agent-skills

# Or clone and symlink into your harness skill folder
git clone https://github.com/neirud926-prog/agent-skills.git ~/agent-skills
ln -s ~/agent-skills/skills/setup-dev-workflow ~/.gemini/skills/setup-dev-workflow
ln -s ~/agent-skills/skills/dev-workflow       ~/.gemini/skills/dev-workflow
```

For Claude Code, replace `~/.gemini/skills/` with `~/.claude/skills/`; for Codex/generic agents, use `~/.agents/skills/` or `~/.codex/skills/`.

## Usage in Any Repository

1. Say `"install my skill"` or run `/setup-dev-workflow` once in the target repository.
2. Confirm whether to install any `[MISSING]` external skill suites and accept the `setup-matt-pocock-skills` defaults (`yes`).
3. Work normally — `dev-workflow` enforces the precondition gate, splits multi-step features into numbered tickets (`to-spec` → `to-tickets` → `implement-spec`), and runs `no-comments` + tests before reporting done.

## Verification Scripts

```bash
bash skills/setup-dev-workflow/scripts/check-deps.sh
bash skills/setup-dev-workflow/scripts/test-check-deps.sh
```
