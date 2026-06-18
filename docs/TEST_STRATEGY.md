# TEST_STRATEGY.md

## Goal

Each Codex iteration should end with the narrowest relevant verification that proves the changed behavior or clearly reports what is still missing.

## Root verification entrypoint

Primary command:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/check.ps1
```

## Current validation policy

- If only docs change, verify file presence, internal consistency, and referenced command paths.
- If backend code changes, run the narrowest backend test command first, then the root check when available.
- If frontend code changes, run the narrowest frontend build or test command first, then the root check when available.
- If database or migration code changes, verify migration and connection behavior against a local non-production database.

## Expected future checks

- Backend: `uv run pytest`
- Backend app import smoke test: `uv run python -c "import devloop"`
- Migrations: `uv run alembic upgrade head`
- Frontend: `npm run build`

## Constraints

- Do not rely on production data, production credentials, or external services unless explicitly configured for local development.
- Prefer deterministic checks that can run repeatedly on a local machine.
- When a referenced check script does not exist yet, document that gap and recommend the next task required to enable verification.
