# SkillSet

A personal engineering skills collection for **Claude Code and GitHub Copilot**, focused on readable, maintainable, production-quality software.

SkillSet combines an adaptive engineering workflow with focused specialist skills. Describe the problem in natural language; TicketFlow chooses an appropriate process, while relevant engineering skills guide the implementation.

The goal is practical engineering support—not more ceremony, generated paperwork, or unnecessarily large code changes.

## Skills

Each skill has one clear responsibility and can be used independently where appropriate.

| Skill | Responsibility |
|---|---|
| [TicketFlow](skills/ticketflow/SKILL.md) | Technology-independent workflow orchestrator. Classifies work as Lightweight, Standard, or Full and coordinates understanding, test intent, implementation, validation, and review. |
| [Angular Developer](skills/angular-developer/SKILL.md) | Angular and TypeScript implementation conventions: architecture, Signals, RxJS, components, state management, API communication, error handling, and testing. Includes contextual references for templates/styling, mocking/tests, and i18n/linting. |
| [Code Simplicity](skills/code-simplicity/SKILL.md) | Keeps implementations readable and focused. Helps avoid overengineering, unnecessary abstractions, excessive helper methods, and unrelated changes. |
| [Code Review](skills/code-review/SKILL.md) | Independently reviews meaningful changes for correctness, regressions, requirement compliance, test quality, maintainability, and unnecessary complexity. |
| [Safe Refactoring](skills/safe-refactoring/SKILL.md) | Guides behavior-preserving refactors through characterization, small structural changes, and verification of existing behavior. |

## How the skills work together

The skills are complementary layers, not competing workflows:

- **TicketFlow — how to approach the task.** It assesses scope, uncertainty, and risk, then selects the minimum safe process.
- **Angular Developer — how to write Angular code.** It provides framework and language conventions inside the selected workflow.
- **Code Simplicity — how to keep the solution maintainable.** It guides implementation toward focused, readable changes.
- **Safe Refactoring — how to preserve behavior during restructuring.** It applies only when the task is a behavior-preserving refactor.
- **Code Review — how to independently assess the result.** It is used for Standard/Full work, explicit review requests, and changes whose risk warrants it.

For Angular work, Angular Developer is loaded before editing code even for a small fix. This does not mean a small fix needs a full TicketFlow process. Specialist skills never introduce their own lifecycle, extra approvals, or paperwork.

## Adaptive TicketFlow

TicketFlow is used for engineering implementation, debugging, feature work, bug fixes, and refactoring. It always considers expected behavior and verification, but the process scales with the task.

### Lightweight — focused, low-risk changes

Examples:
- Fixing a condition in an Angular component.
- Correcting a small CSS/SCSS issue.
- Updating a label or translation.
- Fixing an isolated bug with an obvious cause.

Approach:
1. Understand the expected behavior and inspect the relevant code.
2. Identify the smallest useful check; use existing test coverage or add a focused test when worthwhile.
3. Implement the smallest correct change using relevant specialist skills.
4. Run a focused test or direct verification.
5. Inspect the diff briefly and report the result.

No formal specification, ticket folder, state file, or exhaustive test matrix.

### Standard — bounded feature work

Examples:
- Adding behavior to an existing feature.
- Changing a workflow across a few related components.
- Fixing a bug with a moderate regression surface.

Approach:
1. Establish current/expected behavior and acceptance criteria.
2. Define concise test scenarios and a small technical approach.
3. Write/update focused tests first where practical.
4. Implement using relevant specialist skills.
5. Run focused and applicable broader checks.
6. Review the diff and report findings.

Keep planning in the conversation unless persistent documentation helps with handoff or resumption.

### Full — complex or high-risk work

Examples:
- Cross-layer features involving frontend, backend, API, or persistence.
- Changes to public contracts, migrations, authorization, or security.
- Architectural changes or complex multi-state workflows.

