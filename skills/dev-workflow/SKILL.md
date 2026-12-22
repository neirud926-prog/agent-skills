---
name: dev-workflow
description: Personal engineering workflow orchestrating project setup, planning, ticketed implementation, root-cause debugging, UI craft, and mandatory post-dev cleanup. Use when starting a feature, diagnosing a bug, editing UI, or finishing code changes before reporting done.
---

# Dev Workflow

Execute every applicable phase in order.

## Precondition Gate

Before Phase 1 or Phase 2 on any git repository, check whether both `docs/agents/issue-tracker.md` and `## Workflow Rules` (in `CLAUDE.md` or `AGENTS.md`) exist:

- If either is missing, invoke `setup-dev-workflow` first so the issue tracker (`setup-matt-pocock-skills`) and standing rules are configured before planning or coding.
- Only bypass this gate when the user explicitly asks to skip repo setup for a one-off quick question or throwaway snippet.

Completion criterion: `docs/agents/issue-tracker.md` and `## Workflow Rules` are present, or explicitly waived by the user.

## Phase 1: Plan, Domain Docs & Ticket Split

For non-trivial features, multi-file refactors, or ambiguous requirements:

1. Invoke `grill-with-docs` (`grilling` + `domain-modeling`) to settle every open branch in rounds before editing code.
2. Update `GLOSSARY.md` inline as domain terms crystallize, and record an ADR in `docs/adr/` only when a decision is hard to reverse, surprising without context, and a real trade-off.
3. Choose the execution track once decisions are confirmed:
   - **Multi-step feature (2+ deliverables/slices or multi-session work)**: run `to-spec` then `to-tickets` to publish numbered issues with blocking edges to the configured tracker, then build via `implement-spec` (parallel frontier) or `implement` per ticket.
   - **Single-slice fix or focused bug**: proceed directly to Phase 2.

Completion criterion: open decisions are settled, domain docs match agreed terms, and multi-step work has numbered tickets before implementation begins.

## Phase 2: Diagnose & Implement

1. For bugs or performance regressions, invoke `diagnosing-bugs` and `principle-fix-root-causes`. Establish a tight reproducing signal and trace each symptom to its first fault before patching.
2. When integrating a new requirement into an existing design, invoke `principle-redesign-from-first-principles`.
3. Follow `poteto-mode` throughout implementation: name data shapes first, keep diffs minimal, and verify against real artifacts.

Completion criterion: the root cause or ticket scope is implemented cleanly with tests covering observed behavior.

## Phase 3: Frontend UI Craft (UI Changes Only)

Skip when no UI files changed.

1. Load `impeccable` and read its `reference/craft-floor.md` before editing UI code.
2. Inspect rendered views visually (screenshots or live browser) before declaring layout clean.
3. Run `impeccable detect --json --changed` and fix real findings directly.

Completion criterion: rendered UI is visually verified with zero console/page errors and zero unaddressed detector warnings.

## Phase 4: Mandatory Quality Gate & Context Hygiene

Run after every feature or bug fix before reporting completion:

1. Isolate independent review work in fresh-context subagents; at long phase boundaries (approaching the smart zone), `/compact` with the next phase's focus or `/clear` disposable context instead of working degraded.
2. Invoke `no-comments` (Comment Sicko) over the code diff (`git diff <base> -- <code dirs>`). Retain only valid contract or external-constraint comments, delete narration, and fix accepted `MUST KILL` targets.
3. Re-run the full test suite, production build, and platform checks (such as `cargo check`) after the last edit.
4. Reserve `ponytail-audit` for explicit whole-repo audits, and run `/retro` when a session hits a surprise or repeated failure that should become a permanent rule or check.

Completion criterion: `no-comments` is resolved and every test/build check passes after the final edit with exact counts recorded.

## Phase 5: Delivery

1. Reply in Traditional Chinese while keeping technical terms, file paths, symbol names, and domain terms in English.
2. Write short declarative sentences without long dashes or colons as prose connectors. Lead with what changes for the user, attach exact `measured` results or label `inferred`, cite only principle skills read this session, and include the `no-comments` summary.
3. Commit and `git push` only when explicitly requested or authorized in the target project's instruction file.

If an external skill is absent in the current harness, perform its core check manually, note the missing skill once, and point to `/setup-dev-workflow` (fallback rules live in `setup-dev-workflow/references/dependency-sources.md`).
