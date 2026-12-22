---
name: dev-workflow
description: Personal engineering workflow orchestrating planning, root-cause debugging, UI craft, and mandatory post-dev cleanup. Use when starting a feature, diagnosing a bug, editing UI, or finishing code changes before reporting done.
---

# Dev Workflow

Execute every applicable phase in order. If the current repository lacks `## Workflow Rules` in `CLAUDE.md` / `AGENTS.md`, mention `/setup-dev-workflow` once and proceed.

## Phase 1: Plan & Domain Docs

For non-trivial features, multi-file refactors, or ambiguous requirements:

1. Invoke `grill-with-docs` (`grilling` + `domain-modeling`) to settle every open branch in rounds before editing code.
2. Update `GLOSSARY.md` inline when domain terms crystallize, and add an ADR in `docs/adr/` only when a decision is hard to reverse, surprising without context, and a real trade-off.

Completion criterion: open design decisions are settled with the user and domain docs match the agreed terms.

## Phase 2: Diagnose & Implement

1. For bugs or performance regressions, invoke `diagnosing-bugs` and `principle-fix-root-causes`. Trace each symptom back to the first fault before patching.
2. When integrating a new requirement into an existing design, invoke `principle-redesign-from-first-principles`.
3. Follow `poteto-mode` throughout implementation: name data shapes first, keep diffs minimal, and verify against real artifacts.

Completion criterion: the root cause or requirement is implemented cleanly with tests covering observed behavior.

## Phase 3: Frontend UI Craft (UI Changes Only)

Skip this phase when no UI files changed.

1. Load `impeccable` and read its `reference/craft-floor.md` before editing UI code.
2. Verify rendered views visually (Playwright screenshots or live browser) and inspect the actual images before declaring layout clean.
3. Run `impeccable detect --json --changed` and fix real findings rather than adding broad ignores.

Completion criterion: rendered UI is visually verified with zero console/page errors and zero unaddressed detector warnings.

## Phase 4: Mandatory Quality Gate

Run after every feature or bug fix before reporting completion:

1. Invoke `no-comments` over the diff (`git diff <base> -- <code dirs>`). Inspect its report, keep only valid contract/external-constraint comments, delete narration, and fix accepted `MUST KILL` targets.
2. Re-run the project's full test suite, production build, and any platform checks (such as `cargo check` for Rust/Tauri) after the final edit.
3. Reserve `ponytail-audit` for explicit whole-repo audits before releases or large refactors.

Completion criterion: `no-comments` is resolved and every test/build check passes after the last edit with exact counts recorded.

## Phase 5: Delivery & Communication

1. Reply in Traditional Chinese while keeping technical terms, file paths, symbol names, and domain terms in English.
2. Write short declarative sentences with no long dashes (`—`) or colons as prose connectors. Lead with what changes for the user, attach exact `measured` numbers or label `inferred`, and cite only principle skills read in this session.
3. Include the `no-comments` summary (deletions, restores, `REVIEW` keeps, fixes).
4. Commit and `git push` only when the user requests it or the target project's `CLAUDE.md` explicitly authorizes automatic push.

## Graceful Degradation

When an external skill is unavailable in the current harness, perform its core discipline directly (round-based interview, root-cause tracing, manual diff comment audit, real test/build run), state once which skill was absent, and suggest running `/setup-dev-workflow`.