Approach:
1. Establish requirements, scope, assumptions, constraints, and acceptance criteria.
2. Define functional behavior and test scenarios, including negative, boundary, and regression cases.
3. Prepare a technical design covering affected areas, data/control flow, contracts, compatibility, and risks.
4. Review meaningful decisions at the appropriate collaboration checkpoints.
5. Implement tests first where practical, then the smallest coherent solution.
6. Run focused and broader validation.
7. Perform an independent Code Review and address actionable findings.
8. Record useful artifacts and provide a traceable completion report.

### Classification rules

Choose the lowest level that safely covers the work. Scope, uncertainty, and risk matter more than line count.

- A localized, clear, reversible change is usually Lightweight.
- Several related components or meaningful UI states are usually Standard.
- Security, authorization, data migration, persistence, public API/contract, or architectural risk normally requires Full.
- A tiny change to a critical contract can still be Full.
- Reclassify if investigation reveals wider scope or higher risk.

## Test-first without test ceremony

Test intent is considered for every change. Automated tests and a meaningful Red result are preferred when they protect observable behavior and are practical. For trivial copy, styling, or changes where an automated test would be brittle or disproportionate, use a suitable direct check instead.

Run focused checks first. Broader test suites, type checks, lint, and builds should be selected based on the affected areas and risk. Never claim a check passed unless it was actually run.

## Ticket artifacts and progress

Templates are available under [skills/ticketflow/references](skills/ticketflow/references/):

- \`ticket-brief-template.md\` — problem, expected outcome, scope, acceptance criteria, assumptions, and open questions.
- \`test-specification-template.md\` — Given / When / Then scenarios and verification levels.
- \`technical-specification-template.md\` — affected areas and proposed technical approach.
- \`validation-template.md\` — checks performed and their actual outcomes.
- \`ticket-state-template.yaml\` — optional progress tracking for interrupted or resumable work.

Artifacts are optional and should exist only when they add value. Lightweight tasks normally need none. Standard tasks usually need only conversation notes. Full tasks may benefit from persistent specifications and validation records. A suggested location is \`docs/tickets/<ticket-id>/\`, unless the project has an established convention.

## Collaboration modes

- **Review checkpoints (default):** surface meaningful requirements and design decisions without asking for approval at every routine step.
- **Autonomous:** proceed without pausing except for blocking ambiguity, material scope changes, destructive actions, or decisions requiring user input.
- **Manual:** wait for explicit approval before implementation and after material design or scope changes.

The user's explicit instructions take precedence.

## Git ownership

**Git remains user-managed.** Agents must not automatically stage or unstage files, commit, amend, push or pull, merge, rebase, cherry-pick, stash, reset, switch branches, rewrite history, or create/delete branches or tags, or create/update pull requests. Never add \`Co-authored-by\` or other agent co-author attribution. Changes are left unstaged. A specific Git operation is allowed only when the user explicitly requests that exact operation in the current task.

## Installation and maintenance

SkillSet is distributed as a plugin marketplace. Choose the instructions for your coding agent.

### Claude Code

#### Install

\`\`\`bash
claude plugin marketplace add Marbulinek/skill-set
claude plugin install skillSet@skill-set --scope user
\`\`\`

Restart Claude Code or run \`/reload-plugins\`.

#### Update

\`\`\`bash
claude plugin marketplace update skill-set
claude plugin update skillSet@skill-set
\`\`\`

#### Uninstall

\`\`\`bash
claude plugin uninstall skillSet@skill-set --scope user
claude plugin marketplace remove skill-set
\`\`\`

### GitHub Copilot CLI

#### Install

\`\`\`bash
copilot plugin marketplace add Marbulinek/skill-set
copilot plugin install skillSet@skill-set
\`\`\`

#### Update

\`\`\`bash
copilot plugin update skillSet
\`\`\`

#### Uninstall

\`\`\`bash
copilot plugin uninstall skillSet
\`\`\`

## Repository

[Marbulinek/skill-set](https://github.com/Marbulinek/skill-set)
