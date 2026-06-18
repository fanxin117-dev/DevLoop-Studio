## Selection rules

Codex should choose the next task using this priority:

1. Fix failing checks.
2. Complete current IN_PROGRESS task.
3. Complete current phase exit criteria.
4. Pick the smallest task that creates user-visible value.
5. Add tests for recently changed behavior.
6. Refactor only when it directly reduces risk.
7. After each completed task, update the relevant docs and record the next recommended task or milestone.

## Current phase

Phase 0 - Bootstrap

## Backlog

### T001 - Initialize repository structure

Status: DONE

Goal:
Create the base repository structure for frontend, backend, docs, and scripts.

Acceptance:

- frontend/ exists
- backend/ exists
- docs/ exists
- scripts/ exists
- AGENTS.md exists

Validation:

- repository structure is visible
- no unrelated files are changed

Result:

- Completed on 2026-06-18.
- Created `backend/` and `frontend/` placeholder directories.
- Root check now verifies required bootstrap directories and docs.

### T002 - Initialize backend uv project

Status: BLOCKED

Goal:
Create a Python backend project managed by uv.

Acceptance:

- backend/pyproject.toml exists
- backend uses src/devloop package layout
- FastAPI dependency is added
- uv.lock exists

Validation:

- uv run python -c "import devloop" works

Blocked:

- Adding FastAPI and generating a dependency lock requires external package index access.
- Stop condition applies: external system dependency.

### T002A - Create backend package skeleton without external dependencies

Status: DONE

Goal:
Create the minimal local Python package layout before adding third-party dependencies.

Acceptance:

- backend/pyproject.toml exists
- backend uses src/devloop package layout
- importing devloop does not require third-party dependencies

Validation:

- powershell -ExecutionPolicy Bypass -File scripts/check.ps1

Result:

- Completed on 2026-06-18.
- Created `backend/pyproject.toml` and `backend/src/devloop/__init__.py`.
- Updated root check to fail on native command errors and keep uv cache inside the workspace.
- Set backend minimum Python to 3.11 and disabled uv Python downloads in root checks.
- Root check uses a no-project import smoke test until `uv.lock` exists, avoiding external build dependencies.
- Removed the temporary no-dependency `uv.lock` because full dependency locking is still blocked.

### T003 - Create FastAPI health endpoint

Status: TODO

Goal:
Create a minimal FastAPI app with /health endpoint.

Acceptance:

- GET /health returns {"status": "ok"}
- app entry is src/devloop/main.py
- minimal test exists

Validation:

- uv run pytest passes

### T003A - Create backend health payload contract without FastAPI

Status: DONE

Goal:
Define the health response payload before wiring it to FastAPI.

Acceptance:

- `backend/src/devloop/health.py` exists
- `get_health()` returns `{"status": "ok"}`
- root check verifies the health payload without third-party dependencies

Validation:

- powershell -ExecutionPolicy Bypass -File scripts/check.ps1

Result:

- Completed on 2026-06-18.
- Added `devloop.health.get_health()` and included it in the backend skeleton smoke test.

### T004 - Configure PostgreSQL connection

Status: BLOCKED

Goal:
Configure database settings and async SQLAlchemy engine.

Acceptance:

- DATABASE_URL is read from .env
- database.py exposes async engine/session
- connection can be tested

Validation:

- uv run pytest passes

Blocked:

- Async SQLAlchemy engine/session requires adding SQLAlchemy and async PostgreSQL driver dependencies.
- Real connection testing requires a reachable local PostgreSQL instance.

### T004A - Define PostgreSQL settings loader

Status: DONE

Goal:
Add dependency-free database configuration parsing before wiring SQLAlchemy.

Acceptance:

- `.env` values can be loaded without third-party dependencies
- database URL can be assembled for local PostgreSQL
- root check verifies the configured local database name and user
- real password is not committed to source control

Validation:

- powershell -ExecutionPolicy Bypass -File scripts/check.ps1

