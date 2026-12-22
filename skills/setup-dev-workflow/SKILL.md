---
name: setup-dev-workflow
description: Configure a project for the personal engineering workflow (dependency check, CLAUDE.md standing rules, Matt Pocock docs, and optional Impeccable setup).
disable-model-invocation: true
---

# Setup Dev Workflow

Configure the target repository once so every subsequent session runs `dev-workflow` consistently. Explore first, skip sections already settled by exploration, and lead every remaining question with a recommended answer the user can accept with `yes`.

## Step 1: Check External Dependencies

Run `scripts/check-deps.sh` from this skill's directory.

- If every skill reports `[OK]`, skip prompting and proceed to Step 2.
- If any skill reports `[MISSING]`, read [`references/dependency-sources.md`](references/dependency-sources.md), list only the missing suites with their install commands, and ask the user whether to install them now (recommended: install missing required suites).
  - On confirmation, run the approved install command(s) and rerun `scripts/check-deps.sh`.
  - If declined or offline, record the missing skills and continue.

Completion criterion: every required dependency is verified `[OK]` or explicitly deferred by the user.

## Step 2: Explore Target Project

Inspect the repository root before asking or editing:

1. Check `CLAUDE.md`, `AGENTS.md`, and whether `## Workflow Rules` already exists.
2. Check `docs/agents/`, `GLOSSARY.md`, and `docs/adr/`.
3. Detect frontend UI presence (`index.html`, `src/**/*.{jsx,tsx,vue,svelte}`, or frontend dependencies in `package.json`).
4. For frontend projects, check `PRODUCT.md`, `DESIGN.md`, and `.impeccable/`.

Completion criterion: the target instruction file, domain-doc state, and frontend status are known from real files.

## Step 3: Merge Standing Rules (Single Source of Truth)

Select one instruction file: `CLAUDE.md` when it exists or neither file exists; `AGENTS.md` only when `AGENTS.md` exists without `CLAUDE.md`.

Read [`references/workflow-rules-snippet.md`](references/workflow-rules-snippet.md) and merge its `## Workflow Rules` section idempotently:

- Replace only an existing `## Workflow Rules` section, or append it at the end while preserving all other sections untouched.
- Set the `Frontend UI` line to `enabled` for frontend repos or `N/A` otherwise.
- Keep `Git Push` manual unless existing project instructions explicitly authorize automatic pushes.

Completion criterion: the single instruction file holds the tight `## Workflow Rules` pointer with zero unrelated edits.

## Step 4: Domain Docs and Issue Tracker

- Skip this step if `docs/agents/` is already configured.
- Otherwise, when `setup-matt-pocock-skills` is installed, ask once whether to run it now (recommended: `yes`) and invoke it on confirmation.
- When `setup-matt-pocock-skills` is missing, defer `GLOSSARY.md` and `docs/adr/` creation until the first term or ADR is needed.

Completion criterion: issue tracker and domain doc conventions are configured or explicitly deferred.

## Step 5: Frontend Design Checks (Frontend Projects Only)

Skip this step for non-frontend repositories or when `PRODUCT.md`, `DESIGN.md`, and `.impeccable/config.json` are already present.

- Ask in one round with recommended answers:
  1. Initialize `PRODUCT.md` / `DESIGN.md` with `impeccable` now (recommended: `yes` when `impeccable` is installed).
  2. Use manual per-change `impeccable detect --json --changed` (`impeccable hooks off`) or enable the harness hook (`impeccable hooks on`) (recommended: manual checks unless the harness supports per-edit hooks).
- Apply hook changes exclusively through the `impeccable hooks` CLI.

Completion criterion: frontend design-check mode is applied or skipped for non-UI repos.

## Step 6: Verify and Report

Confirm all modified files match the user's choices, then report in Traditional Chinese (keeping English technical and domain terms):

- Target instruction file updated (`CLAUDE.md` or `AGENTS.md`)
- Dependency check counts (`installed`, `missing_required`, `missing_optional`)
- Skipped vs configured sections (domain docs, frontend Impeccable)
- Next step (`/grill-with-docs` for planning or `/dev-workflow` for implementation)
