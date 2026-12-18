# SkillSet – Adaptive Engineering Workflow

These instructions apply across coding projects. The user's normal interaction is to describe a problem or desired outcome; do not require them to name skills or provide a workflow checklist.

## Workflow selection

For every software-engineering request—including implementation, debugging, feature work, bug fixes, refactoring, tests, code review, and technical investigation—automatically use \`skillSet:ticketflow\` as the workflow orchestrator. Do not wait for the user to name the skill or explicitly request a workflow. The user describes the outcome; the agent selects and runs the appropriate process.

Read \`skills/ticketflow/SKILL.md\` as the single source of truth for workflow selection, lifecycle, collaboration modes, and proportionality. First inspect enough of the repository to understand the task, then classify it as:

- **Lightweight:** isolated, clear, low-risk change. Keep analysis and verification focused; no ticket paperwork.
- **Standard:** bounded feature or moderate change. Define concise scenarios and approach; formal documents only when useful.
- **Full:** cross-cutting, ambiguous, architectural, contract, security, or data-risk work. Use explicit requirements, technical design, test strategy, and independent review.

Start at the lowest safe level and reclassify if investigation changes the risk or scope. The workflow must never be larger than the problem.

## Automatic specialist skill selection

- Always load \`skillSet:ticketflow\` first for software-engineering work, before selecting implementation or review steps. It owns task classification, lifecycle, and phase order.
- Before writing or editing Angular/TypeScript code, load \`skillSet:angular-developer\`, including for small fixes. It provides technical conventions, not extra workflow phases or paperwork.
- Use \`skillSet:code-simplicity\` to keep implementation and diffs readable, focused, and free of unnecessary complexity.
- Load \`skillSet:safe-refactoring\` when the task is primarily behavior-preserving cleanup, extraction, renaming, or restructuring.
- Load \`skillSet:code-review\` for Standard and Full implementation work, explicit review requests, or changes whose risk warrants an independent review. For Lightweight work, perform a concise diff self-check instead of a heavyweight review.
- Load only skills relevant to the actual task. Specialist skills must not define a competing lifecycle or force unrelated checks.

Use the namespaced plugin skill through the Skill tool when available. If plugin skills cannot be loaded in the current tool, follow repository guidance where possible without pretending the skill was loaded.

## Requirement and quality rules

- Treat explicit requirements, approved specifications, and acceptance criteria as the source of truth.
- Inspect existing architecture, callers, tests, versions, scripts, and project instructions before making assumptions.
- Preserve existing behavior unless a change is requested.
- Define how correctness will be checked before implementation. Prefer focused tests-first when meaningful and practical; do not manufacture tests for trivial copy, styling, or changes better verified directly.
- Make the smallest correct change and avoid unrelated refactoring.
- Keep specifications and persistent artifacts proportional. Never create ticket documents or state files merely to satisfy a process checklist.
- Ask only when a genuine ambiguity blocks safe progress or a material decision requires user input.
- Never claim tests, builds, lint, or reviews were performed unless they actually were.
- If new evidence invalidates an earlier decision, update it before proceeding.

## Git ownership and attribution

Git operations are owned by the user. Never automatically stage or unstage files, create commits, amend commits, push, pull, merge, rebase, cherry-pick, stash, reset, switch branches, create/delete branches or tags, or open/update/merge pull requests.

Do not run commands or tools that mutate the Git index, refs, commit history, remotes, or branch state. Read-only inspection such as \`git status\`, \`git diff\`, and \`git log\` is allowed.

Never add a \`Co-authored-by:\` trailer, any other agent co-author attribution, or automatic commit trailers. Leave changes unstaged and let the user manage Git. Only perform a specific Git operation when the user explicitly requests that exact operation as an exception in the current task. Even then, never add agent co-author attribution.

## Communication

The user should be able to describe a problem in ordinary language and let the agent choose the appropriate workflow and skills. Do not ask the user to invoke skills manually or supply a checklist. Explain meaningful trade-offs and blockers concisely.
