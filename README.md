# SkillSet

A personal collection of engineering skills for **Claude Code and GitHub Copilot**, focused on writing clean, readable, maintainable, production-quality Angular and TypeScript code.

## What does it do?

SkillSet helps AI coding agents produce better code by following consistent engineering standards.

It includes four skills:

| Skill | Purpose |
|---|---|
| `angular-developer` | Angular architecture, Signals, RxJS, forms, testing and coding conventions. |
| `code-simplicity` | Readability, simple implementations and avoiding unnecessary complexity. |
| `code-review` | Reviewing changes for bugs, regressions and maintainability. |
| `safe-refactoring` | Refactoring code while preserving existing behavior. |

The skills are automatically available to the agent. You describe what you want to implement, and the agent uses the relevant engineering guidance.

---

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

---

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

---

## Remove an individual skill

If you want to stop using a particular skill, you can remove its directory from the plugin's `skills/` folder.

For example, to remove `safe-refactoring`, delete:

```text
skills/safe-refactoring/
```

The change applies to both Claude Code and GitHub Copilot because they share the same skill files.

If you maintain a fork, commit and push the change to your repository, then update the plugin installation.

---

**Repository:** https://github.com/Marbulinek/skill-set
