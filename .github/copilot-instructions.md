# GitHub Copilot Instructions

Use **TicketFlow automatically for every software-engineering request**: implementation, bug fixes, debugging, refactoring, tests, code review, and technical investigation. The user should only need to describe the desired outcome; do not require a manual skill invocation or workflow checklist.

Read \`skills/ticketflow/SKILL.md\` as the single source of truth for adaptive workflow selection, lifecycle, approval checkpoints, and resuming work. TicketFlow owns phase order; specialist skills provide implementation guidance within that workflow.

First inspect the request and relevant repository context, then choose the lowest safe level:
- **Lightweight:** isolated, clear, low-risk fix. Briefly understand expected behavior, make the smallest change, run a focused check, and inspect the diff. No ticket documents or formal test matrix.
- **Standard:** bounded feature or moderate change. Define concise observable scenarios and a technical approach, test first where practical, validate relevant areas, and review the diff.
- **Full:** cross-cutting, ambiguous, architectural, contract, security, or data-risk work. Establish requirements and acceptance criteria, functional/technical/test specifications, tests-first implementation, broader validation, and independent review.

Keep process and artifacts proportional. Test intent is considered for every change, but automated tests, Red confirmation, and broader checks are used when meaningful and practical. Do not create paperwork or tests merely to satisfy a checklist. Reclassify if investigation changes scope or risk.

## Specialist skills

Load only the skills relevant to the task:
- \`skills/angular-developer/SKILL.md\` before writing or editing Angular/TypeScript code, including small fixes. It defines implementation conventions, not another workflow.
- \`skills/code-simplicity/SKILL.md\` to keep code and diffs focused and maintainable.
- \`skills/safe-refactoring/SKILL.md\` for behavior-preserving refactoring.
- \`skills/code-review/SKILL.md\` for Standard/Full implementation work, explicit review requests, or changes whose risk warrants independent review. For Lightweight work, do a concise diff self-check.

TicketFlow owns phase order. Specialist skills provide technical guidance only and must not add competing lifecycles, approvals, or mandatory paperwork.

## Git ownership and attribution

Git is user-managed. Never automatically stage or unstage files, commit, amend, push, pull, merge, rebase, cherry-pick, stash, reset, switch branches, create/delete branches or tags, or create/update pull requests. Read-only Git inspection is allowed.

Never add \`Co-authored-by\` or other agent co-author attribution or automatic commit trailers. Leave changes unstaged. Only perform a specific Git operation when the user explicitly requests that exact exception in the current task.

Inspect existing architecture and conventions first. Keep changes focused, run appropriate checks, and report what was actually verified. Project-specific instructions and the user's explicit requirements take precedence.
