---
name: setup-dev-workflow
description: Configure a repository for the personal engineering workflow (dependency check, CLAUDE.md standing rules, setup-matt-pocock-skills, and optional Impeccable setup). Use when the user says "install my skill", "setup my workflow", "/setup-dev-workflow", or when dev-workflow detects a repo missing docs/agents/issue-tracker.md or ## Workflow Rules.
---

# Setup Dev Workflow

Configure the target repository once so every subsequent session runs `dev-workflow` with numbered tickets and standing rules. Explore first, skip sections already settled by exploration, and batch remaining confirmations into one concise round where `yes` accepts the recommended defaults.

## Step 1: Check External Dependencies

Run `scripts/check-deps.sh` from this skill's directory.

- If every skill reports `[OK]`, skip prompting and proceed to Step 2.
- If any skill reports `[MISSING]`, read [`references/dependency-sources.md`](references/dependency-sources.md), list only the missing suites with their install commands, and ask the user whether to install them now (recommended: install missing required suites).
  - On confirmation, run the approved install command(s) and rerun `scripts/check-deps.sh`.
  - If declined or offline, record the missing skills and continue.

Completion criterion: every required dependency is verified `[OK]` or explicitly deferred by the user.

## Step 2: Explore Target Project

Inspect the repository root before asking or editing:

1. Check `git remote -v`, `CLAUDE.md`, `AGENTS.md`, and whether `## Workflow Rules` already exists.
2. Check `docs/agents/issue-tracker.md`, `docs/agents/triage-labels.md`, `docs/agents/domain.md`, `GLOSSARY.md`, and `docs/adr/`.
3. Detect frontend UI presence (`index.html`, `src/**/*.{jsx,tsx,vue,svelte}`, or frontend dependencies in `package.json`).
4. For frontend projects, check `PRODUCT.md`, `DESIGN.md`, and `.impeccable/`.

Completion criterion: the target instruction file, issue-tracker state, domain-doc state, and frontend status are known from real files.

## Step 3: Merge Standing Rules (Single Source of Truth)

Select one instruction file: `CLAUDE.md` when it exists or neither file exists; `AGENTS.md` only when `AGENTS.md` exists without `CLAUDE.md`.

Read [`references/workflow-rules-snippet.md`](references/workflow-rules-snippet.md) and merge its `## Workflow Rules` section idempotently:

- Replace only an existing `## Workflow Rules` section, or append it at the end while preserving all other sections untouched.
- Set the `Frontend UI` line to `enabled` for frontend repos or `N/A` otherwise.
- Keep `Git Push` manual unless existing project instructions explicitly authorize automatic pushes.

Completion criterion: the single instruction file holds the tight `## Workflow Rules` pointer with zero unrelated edits.

## Step 4: Auto-Run Matt Pocock Repo Setup (`setup-matt-pocock-skills`)

Skip this step only when `docs/agents/issue-tracker.md` already exists and matches the repo's current remote.

Otherwise, run `setup-matt-pocock-skills` automatically in this same pass without asking a separate "should I run setup-matt-pocock-skills?" question:

1. Invoke `setup-matt-pocock-skills` via the skill tool. If the current harness blocks calling a `disable-model-invocation: true` skill programmatically, locate and read the installed `setup-matt-pocock-skills/SKILL.md` directly and follow its steps verbatim.
2. Propose the standard defaults in one confirmable prompt: GitHub Issues when a GitHub remote exists (or local `.scratch/` otherwise), the 5 default triage labels (`needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`), and single-context `GLOSSARY.md` + `docs/adr/`.
3. If `setup-matt-pocock-skills` is not installed, defer `GLOSSARY.md` and `docs/adr/` creation until the first term or ADR is needed and note that `to-tickets` requires `docs/agents/issue-tracker.md`.

Completion criterion: `docs/agents/issue-tracker.md`, `docs/agents/domain.md`, and (when `triage` is installed) `docs/agents/triage-labels.md` + tracker labels exist, or the user explicitly deferred tracker setup.

## Step 5: Frontend Design Checks (Frontend Projects Only)

Skip this step for non-frontend repositories or when `PRODUCT.md`, `DESIGN.md`, and `.impeccable/config.json` are already present.

- Include in the same confirmation round with recommended answers:
  1. Initialize `PRODUCT.md` / `DESIGN.md` with `impeccable` now (recommended: `yes` when `impeccable` is installed).
  2. Use manual per-change `impeccable detect --json --changed` (`impeccable hooks off`) or enable the harness hook (`impeccable hooks on`) (recommended: manual checks unless the harness supports per-edit hooks).
- Apply hook changes exclusively through the `impeccable hooks` CLI.

Completion criterion: frontend design-check mode is applied or skipped for non-UI repos.

## Step 6: Verify and Report

Confirm all modified files exist and match the user's choices, then report in Traditional Chinese (keeping English technical and domain terms):

- Target instruction file updated (`CLAUDE.md` or `AGENTS.md`)
- Dependency check counts (`installed`, `missing_required`, `missing_optional`)
- `setup-matt-pocock-skills` result (issue tracker, labels, domain docs) and frontend Impeccable status
- Next step (`/grill-with-docs` for planning, followed by `to-spec` / `to-tickets` / `implement-spec` for multi-step features)
