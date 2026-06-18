# ROADMAP.md

## Product goal

Build DevLoop Studio, a local-first tool that helps developers manage Codex-driven iterative development.

The product should help users:

- register local projects
- scan project structure
- generate Codex workflow docs
- manage development tasks
- run verification checks
- record Codex iterations
- decide the next development step

## Technical direction

- Frontend: Next.js + TypeScript
- Backend: Python + FastAPI
- Database: local PostgreSQL
- Python project manager: uv
- ORM: SQLAlchemy
- Migrations: Alembic

## Non-goals for MVP

- Cloud sync
- Multi-user collaboration
- Authentication
- Plugin marketplace
- Full sandbox execution
- Automatic background agent execution

## Phase 0 - Bootstrap

Goal:
Make the project runnable and establish development discipline.

Exit criteria:

- backend /health endpoint works
- PostgreSQL connection works
- Alembic migration works
- frontend runs
- scripts/check.ps1 exists
- docs/TASKS.md exists
- docs/PROJECT_MAP.md exists

## Phase 1 - Project Registry

Goal:
User can register and view local projects.

Exit criteria:

- create project
- list projects
- view project detail
- persist data in PostgreSQL

## Phase 2 - Project Scanner

Goal:
Scan local repositories and infer metadata.

Exit criteria:

- detect Node projects
- detect Python projects
- detect CMake projects
- save scan result
- display scan result

## Phase 3 - Dev Docs Generator

Goal:
Generate Codex workflow docs for registered projects.

Exit criteria:

- generate AGENTS.md
- generate PROJECT_MAP.md
- generate TASKS.md
- generate TEST_STRATEGY.md
- preview before writing
- avoid unsafe overwrite

## Phase 4 - Check Runner

Goal:
Run verification commands and store results.

Exit criteria:

- run whitelisted check command
- capture stdout/stderr/exit code
- store result
- display history

## Phase 5 - Iteration Log

Goal:
Record Codex development iterations.

Exit criteria:

- create iteration log
- link to task
- record changed files
- record check result
- record next suggestion

## Phase 6 - Task Selector

Goal:
Recommend the next development task.

Exit criteria:

- select next task based on status, phase, priority, and check failures
- show recommendation reason
- allow accept/skip
