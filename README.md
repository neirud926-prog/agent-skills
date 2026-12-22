# agent-skills

Personal Agent Skills repository for `neirud926-prog` (private). Packaged in the standard `skills/<name>/SKILL.md` format for Antigravity, Claude Code, Cursor, and Codex.

## Included Skills

| Skill | Invocation | Purpose |
|---|---|---|
| [`setup-dev-workflow`](skills/setup-dev-workflow/SKILL.md) | User-invoked (`/setup-dev-workflow`) | Run once per repository: checks external skill dependencies (asks before installing missing ones), merges `## Workflow Rules` into `CLAUDE.md` (or `AGENTS.md`), and guides Matt Pocock docs + optional Impeccable setup. |
| [`dev-workflow`](skills/dev-workflow/SKILL.md) | Model-invoked (`/dev-workflow`) | Orchestrates the full engineering cycle: `grill-with-docs` → `diagnosing-bugs` / `poteto-mode` + core principles → conditional `impeccable` UI checks → mandatory `no-comments` + test/build verification. |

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

1. Run `/setup-dev-workflow` once in the target repository.
2. Confirm whether to install any `[MISSING]` external skill suites reported by `scripts/check-deps.sh`.
3. Work normally — `dev-workflow` and `CLAUDE.md`'s `## Workflow Rules` keep planning, root-cause rigor, UI checks, and post-dev `no-comments` active.

## Standalone Dependency Check

```bash
bash skills/setup-dev-workflow/scripts/check-deps.sh
```
