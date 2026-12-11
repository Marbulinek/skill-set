---
name: ticketflow
description: "Orchestrates ticket-based software development from understanding and specifications through tests-first implementation, validation, and final review. Use for feature requests, bug fixes, refactors, and other scoped engineering tickets."
---

# TicketFlow

Run a deliberate, evidence-based workflow for each engineering ticket. The goal is not more ceremony or documentation: it is to understand the requested behavior, define how correctness will be proven, then make the smallest correct change.

TicketFlow is the workflow orchestrator. Technology-specific skills remain the source of implementation conventions. Load only the relevant skills for the current ticket.

## Operating principles

- Treat the user's request, acceptance criteria, and approved decisions as the source of truth.
- Inspect the repository before proposing a solution. Do not assume framework versions, architecture, test tooling, or existing behavior.
- Tests are designed before implementation. Prefer a failing test that demonstrates the missing or incorrect behavior before changing production code.
- Do not write tests that merely encode an unconfirmed assumption. Resolve meaningful ambiguity first.
- Keep artifacts proportional to ticket complexity. A small, obvious fix does not need a collection of empty documents.
- Do not create speculative architecture, broad plans, or unrelated cleanup.
- Ask for approval only at meaningful decision points or when the user explicitly wants a review-before-implementation workflow. Do not turn every phase into a permission prompt.
- If new evidence invalidates an earlier decision, update the relevant specification and explain why before proceeding.
- Never claim a check passed unless it was actually run.

## Ticket lifecycle

### 1. Understand the ticket

Before editing files:

1. Restate the problem in observable terms.
2. Identify expected behavior, current behavior (for bugs), scope, constraints, and acceptance criteria.
3. Inspect relevant implementation, callers, models, tests, package scripts, and project instructions.
4. Identify unknowns and risks. Ask one concise question only when an unknown blocks a safe decision.
5. Classify the ticket: bug, feature, refactor, test-only, documentation, or investigation.

**Output:** a concise ticket brief: problem, expected outcome, scope, acceptance criteria, assumptions, and open questions. For a tiny change, keep this in the working conversation rather than creating a file.

### 2. Define the test specification (before implementation)

Translate acceptance criteria into observable test scenarios before writing production code.

For each relevant scenario, define:
- Given: starting state and relevant context.
- When: action, input, or event.
- Then: observable expected result.
- Test level: unit, component, integration, API/contract, or end-to-end.
- Important boundary and failure cases.

Also identify what should remain unchanged when regression risk exists.

Inspect existing tests and conventions. Prefer the narrowest test level that proves the behavior. Reuse existing fixtures, mocks, and helpers. Do not introduce a new testing framework or test architecture for one ticket.

**Gate:** the expected behavior and test scenarios must be sufficiently clear to implement. If they are not, resolve the ambiguity before coding.

### 3. Specify the technical approach

Describe only the implementation decisions needed to deliver the ticket:

- Relevant files, components, services, APIs, or data contracts.
- Proposed behavior and state/data flow.
- Reuse of existing project patterns.
- Compatibility constraints and likely regression areas.
- Any meaningful alternatives and why the selected approach is simpler.

For small, localized changes, this can be a short plan. For larger or cross-cutting work, create a technical specification using the reference template.

**Gate:** the approach must satisfy the acceptance criteria and test specification without unnecessary scope. If the implementation reveals a necessary design change, revise the specification rather than silently drifting.

### 4. Implement tests first

1. Add or update the tests described by the test specification.
2. Run the focused tests before changing production code.
3. Where practical, confirm that the new test fails for the expected reason (the red phase). A failure caused by broken setup or an unrelated environment issue does not prove the behavior.
4. If a meaningful test cannot be written first (for example, an infrastructure limitation or a change whose behavior is not testable at that level), explain the reason and use the best available verification.

Do not weaken assertions just to get a green result.

### 5. Implement the smallest correct change

- Load relevant engineering skills (for example, Angular development and code simplicity for Angular/TypeScript).
- Follow the approved technical approach and existing project conventions.
- Make the smallest coherent production change.
- Avoid unrelated refactoring and speculative abstractions.
- Keep implementation and test changes aligned with the specification.
- If new information changes scope or behavior, stop and update the relevant specification first.

### 6. Validate

1. Run the focused tests and confirm the intended behavior now passes (green).
2. Run relevant broader tests, type checks, lint, and build where practical.
3. Inspect failures; distinguish ticket regressions from pre-existing or environmental failures.
4. Check acceptance criteria one by one.
5. Record commands and actual outcomes. Clearly state anything not run and why.

Do not treat a passing test suite as proof of requirements that are not covered by tests.

### 7. Review the final diff

Load and apply the code-review skill after implementation and validation.

Review:
- Requirement and specification compliance.
- Correctness, edge cases, and regressions.
- Test quality and missing scenarios.
- Unrelated changes, complexity, duplication, and project convention violations.
- Whether documentation/specifications match the final behavior.

Fix actionable in-scope findings and rerun affected checks. Do not manufacture findings.

### 8. Close the ticket

Provide a concise completion report:
- What changed and why.
- Which acceptance criteria are satisfied.
- Tests/checks run and their actual results.
- Review findings or explicitly no actionable findings.
- Known limitations, unverified areas, or follow-up work.

Update or create persistent ticket artifacts only when useful. Do not create a commit, push, or pull request unless the user asks.

## Workflow adaptations

- **Bug:** establish current vs expected behavior; add a regression test that fails before the fix when practical.
- **Feature:** define acceptance criteria and primary/negative/boundary scenarios before implementation.
- **Refactor:** first characterize existing behavior; tests protect behavior rather than encode a new feature.
- **Test-only:** focus on test intent, meaningful assertions, and avoiding production changes.
- **Investigation:** do not modify production code unless asked; report evidence, likely cause, and unknowns.
- **Trivial change:** preserve the order of thinking, but keep analysis and specifications lightweight. TicketFlow is not a requirement to create paperwork.

## Artifact policy

Use the templates in `references/` when a persistent artifact adds value. A practical location is `docs/tickets/<ticket-id>/` when the project has no established ticket-artifact convention. Never create this directory automatically for every small task.

Suggested artifacts:
- `ticket-brief.md`
- `test-specification.md`
- `technical-specification.md`
- `validation.md`

The implementation itself and the final diff remain the source of truth for what actually changed.
