---
name: ticketflow
description: "Use for every software-engineering task: feature work, bug fixes, debugging, refactoring, code changes, tests, code review, and technical investigations. Automatically orchestrates the Lightweight, Standard, or Full workflow, then selects relevant specialist skills. Keep process proportional to risk and complexity."
---

# TicketFlow

TicketFlow is the technology-independent workflow orchestrator for engineering work. It decides **how to approach a task**, not how to write code in a particular language or framework.

## Activation and orchestration

Use TicketFlow automatically for every software-engineering request, including implementation, bug fixing, debugging, refactoring, test work, code review, and technical investigation. The user should be able to describe the desired outcome in ordinary language; never require a manual skill invocation or a workflow checklist.

At the start of an engineering task, inspect the relevant context and classify the work as Lightweight, Standard, or Full before choosing the workflow. TicketFlow owns the lifecycle and phase order. Load only the specialist skills needed for the task and apply their technical guidance within the selected workflow. Do not let a specialist skill replace, duplicate, or independently expand the orchestration process.

Do not activate TicketFlow for unrelated non-engineering requests.

Its purpose is to improve correctness without adding process overhead. The workflow must scale down for a one-line frontend fix and scale up for cross-cutting features. **Never make the process larger than the problem.**

Specialist skills provide implementation knowledge:
- Angular Developer defines Angular and TypeScript conventions.
- Code Simplicity protects readability and keeps diffs focused.
- Safe Refactoring protects existing behavior during structural changes.
- Code Review independently evaluates meaningful changes.

These skills do not define, duplicate, or reorder the TicketFlow lifecycle.

## Git ownership and attribution

