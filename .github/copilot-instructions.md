# GitHub Copilot Instructions

Use **TicketFlow** for engineering tickets. Git is user-managed: never automatically stage, commit, amend, push, pull, merge, rebase, cherry-pick, stash, reset, switch branches, create/delete branches or tags, or create/update pull requests. Read-only Git inspection is allowed. Never add `Co-authored-by:` or other agent co-author attribution. Leave changes unstaged; only perform a specific Git operation when the user explicitly requests that exact exception in the current task. Read and follow `skills/ticketflow/SKILL.md` as the single source of truth for lifecycle order, approval checkpoints, and resuming work. Specialist skills provide technical conventions only; they must not introduce a competing workflow.

For each ticket, adapt this lifecycle to its complexity:

1. Understand the request, inspect the repository, and establish acceptance criteria.
2. Define test scenarios (Given / When / Then) before production implementation.
3. Specify the smallest suitable technical approach.
4. Implement focused tests first and confirm a meaningful failing result where practical.
5. Implement the smallest correct change using relevant engineering skills.
6. Run focused tests and applicable broader validation.
7. Review the final diff independently.
8. Report changes, actual checks, findings, and limitations.

Use Review checkpoints by default: surface meaningful specification and design decisions without asking for approval at every routine step. Respect explicit Autonomous or Manual instructions from the user. Keep specifications and artifacts proportional. Do not create paperwork for trivial changes, but do not skip test design. Use templates under `skills/ticketflow/references/` when persistent ticket documentation adds value.

Load the relevant skill files when they apply:
- `skills/angular-developer/SKILL.md` for Angular/TypeScript implementation.
- `skills/code-simplicity/SKILL.md` for focused, readable changes.
- `skills/safe-refactoring/SKILL.md` for behavior-preserving refactors.
- `skills/code-review/SKILL.md` for final diff review.

Inspect existing architecture and conventions first. Keep changes focused, add meaningful tests, run appropriate checks, and report what was actually run. Project-specific instructions and the user's explicit requirements take precedence.