Result:

- Completed on 2026-06-18.
- Added `backend/.env.example` using database `knowledge` and user `fxyan`.
- Added `devloop.config.get_database_settings()`.
- Added `devloop.smoke` so root checks cover health and database configuration contracts.

### T011 - Sync project map after backend config bootstrap

Status: DONE

Goal:
Keep `docs/PROJECT_MAP.md` aligned with the current backend skeleton.

Acceptance:

- backend package skeleton is documented
- database settings template is documented
- remaining backend dependency gaps are documented

Validation:

- powershell -ExecutionPolicy Bypass -File scripts/check.ps1

Result:

- Completed on 2026-06-18.
- Updated `docs/PROJECT_MAP.md` for `devloop.config`, `devloop.health`, and `devloop.smoke`.

### T012 - Remove obsolete backend placeholder

Status: DONE

Goal:
Remove bootstrap-only placeholder files after real backend files exist.

Acceptance:

- `backend/.gitkeep` is removed
- backend still has tracked source/config files
- root check still passes

Validation:

- powershell -ExecutionPolicy Bypass -File scripts/check.ps1

Result:

- Completed on 2026-06-18.
- Removed `backend/.gitkeep` after adding real backend files.

### T005 - Configure Alembic

Status: TODO

Goal:
Add Alembic migration setup.

Acceptance:

- alembic.ini exists
- alembic/env.py is configured
- initial migration can be created

Validation:

- uv run alembic upgrade head works

### T006 - Initialize frontend

Status: TODO

Goal:
Create frontend Next.js app.

Acceptance:

- frontend app runs
- basic home page exists
- API base URL config exists

Validation:

- frontend build passes

### T007 - Create root check script

Status: DONE

Goal:
Create scripts/check.ps1 to verify backend and frontend.

Acceptance:

- checks required bootstrap docs
- runs backend import smoke test when backend/pyproject.toml exists
- runs frontend build when frontend/package.json exists
- fails clearly on errors

Validation:

- powershell -ExecutionPolicy Bypass -File scripts/check.ps1

Result:

- Completed on 2026-06-18.
- Backend and frontend checks currently skip because those projects are not bootstrapped yet.

### Next recommended task

Resolve T002 external dependency approval, then add FastAPI and generate uv.lock.

Reason:
The backend package skeleton is now local and importable. Completing T002 requires dependency resolution through uv.

### T008 - Create project map

Status: DONE

Goal:
Inspect current repo and create docs/PROJECT_MAP.md.

Acceptance:

- tech stack documented
- main directories documented
- build/test commands documented
- risks and unknowns documented

Validation:

- powershell -ExecutionPolicy Bypass -File scripts/check.ps1

Result:

- Completed on 2026-06-18.
- `docs/PROJECT_MAP.md` documents current structure, planned stack, commands, and bootstrap gaps.

### T009 - Initialize local Git repository

Status: DONE

Goal:
Enable normal maintenance workflow with `git status` and `git diff`.

Acceptance:

- `.git/` exists
- `git status --short` runs from the repository root
- `docs/PROJECT_MAP.md` no longer lists missing Git initialization as a known gap

Validation:

- powershell -ExecutionPolicy Bypass -File scripts/check.ps1

Result:

- Completed on 2026-06-18.
- Initialized the repository with `git init`.
- Configured the workspace as a Git safe directory so `git status` can run under the current user.

### T010 - Ignore generated local Python and uv artifacts

Status: DONE

Goal:
Keep Git status focused on source files during bootstrap.

Acceptance:

- `.uv-cache/` is ignored
- virtual environments are ignored
- Python bytecode is ignored
- `git status --short` does not list generated uv or Python cache files

Validation:

- powershell -ExecutionPolicy Bypass -File scripts/check.ps1

Result:

- Completed on 2026-06-18.
- Updated `.gitignore` for `.venv/`, `backend/.venv/`, `__pycache__/`, and `*.pyc`.