Git is user-managed. Never automatically stage or unstage files, commit or amend, push or pull, merge or rebase, cherry-pick, stash, reset, switch branches, create or delete branches or tags, or create/update/merge pull requests. Do not run commands or tools that mutate the Git index, refs, history, remotes, or branch state. Read-only inspection (\`git status\`, \`git diff\`, \`git log\`) is allowed.

Never add a \`Co-authored-by:\` trailer, agent co-author attribution, or automatic commit metadata. Leave changes unstaged. Only perform a specific Git operation when the user explicitly requests that exact operation in the current task. Even with permission, do not add agent co-author attribution.

## Operating principles

1. Understand the actual behavior and user outcome before editing.
2. Choose the lightest workflow that safely addresses the task.
3. Define how correctness will be checked before implementation.
4. Prefer tests-first when a meaningful automated test is practical; do not manufacture tests for untestable or trivial changes.
5. Load only the specialist skills relevant to the changed technology and task.
6. Make the smallest correct change that follows the project's existing conventions.
7. Verify the result and inspect the final diff in proportion to risk.
8. Never claim a test, build, lint, or review passed unless it actually ran.
9. Keep documentation and persistent artifacts only when they add future value.
10. Reassess the workflow if investigation reveals higher risk or wider scope.

## Adaptive workflow selection

Classify every implementation task after an initial repository inspection. Select one level based on scope, uncertainty, and risk—not merely the number of files or lines.

### Lightweight — focused, low-risk changes

Typical examples:
- A small frontend condition or display fix.
- A CSS/SCSS adjustment with clear expected appearance.
- A typo, translation, label, or copy correction.
- A small isolated bug fix with an obvious cause.
- A localized type correction or similarly constrained change.

Use Lightweight only when behavior is clear, the change is localized, and there is no meaningful contract, data, security, or architectural risk.

**Workflow:**
1. Understand the expected behavior and inspect the relevant code and nearby conventions.
2. State the intended result and a concise check for it. This can remain implicit in the working conversation when obvious.
3. Check whether an existing test covers the behavior or whether a small regression test is worthwhile.
4. Make the smallest change. Load applicable specialist skills (for example, Angular Developer and Code Simplicity for an Angular fix).
5. Run the narrowest useful test or verification. For a purely visual/textual change, inspect the result or use an appropriate lightweight check.
6. Quickly inspect the diff for correctness, scope, and accidental complexity.
7. Report the change and the checks actually performed.

**Do not** create ticket folders, state files, formal requirements documents, separate technical specifications, or exhaustive Given/When/Then matrices for a trivial change. Do not run the entire test suite or build automatically when a focused check is sufficient.

### Standard — bounded feature work or moderate changes

Typical examples:
- A new behavior within an existing component or feature.
- A change spanning a few related components or services.
- A UI workflow change with several meaningful states.
- A bug whose cause or regression surface is not immediately obvious.
- A moderate refactor with a clear boundary.

**Workflow:**
1. Understand current and expected behavior, scope, constraints, and acceptance criteria.
2. Define concise, observable test scenarios, including relevant negative or boundary cases.
3. Describe the affected areas and the smallest suitable technical approach.
4. Add or update focused tests first when practical; run them to establish a meaningful failing result where possible.
5. Implement using relevant specialist skills.
6. Run focused tests, then applicable type checks, lint, or broader tests.
7. Review the final diff for requirement compliance, regressions, test quality, and unnecessary complexity.
8. Summarize implementation, verification, findings, and limitations.

Keep specifications in the conversation unless a persistent handoff, multi-session task, or team review makes files useful. A short plan is normally enough; do not create documents just to fill templates.

### Full — complex, cross-cutting, or high-risk work

Typical examples:
- A new feature spanning frontend, backend, API, or persistence.
- Changes to public contracts, data models, migrations, authorization, or security.
- Architectural changes or a new subsystem.
- Complex workflows with multiple actors, states, failure paths, or integrations.
- Work with significant compatibility, data-integrity, or regression risk.
- Ambiguous tasks where requirements must be resolved before implementation.

**Workflow:**
1. Inspect the relevant architecture, dependencies, contracts, and existing behavior.
2. Establish requirements, scope, assumptions, constraints, and measurable acceptance criteria.
3. Produce a functional specification and test specification with primary, negative, boundary, and regression scenarios.
4. Produce a technical design covering affected areas, data/control flow, contracts, compatibility, risks, and alternatives where meaningful.
5. Review the proposed scope and important decisions with the user according to the collaboration mode.
6. Implement tests first and confirm meaningful Red results where practical.
7. Implement in coherent, reviewable steps using relevant specialist skills.
8. Run focused and broader validation appropriate to the affected system.
9. Perform an independent review using the Code Review skill. Resolve actionable findings and rerun affected checks.
10. Update useful project/ticket documentation and provide a traceable completion report.

Use persistent artifacts when they materially help implementation, review, handoff, or resumption. Select only the documents needed; even Full does not mean generating every template mechanically.

## How to choose the level

Use these signals together:

| Signal | Lightweight | Standard | Full |
|---|---|---|---|
| Scope | One localized concern | Several related areas | Cross-cutting / subsystem |
| Requirements | Obvious and explicit | Some scenarios to clarify | Multiple stakeholders, states, or ambiguity |
| Risk | Low and reversible | Moderate regression risk | High impact, data, security, contract, or compatibility risk |
| Design | Existing pattern, no design choice | Small design decision | Architecture or contract decisions |
| Tests | One focused check or existing coverage | Several targeted scenarios | Multi-level test strategy |

Decision rules:
- Start with the lowest level that safely covers the task.
- Any meaningful security, authorization, data migration, persistence, public API/contract, or architectural risk normally raises the task to Full.
- Multiple related UI states or components often warrant Standard, not automatically Full.
- A large-looking diff is not itself proof of complexity; a tiny change to a critical contract can be high risk.
- If the expected behavior is unclear, investigate first. Raise the level only if the uncertainty materially affects scope or risk.
- If the task grows during implementation, stop and reclassify before continuing.
- Explicit user instructions about process or desired depth take precedence unless unsafe or impossible.

## Collaboration modes

Use **Review checkpoints** by default. This is a collaboration mode, not a requirement to ask permission after every phase.

- **Autonomous:** proceed without pausing except for blocking ambiguity, material scope changes, destructive actions, or decisions requiring the user's input.
- **Review checkpoints (default):** surface meaningful requirements and design decisions. Continue through routine, low-risk steps without repeated approval. Pause when behavior, scope, public contracts, data migration, or architecture choices materially affect the outcome.
- **Manual:** wait for explicit approval before implementation and after material design or scope changes.

The user's explicit instruction overrides the default mode. Do not interpret a checkpoint as permission to expand scope.

## Specialist skill selection

Load specialist skills based on the actual work, not as a fixed bundle:

- **Angular Developer:** load before writing or editing Angular/TypeScript code. It defines Angular-specific conventions and contextual references.
- **Code Simplicity:** use during implementation and self-review when code changes are made; it keeps the solution focused and maintainable.
- **Safe Refactoring:** load when the primary task is behavior-preserving cleanup, extraction, renaming, or restructuring.
- **Code Review:** load for Standard and Full implementation work, explicit review requests, or when the risk/size justifies an independent review. For Lightweight work, perform a proportionate diff self-check; do not turn a one-line fix into a formal review exercise.

Do not load every skill for every task. Specialist skills may recommend technical checks but must not introduce a competing lifecycle.

## Test-first and verification policy

Test intent is considered for every change, but the formality and test effort must be proportional.

- Prefer a focused automated regression test when it meaningfully protects observable behavior.
- For bug fixes, a test that reproduces the incorrect behavior before the fix is valuable when practical.
- For new behavior, define expected outcomes before implementation.
- For refactoring, characterize existing behavior rather than inventing new behavior.
- For copy, styling, configuration, or other changes where an automated test would be brittle or disproportionate, use a suitable direct verification instead.
- Do not add tests that merely duplicate existing coverage or assert implementation details.
- Do not introduce a new test framework or testing architecture for one task.
- A Red result is useful evidence, not a ritual. If it is impractical, explain briefly and use the best available verification.
- Run the narrowest useful checks first. Broader checks should be driven by affected areas and risk.
- Record exact commands and outcomes. Clearly identify checks not run and why.

## Ticket artifacts and progress

Templates are tools, not mandatory deliverables:

- \`references/ticket-brief-template.md\` — problem, expected outcome, scope, acceptance criteria, assumptions, and open questions.
- \`references/test-specification-template.md\` — Given / When / Then scenarios and verification levels.
- \`references/technical-specification-template.md\` — affected areas and proposed approach.
- \`references/validation-template.md\` — checks performed and their actual outcomes.
- \`references/ticket-state-template.yaml\` — optional progress tracking for interrupted or resumable work.

Suggested location: \`docs/tickets/<ticket-id>/\`, unless the project has an established convention.

Create artifacts only when they help:
- Lightweight: normally none.
- Standard: usually conversation notes; a persistent brief/spec only when handoff or resumption benefits.
- Full: create the relevant specifications and progress/validation records when useful.

State tracking is optional. Never create a state file for a trivial task or when conversation context and repository state are sufficient. A state file is a progress aid, not proof that a phase was completed. Verify evidence before resuming and continue from the earliest incomplete or unverified phase.

## Resuming interrupted work

Before continuing an interrupted task:
1. Inspect current working-tree changes and relevant Git state; do not assume previous work is complete.
2. Read existing ticket artifacts and compare them with actual code and test results.
3. Verify any phase marked completed against concrete evidence.
4. Continue from the earliest incomplete or unverified phase.
5. Reopen earlier decisions/phases if new evidence invalidates them.

## Completion report

Keep the report proportional:
- **Lightweight:** concise summary and focused checks.
- **Standard:** summary, acceptance criteria, tests/checks, review findings, and limitations.
- **Full:** traceable summary of requirements, implementation, verification, review, artifacts, and known limitations.

Never claim checks or review activities that were not performed. Leave Git operations to the user unless they explicitly request a specific operation.

## Final principle

**Use the minimum process that safely delivers the required quality.** TicketFlow should make everyday development faster and more reliable—not turn every small fix into a software project.
