# SkillSet

A personal engineering skills collection for **Claude Code and GitHub Copilot**, focused on readable, maintainable, production-quality software.

SkillSet combines focused engineering guidance with an optional ticket lifecycle workflow. Its skills can be used independently; when a task benefits from a structured process, **TicketFlow** coordinates the work from understanding the request through tests, implementation, validation, and review.

The goal is practical engineering support—not more ceremony, generated paperwork, or unnecessarily large code changes.

## Skills

Each skill has a focused responsibility and can be loaded when relevant.

| Skill | Purpose |
|---|---|
| [Angular Developer](skills/angular-developer/SKILL.md) | Angular and TypeScript development conventions: architecture, Signals, RxJS, components, state management, API communication, error handling, and testing. Includes contextual references for templates and styling, mocking and tests, and i18n/linting. |
| [Code Simplicity](skills/code-simplicity/SKILL.md) | Keeps implementations readable and focused. Helps avoid overengineering, unnecessary abstractions, excessive helper methods, and unrelated changes. |
| [Code Review](skills/code-review/SKILL.md) | Independently reviews changes for correctness, regressions, requirement compliance, test quality, maintainability, and unnecessary complexity. Reports actionable findings rather than subjective preferences. |
| [Safe Refactoring](skills/safe-refactoring/SKILL.md) | Guides behavior-preserving refactors through characterization, small structural changes, and verification of existing behavior. |
| [TicketFlow](skills/ticketflow/SKILL.md) | Optional workflow orchestrator for ticket-based work. Defines the lifecycle, test-first approach, collaboration checkpoints, validation, and completion report. |

### How the skills work together

Skills are complementary, not competing workflows:

- **TicketFlow** owns the order of work when a ticket workflow is appropriate.
- **Angular Developer** provides framework- and language-specific implementation conventions.
- **Code Simplicity** keeps the solution and diff focused.
- **Safe Refactoring** protects existing behavior when restructuring code.
- **Code Review** independently checks the final changes.

You can use a specialist skill without running the full TicketFlow lifecycle. For example, a focused code review or a small Angular question does not require creating ticket documents.

## TicketFlow workflow

TicketFlow is an optional, structured way to handle feature requests, bug fixes, refactors, and other engineering tickets. It changes the default approach from immediately editing code to first understanding what must be true and how that behavior will be verified.

### Lifecycle

1. **Understand** – inspect the repository, current behavior, expected outcome, scope, constraints, and acceptance criteria. Resolve blocking ambiguities.
2. **Test specification** – define observable Given / When / Then scenarios, relevant test levels, boundary cases, and behavior that must remain unchanged.
3. **Technical approach** – identify affected files and contracts, describe the intended data/control flow, and choose the smallest solution that fits existing project conventions.
4. **Tests first** – add or update focused tests and, where practical, run them before production changes to confirm they fail for the expected reason (Red).
5. **Implementation** – load relevant specialist skills and make the smallest correct change.
6. **Validation** – run focused tests, then relevant broader checks such as type checks, lint, and build. Record actual results and anything not run.
7. **Review** – inspect the final diff independently, check requirement compliance and regressions, and fix actionable findings.
8. **Close** – summarize what changed, acceptance criteria, verification results, review findings, and known limitations.

The order is consistent, but the amount of work is proportional to the ticket. A trivial change can use a short analysis and focused test; it does not need a set of documentation files. Investigation tasks do not modify production code unless requested, and refactoring tasks protect existing behavior rather than inventing new behavior.

### Collaboration modes

- **Review checkpoints (default)** – share specifications and meaningful decisions at important points. Routine, low-risk steps do not require repeated approval.
- **Autonomous** – proceed through the workflow without pausing, except for blocking ambiguity, material scope changes, destructive actions, or decisions that require the user's input.
- **Manual** – wait for explicit approval before implementation and after material design or scope changes.

The user's explicit instructions take precedence over the default mode.

### Ticket artifacts and progress

When persistent documentation is useful, TicketFlow provides templates in [skills/ticketflow/references](skills/ticketflow/references/):

- `ticket-brief-template.md` – problem, expected outcome, scope, acceptance criteria, assumptions, and open questions.
- `test-specification-template.md` – Given / When / Then scenarios and verification levels.
- `technical-specification-template.md` – affected areas and the proposed technical approach.
- `validation-template.md` – checks performed and their actual outcomes.
- `ticket-state-template.yaml` – optional progress tracking for interrupted or resumable work.

A suggested location for ticket-specific documents is `docs/tickets/<ticket-id>/`, unless the project already has an established convention. Do not create every artifact for every task. Conversation context and repository state are often enough.

### Git ownership

**Git remains user-managed.** Agents must not automatically stage or unstage files, commit, amend, push or pull, switch branches, rewrite history, or create or update pull requests. They must not add `Co-authored-by:` or other agent co-author attribution. Changes are left unstaged for the user to manage. A specific Git operation is allowed only when the user explicitly requests that exact operation.

## Installation and maintenance

SkillSet is distributed as a plugin marketplace. Choose the instructions for your coding agent.

### Claude Code

#### Install

```bash
claude plugin marketplace add Marbulinek/skill-set
claude plugin install skillSet@skill-set --scope user
```

Restart Claude Code or run `/reload-plugins`.

#### Update

```bash
claude plugin marketplace update skill-set
claude plugin update skillSet@skill-set
```

#### Uninstall

```bash
claude plugin uninstall skillSet@skill-set --scope user
claude plugin marketplace remove skill-set
```

### GitHub Copilot CLI

#### Install

```bash
copilot plugin marketplace add Marbulinek/skill-set
copilot plugin install skillSet@skill-set
```

#### Update

```bash
copilot plugin update skillSet
```

#### Uninstall

```bash
copilot plugin uninstall skillSet
```

## Repository

[Marbulinek/skill-set](https://github.com/Marbulinek/skill-set)
