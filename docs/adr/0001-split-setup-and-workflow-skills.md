# Split Setup Skill and Workflow Skill with a Single Instruction File

We separated project initialization (`setup-dev-workflow`, `disable-model-invocation: true`) from day-to-day execution (`dev-workflow`, model-invoked), and restricted Standing Rules writes to one instruction file (`CLAUDE.md`, falling back to `AGENTS.md` only when `CLAUDE.md` is absent). Splitting keeps setup instructions at zero always-on context load while keeping the workflow pointer small and discoverable; writing a single instruction file prevents dual-file drift across harnesses.

## Considered Options

- **Single combined skill (`/dev-workflow` + `/dev-workflow setup`)**: rejected because setup steps and dependency checklists would inflate the always-loaded skill body on every feature and bug-fix turn.
- **Mirror Standing Rules into both `CLAUDE.md` and `AGENTS.md`**: rejected because duplicating the same section in two files causes silent divergence when projects customize rules over time.

## Consequences

- Running setup requires explicitly invoking `/setup-dev-workflow`; agents cannot trigger project scaffolding autonomously.
- Harnesses that read `AGENTS.md` in a repository that already has `CLAUDE.md` rely on the project's own symlink or pointer rather than duplicated rules.
