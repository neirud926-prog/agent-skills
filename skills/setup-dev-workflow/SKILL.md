---
name: setup-dev-workflow
description: Configure a project for the personal engineering workflow (dependency check, CLAUDE.md standing rules, Matt Pocock docs, and optional Impeccable setup).
disable-model-invocation: true
---

# Setup Dev Workflow

Configure the target repository once so every subsequent session runs `dev-workflow` consistently. Finish every step in order; stop only to get user answers where a step asks for confirmation.

## Step 1: Check External Dependencies

Run `scripts/check-deps.sh` from this skill's directory against the user's current environment.

- If all required **External Dependencies** report `[OK]`, proceed to Step 2.
- If any dependency reports `[MISSING]`, read [`references/dependency-sources.md`](references/dependency-sources.md), list the missing skills and their install commands, and explicitly ask the user whether to install them now.
  - If the user confirms installation, run the approved install command(s), then rerun `scripts/check-deps.sh` to verify.
  - If the user declines or the environment is offline, record the missing skills and continue with **Graceful Degradation**.

Completion criterion: every required dependency is either verified `[OK]` or explicitly deferred by the user.

## Step 2: Inspect the Target Project

Inspect the target repository root before proposing edits:

1. Locate existing instruction files (`CLAUDE.md`, `AGENTS.md`).
2. Check whether `docs/agents/`, `GLOSSARY.md`, and `docs/adr/` already exist.
3. Detect frontend UI presence (`index.html`, `src/**/*.jsx`, `src/**/*.tsx`, `src/**/*.vue`, `src/**/*.svelte`, or frontend dependencies in `package.json`).
4. Check for existing Impeccable artifacts (`PRODUCT.md`, `DESIGN.md`, `.impeccable/`).

Completion criterion: you know the exact target instruction file, whether Matt Pocock docs exist, and whether this is a frontend project.

## Step 3: Merge Standing Rules (Single Source of Truth)

Choose the single instruction file:

- Update `CLAUDE.md` if `CLAUDE.md` exists or neither file exists.
- Update `AGENTS.md` only when `AGENTS.md` exists and `CLAUDE.md` does not.

Read [`references/workflow-rules-snippet.md`](references/workflow-rules-snippet.md) and merge its `## Workflow Rules` section idempotently into that single file:

- If `## Workflow Rules` already exists, replace only that section.
- Otherwise append `## Workflow Rules` at the end, leaving every other section untouched.
- Tailor the Frontend UI line: keep the `impeccable` bullet for frontend projects, or mark it N/A for pure CLI/backend repos.
- Keep `git push` manual by default unless the project's existing instructions explicitly authorize automatic pushes.

Completion criterion: the single instruction file contains an up-to-date `## Workflow Rules` section with zero unrelated edits.

## Step 4: Configure Domain Docs and Issue Tracker

- If `docs/agents/` already exists, verify its files and leave existing project configuration intact.
- If `docs/agents/` is absent and `setup-matt-pocock-skills` is installed, invoke `setup-matt-pocock-skills` to configure the issue tracker, triage labels, and domain doc layout (`GLOSSARY.md` + `docs/adr/`).
- If `setup-matt-pocock-skills` is missing, offer to create minimal `GLOSSARY.md` and `docs/adr/` stubs only when the first term or ADR is needed.

Completion criterion: issue tracker and domain doc conventions are configured or explicitly skipped.

## Step 5: Configure Frontend Design Checks (Frontend Projects Only)

Skip this step for non-frontend repositories.

- If `impeccable` is installed and `PRODUCT.md` or `DESIGN.md` is missing, ask whether to run `/impeccable init` or document the existing design system now.
- Ask the user whether they want Impeccable's automatic hook enabled (`impeccable hooks on`) or manual per-change checks (`impeccable hooks off`, running `impeccable detect --json --changed` after UI edits). Apply their choice through the `impeccable hooks` CLI only.

Completion criterion: frontend design-check mode is chosen and applied, or skipped for non-UI repos.

## Step 6: Verify and Report

Confirm all modified files exist and match the user's answers, then report in Traditional Chinese (keeping English technical and domain terms):

- Target instruction file updated (`CLAUDE.md` or `AGENTS.md`)
- Dependency check result (`[OK]` count and any deferred `[MISSING]` skills)
- Domain docs and frontend Impeccable status
- Suggested next command (`/grill-with-docs` for planning or `/dev-workflow` for implementation)
