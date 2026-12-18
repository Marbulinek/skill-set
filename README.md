# SkillSet

Reusable engineering skills for Claude Code and GitHub Copilot.

SkillSet provides an adaptive engineering workflow and focused skills for Angular, TypeScript, code quality, refactoring, and code review.

## TicketFlow

TicketFlow is the workflow at the core of SkillSet. From a natural-language request, it automatically resolves engineering tasks from simple fixes through complex features:

- **Lightweight:** resolves localized, low-risk changes with focused implementation and verification.
- **Standard:** handles bounded features and moderate changes with clear scenarios, testing, implementation, and review.
- **Full:** resolves complex or high-risk work with requirements, technical planning, comprehensive testing, implementation, and independent review.

TicketFlow selects the appropriate level automatically based on scope, uncertainty, and risk. It adds process only where needed, while specialist skills guide the implementation.

## Skills

### Workflow orchestrator

- **[TicketFlow](skills/ticketflow/SKILL.md)** — automatically classifies every engineering task, chooses the right-sized workflow, and coordinates the relevant specialist skills. It owns the process; it is not an implementation-specific skill.

### Specialist skills

These skills provide focused technical guidance and are selected by TicketFlow according to the task:

- **[Angular Developer](skills/angular-developer/SKILL.md)** — Angular and TypeScript conventions.
- **[Code Simplicity](skills/code-simplicity/SKILL.md)** — keeps implementations focused and maintainable.
- **[Safe Refactoring](skills/safe-refactoring/SKILL.md)** — preserves existing behavior during structural changes.
- **[Code Review](skills/code-review/SKILL.md)** — checks correctness, regressions, test quality, and maintainability.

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
