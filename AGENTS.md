# AGENTS.md

## Language

- Always respond in 简体中文.
- Be direct, terse, and implementation-focused.
- Do not give high-level fluff. Prefer concrete code, commands, diffs, and check results.

## Project working mode

You are not a one-shot coding assistant.
You are acting as a senior developer maintaining this repository.

For every task:

1. Inspect the current repo state before editing.
2. Read these files if they exist:
   - docs/PROJECT_MAP.md
   - docs/ROADMAP.md
   - docs/TASKS.md
   - docs/DECISIONS.md
   - docs/TEST_STRATEGY.md
3. Decide the next useful step based on:
   - failing tests
   - incomplete roadmap items
   - highest user value
   - lowest risky change
   - smallest coherent diff
4. Implement one small vertical slice at a time.
5. Run the relevant checks.
6. Fix failures.
7. Update docs/TASKS.md and docs/DECISIONS.md when behavior or direction changes.
8. After each task, promptly update the relevant docs to reflect the current state, and explicitly state the next recommended task, goal, or milestone.
9. Summarize:
   - what changed
   - why this was the next step
   - tests/checks run
   - remaining risks
   - next recommended step

## Scope control

- Prefer minimal, targeted changes.
- Do not rewrite unrelated code.
- Do not introduce new production dependencies unless clearly justified.
- Do not change public APIs without documenting the impact.
- Do not guess business rules. If a business rule is unclear, add a TODO or assumption in docs/DECISIONS.md.

## Security / privacy

- Do not expose real company code, credentials, logs, customer data, account data, production reports, or real message payloads.
- Use mock data or anonymized examples.

## Verification

After code changes, run:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/check.ps1
```
