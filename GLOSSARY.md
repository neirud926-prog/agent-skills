# Agent Skills

Personal collection of reusable agent skills and setup automation for consistent engineering workflows across projects and harnesses.

## Language

**Setup Skill**:
A user-invoked skill (`setup-dev-workflow`) run once per repository to check **External Dependencies**, merge **Standing Rules**, and initialize project workflow docs.
_Avoid_: Init script, bootstrap wizard, project installer

**Workflow Skill**:
A model-invoked orchestrator skill (`dev-workflow`) that sequences planning, root-cause diagnosis, conditional UI craft, and the **Quality Gate** during active development.
_Avoid_: Meta-skill, master prompt, dev playbook

**Standing Rules**:
The `## Workflow Rules` section merged into a repository's single instruction file (`CLAUDE.md` or `AGENTS.md`) by the **Setup Skill** so every session follows the **Workflow Skill**.
_Avoid_: System rules, boilerplate block, project prompts

**Quality Gate**:
The mandatory post-development pass (`no-comments` plus real test and build verification) that must pass before any feature or fix is reported done.
_Avoid_: Final check, polish step, cleanup pass

**External Dependency**:
An upstream skill suite installed outside this repository (`mattpocock/skills`, `backnotprop/pstack`, `pbakaus/impeccable`, `DietrichGebert/ponytail`) that the **Setup Skill** checks and the **Workflow Skill** orchestrates.
_Avoid_: Plugin, prerequisite, third-party tool
