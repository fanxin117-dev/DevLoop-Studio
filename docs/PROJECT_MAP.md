# PROJECT_MAP.md

## Purpose

DevLoop Studio is a local-first development workflow manager for Codex-driven iterative development.

## Current repository state

- `.git/`: local Git repository metadata
- `AGENTS.md`: repository rules for Codex task execution
- `backend/`: Python backend skeleton with `src/devloop` package layout
- `backend/.env.example`: local PostgreSQL configuration template
- `backend/src/devloop/config.py`: dependency-free settings loader
- `backend/src/devloop/health.py`: dependency-free health payload contract
- `backend/src/devloop/smoke.py`: backend skeleton smoke checks
- `docs/ROADMAP.md`: phased product goals and exit criteria
- `docs/TASKS.md`: task backlog and task selection rules
- `docs/DECISIONS.md`: architecture and workflow decisions
- `docs/TEST_STRATEGY.md`: verification policy
- `frontend/`: frontend placeholder directory; Next.js project not initialized yet
- `scripts/check.ps1`: root verification entrypoint

## Planned structure

- `backend/`: FastAPI backend for project registry, scanning, checks, and iteration logs
- `frontend/`: Next.js frontend for local workflow management UI
- `docs/`: project guidance, task tracking, decisions, and testing strategy
- `scripts/check.ps1`: root verification entrypoint

## Current commands

- `powershell -ExecutionPolicy Bypass -File scripts/check.ps1`

## Known gaps

- `backend/` has a local package skeleton, but FastAPI, SQLAlchemy, async PostgreSQL driver, and `uv.lock` are not created yet.
- `frontend/` exists but Next.js project files are not created yet.
- Real database connection bootstrap and test database strategy are not implemented yet.

## Operational notes

- Documentation is part of the product workflow and must be kept current after each task.
- The next recommended task should always be recorded alongside progress updates.
