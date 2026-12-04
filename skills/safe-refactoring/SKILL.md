---
name: safe-refactoring
description: Plans and performs behavior-preserving refactoring in existing codebases. Use automatically when simplifying, restructuring, extracting or renaming code, reducing duplication, changing architecture, or cleaning up legacy code without an intended behavior change.
paths:
  - "**/*.ts"
  - "**/*.html"
  - "**/*.scss"
---

# Safe Refactoring

Refactoring changes the internal structure while preserving externally observable behavior. Keep the scope explicit and make changes in small, verifiable steps.

## Before changing code

- Read the relevant implementation and its callers, consumers, tests, and neighboring patterns.
- Identify the behavior and contracts that must remain unchanged, including edge cases and error behavior.
- Check whether existing tests adequately characterize that behavior.
- If behavior is poorly documented or tests are missing, add focused characterization tests when practical before restructuring.
- Separate requested behavior changes from behavior-preserving cleanup. Do not mix them silently.

## During refactoring

- Make the smallest structural change that achieves the stated improvement.
- Preserve public APIs, observable behavior, ordering, timing, side effects, error propagation, and accessibility unless the task explicitly requests a change.
- Avoid broad renames, formatting changes, and unrelated cleanup in the same diff.
- Do not introduce new abstractions merely to make code look cleaner.
- Prefer one conceptual refactoring at a time so failures are easy to locate.
- Reuse existing project patterns rather than introducing a competing architecture.
- Do not delete apparently redundant code until its callers and side effects are understood.

## Verification

- Run focused tests after each meaningful step where feasible.
- Compare behavior before and after, not only whether the code compiles.
- Run relevant lint, type-check, tests, and build checks before finishing.
- Inspect the final diff for unintended changes.
- If a check cannot be run, say so explicitly. Never claim it passed without running it.

## Completion criteria

A refactor is complete only when:

- The intended structural improvement is clear.
- Existing behavior is preserved or explicitly changed according to the requirement.
- Relevant tests pass.
- The diff contains no unrelated cleanup.
- The resulting code is at least as understandable and maintainable as before.
