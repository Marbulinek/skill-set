# SkillSet / TicketFlow

A personal engineering workflow for **Claude Code and GitHub Copilot**, combining a ticket lifecycle with focused engineering skills.

## TicketFlow

TicketFlow changes the default workflow from "read a request and start coding" to a deliberate sequence:

1. **Understand** – inspect the codebase, clarify expected behavior, scope, and acceptance criteria.
2. **Test specification** – define observable Given / When / Then scenarios before implementation.
3. **Technical specification** – identify affected areas and the smallest suitable approach.
4. **Tests first** – implement focused tests and, where practical, confirm they fail for the expected reason.
5. **Implementation** – make the smallest correct change using relevant engineering skills.
6. **Validation** – run focused tests and applicable broader checks.
7. **Review** – independently review the final diff and fix actionable findings.
8. **Close** – report changes, evidence, test results, and limitations.

**Git remains user-managed.** The agent never automatically stages or commits changes, pushes, changes branches/history, or creates pull requests. It must not add `Co-authored-by:` or other agent co-author attribution. Changes are left unstaged for the user to manage; a specific Git operation is performed only when explicitly requested as an exception.

The workflow is proportional: a trivial fix gets lightweight analysis, not a pile of documents. Persistent ticket artifacts are created only when they add value. TicketFlow is the only lifecycle definition; specialist skills such as Angular Developer supply technical conventions and must not introduce their own phase order.

The default collaboration mode is **Review checkpoints**: review meaningful specifications and decisions without prompting for approval after every routine step. Autonomous and Manual modes are also supported when requested. Optional `state.yaml` tracking records verified phase progress for tickets that need resumability.

## Included skills

| Skill | Purpose |
|---|---|
| `ticketflow` | Orchestrates the ticket lifecycle, test-first workflow, specifications, quality gates, and completion report. |
| `angular-developer` | Angular architecture, Signals, RxJS, forms, testing, and coding conventions. |
| `code-simplicity` | Readability, focused diffs, and avoiding unnecessary complexity. |
| `code-review` | Reviews correctness, regressions, maintainability, and requirement compliance. |
| `safe-refactoring` | Plans behavior-preserving refactors and protects existing behavior. |

TicketFlow coordinates the process; the existing engineering skills remain the source of technology-specific implementation guidance.

## Claude Code

### Install

```bash
claude plugin marketplace add Marbulinek/skill-set
claude plugin install skillSet@skill-set --scope user
```

Restart Claude Code or run `/reload-plugins`.

### Update

```bash
claude plugin marketplace update skill-set
claude plugin update skillSet@skill-set
```

### Uninstall

```bash
claude plugin uninstall skillSet@skill-set --scope user
claude plugin marketplace remove skill-set
```

## GitHub Copilot CLI

### Install

```bash
copilot plugin marketplace add Marbulinek/skill-set
copilot plugin install skillSet@skill-set
```

### Update

```bash
copilot plugin update skillSet
```

### Uninstall

```bash
copilot plugin uninstall skillSet
```

## Ticket artifacts

For tickets where persistent documentation is useful, TicketFlow provides templates under `skills/ticketflow/references/`. The suggested project location is `docs/tickets/<ticket-id>/`, unless the project already has an established convention.

Templates:
- `ticket-brief-template.md`
- `test-specification-template.md`
- `technical-specification-template.md`
- `validation-template.md`

Do not create all artifacts for every task. Keep documentation proportional to complexity.

**Repository:** https://github.com/Marbulinek/skill-set
