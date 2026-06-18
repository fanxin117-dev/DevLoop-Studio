# DECISIONS.md

## D001 - Use Python FastAPI for backend

Status: Accepted
Context:
DevLoop Studio needs to scan local project files, run check commands, parse output, and manage local development workflows.
Decision:
Use Python FastAPI as the backend service.
Consequences:

- Local file and command operations are easier to implement.
- Backend logic can be tested with pytest.
- The frontend remains focused on UI.
  
  ## D002 - Use local PostgreSQL
  
  Status: Accepted
  Context:
  The developer already has PostgreSQL installed locally and prefers PostgreSQL as the primary database.
  Decision:
  Use local PostgreSQL instead of SQLite for MVP.
  Consequences:
- More realistic production-like schema and migrations.
- Requires local database setup.
- Tests may need a test database or transaction rollback strategy.
  
  ## D003 - Use uv for backend project management
  
  Status: Accepted
  Context:
  The developer prefers uv for Python virtual environment and dependency management.
  Decision:
  Use uv for backend dependency management and command execution.
  Consequences:
- All backend commands should be run via uv run.
- Dependencies should be added via uv add.
- pyproject.toml and uv.lock are source-controlled.
  
  ## D004 - Use whitelist-based command execution
  
  Status: Accepted
  Context:
  DevLoop Studio will eventually execute local project commands, which is risky.
  Decision:
  MVP command execution must be whitelist-based.
  Consequences:
- Safer default behavior.
- Less flexible at first.
- Arbitrary shell execution can be considered later with explicit warnings and sandboxing.

## D005 - Root check script skips missing app projects during bootstrap

Status: Accepted
Context:
The repository is still in Phase 0 and does not yet contain backend or frontend projects, but the docs require a root verification entrypoint.
Decision:
`scripts/check.ps1` verifies required bootstrap docs and only runs backend/frontend commands when their project files exist.
Consequences:

- The check command is usable before app scaffolding exists.
- Missing docs fail clearly.
- Backend and frontend behavior still need dedicated checks after those projects are created.

## D006 - Keep empty app directories with placeholder files

Status: Accepted
Context:
Phase 0 needs `backend/` and `frontend/` to exist before their frameworks are initialized, and empty directories are easy to lose when the repository is later initialized.
Decision:
Use `.gitkeep` placeholder files in `backend/` and `frontend/` until real project files replace them.
Consequences:

- The intended structure is visible and checkable now.
- The placeholders should be removed only when each directory contains real tracked files.

## D007 - Use Python 3.11 as the backend minimum during bootstrap

Status: Accepted
Context:
The local machine has Python 3.11 available, while requiring Python 3.12 makes uv try to install/manage Python outside the workspace.
Decision:
Set backend `requires-python` to `>=3.11` and disable uv Python downloads in the root check.
Consequences:

- Bootstrap checks run against the local Python runtime.
- The project avoids implicit external downloads during verification.
- The minimum Python version can be raised later only when code requires it.

## D008 - Avoid backend build-system dependency until dependency locking is allowed

Status: Accepted
Context:
Adding a build backend such as `uv-build` makes uv resolve packages from PyPI before the project has approved dependency access.
Decision:
Keep the current backend skeleton free of build-system requirements and run a no-project import smoke test with `PYTHONPATH=src` until a build system is added.
Consequences:

- Local bootstrap checks remain offline.
- The backend is importable as source but not yet a fully locked uv package.
- Completing T002 still requires approved dependency resolution.

## D009 - Define health payload before FastAPI wiring

Status: Accepted
Context:
FastAPI dependency installation is blocked by external package index access, but the health response contract is already known from the roadmap.
Decision:
Define `devloop.health.get_health()` as a dependency-free function returning `{"status": "ok"}` and verify it in the root check.
Consequences:

- The eventual FastAPI `/health` route can reuse the same payload function.
- The route itself remains TODO until FastAPI is available.

## D010 - Keep database credentials out of committed files

Status: Accepted
Context:
Local PostgreSQL settings are needed during bootstrap, but real passwords should not be committed.
Decision:
Commit `backend/.env.example` with non-secret defaults and read real values from ignored `.env` or process environment.
Consequences:

- The configured local database name and user are documented.
- The real password must be supplied outside tracked source files.
- SQLAlchemy wiring remains blocked until dependencies are available.
