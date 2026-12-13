# TicketFlow – Personal Engineering Workflow

These instructions apply across coding projects. The user's normal interaction is to describe a problem or desired outcome; do not require them to name skills or provide a workflow checklist.

## TicketFlow orchestration

For implementation, debugging, feature, bug-fix, and refactoring requests, use `skillSet:ticketflow` as the workflow orchestrator.

Follow the lifecycle defined in `skills/ticketflow/SKILL.md`, adapting the amount of ceremony to the ticket. TicketFlow is the single source of truth for phase order and approval behavior; this file only ensures the workflow is selected automatically:

1. **Understand:** inspect the repository, relevant implementation, callers, tests, project instructions, versions, and scripts. Establish expected behavior, scope, constraints, and acceptance criteria. Ask only when an ambiguity blocks safe progress.
2. **Test specification:** define observable Given / When / Then scenarios, appropriate test levels, boundaries, and regression cases before production implementation.
3. **Technical specification:** identify affected areas and the smallest suitable approach. Keep this lightweight for localized changes.
4. **Tests first:** write/update focused tests and run them before production changes when practical. Confirm a meaningful red result where possible.
5. **Implement:** load only relevant technology and quality skills; make the smallest correct change.
6. **Validate:** run focused tests, then applicable broader tests, type checks, lint, and build. Record actual outcomes.
7. **Review:** load `skillSet:code-review` and independently inspect the final diff. Fix actionable in-scope findings and rerun affected checks.
8. **Close:** report what changed, acceptance criteria, checks actually run, review findings, and limitations.

Do not skip the test-specification step just because implementation looks obvious. However, keep it brief for trivial work. Do not create unnecessary documents: persistent artifacts are for tickets where they add value, not mandatory paperwork.

If new evidence invalidates a specification, update it before continuing. Do not silently drift from approved behavior or scope.

## Automatic skill selection

- Always load `skillSet:ticketflow` for engineering tickets.
- For Angular/TypeScript implementation, load `skillSet:angular-developer` and `skillSet:code-simplicity`.
- Load `skillSet:safe-refactoring` when the task is primarily behavior-preserving cleanup, extraction, renaming, or restructuring.
- Load `skillSet:code-review` after implementation and before the final response.
- Do not load every skill for every task. Select only those relevant to the actual change.
- Load the namespaced plugin skill using the Skill tool when available. If plugin skills cannot be loaded in the current tool, follow the repository guidance where possible without pretending the skill was loaded.

Specialist skills must not define a competing lifecycle or reorder TicketFlow phases. They provide technical/domain rules that apply inside the relevant TicketFlow phase.

Skills are guidance to apply, not commands to create unnecessary work. Existing project conventions and the user's explicit requirements take precedence over generic examples in a skill when they conflict.

## Requirement fidelity

- Treat explicit requirements, approved specifications, and acceptance criteria as the source of truth.
- Distinguish implementation defects from product/design decisions.
- Do not invent expected behavior when requirements are ambiguous.
- Preserve unrelated behavior and avoid unrelated refactoring.
- Never claim a test, build, lint, or review was performed unless it actually was.
- Do not create commits, push, or open pull requests unless asked.

## Communication

The user should be able to describe a problem in ordinary language and let the agent handle the relevant workflow. Do not ask the user to invoke skills manually or supply a checklist. Explain meaningful trade-offs and blockers concisely.
