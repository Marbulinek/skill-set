# SkillSet

A personal Claude Code and GitHub Copilot plugin marketplace containing engineering skills for readable, maintainable, production-quality Angular and TypeScript code.

The intended workflow is simple: **describe the problem in natural language and let Claude Code or GitHub Copilot choose and apply the relevant engineering guidance.** You should not need to invoke skills manually for normal implementation tasks.

## Included plugin

The marketplace contains one plugin: `skillSet`.

| Skill | Purpose |
|---|---|
| `angular-developer` | Angular and TypeScript implementation guidance, including architecture, Signals, RxJS, forms, templates, SCSS, testing and project conventions. |
| `code-simplicity` | Readability, focused changes, pragmatic design and avoiding unnecessary abstractions or overengineering. |
| `code-review` | Review of the final diff for correctness, requirement compliance, regressions and maintainability. |
| `safe-refactoring` | A behavior-preserving workflow for refactoring, cleanup, extraction, renaming and structural changes. |

## Requirements

- Claude Code with plugin and marketplace support.
- GitHub Copilot in a supported IDE, the Copilot app, or Copilot CLI for Copilot integration.
- Git installed and able to access the GitHub repository.
- Python 3 for the plugin's `SessionStart` hook, which loads the bundled `AGENTS.md` instructions.

## Install from GitHub (WSL/Linux)

The repository is a Claude Code plugin marketplace. You do not need to download the ZIP, clone the repository manually, or run an installation script.

1. Open your WSL/Linux terminal.
2. Make sure Claude Code is installed and available:

   ```bash
   claude --version
   ```

3. Register this GitHub repository as a marketplace:

   ```bash
   claude plugin marketplace add Marbulinek/skill-set
   ```

4. Install the plugin for your user account so it is available in every project:

   ```bash
   claude plugin install skillSet@skill-set --scope user
   ```

5. Start or restart Claude Code. If Claude Code is already running, run `/reload-plugins`.

The plugin is installed and managed by Claude Code. Marketplace-installed plugins are stored in Claude Code's plugin directories, not in `~/.claude/skills/`.

## Verify the installation

In your WSL/Linux shell:

```bash
claude plugin list
claude plugin details skillSet
```

Inside Claude Code:

1. Run `/plugin` and open the **Installed** tab. Confirm that `skillSet` is enabled at user scope.
2. Run `/skills` and confirm that these namespaced skills are available:

   ```text
   skillSet:angular-developer
   skillSet:code-simplicity
   skillSet:code-review
   skillSet:safe-refactoring
   ```

Plugin-provided skills are managed by the plugin and appear as locked by the plugin. They can also be invoked manually when needed:

```text
/skillSet:angular-developer
/skillSet:code-simplicity
/skillSet:code-review
/skillSet:safe-refactoring
```

## GitHub Copilot

### Copilot in an IDE, the Copilot app, or cloud agent

The repository includes project skills in `.github/skills/` and repository-wide guidance in `.github/copilot-instructions.md`. Copilot discovers these automatically when you open the repository in a supported client; no plugin installation is needed for these surfaces.

### Copilot CLI plugin

The plugin installation is also available for Copilot CLI. It requires Git and Python 3 (`python3`), as above.

```bash
copilot plugin marketplace add Marbulinek/skill-set
copilot plugin install skillSet@skill-set
copilot plugin list
```

Copilot CLI uses its own manifest (`plugin.json`) and hook file (`hooks/copilot-hooks.json`). Skills are mirrored at `.github/skills/` for repository-level Copilot discovery and `plugins/skillSet/skills/` for plugin installation; keep both copies in sync when changing a skill. Copilot does not document the `skillSet:` namespace, so plugin-provided skills may appear as `code-review`, `angular-developer`, and so on.

Update with `copilot plugin update skillSet`; remove with `copilot plugin uninstall skillSet`.

## How to use it

Open an Angular project in Claude Code or GitHub Copilot and describe the task normally. For example:

```text
Add the ability to deactivate a user. Ask for confirmation, call the existing API, and update the users list after a successful response.
```

You do not need to mention `skillSet` or invoke any skill manually.

At session start, the plugin's `SessionStart` hook injects the bundled `AGENTS.md` into Claude's or Copilot CLI's context. It instructs the agent to:

1. Inspect the repository, framework versions, architecture and existing conventions.
2. Apply `angular-developer` and `code-simplicity` to Angular/TypeScript implementation work.
3. Apply `safe-refactoring` when the task is primarily a behavior-preserving refactor.
4. Apply `code-review` to the actual final diff before reporting completion.
5. Add or update focused tests and run relevant checks when practical.
6. Report what changed and which checks were actually run.

Skill selection is model-driven: Claude Code and Copilot see skill descriptions and workflow instructions, then load relevant skills. This is designed to make normal usage automatic, but it is not a hard guarantee that every skill will be loaded on every turn. The workflow does not replace project-specific instructions, tests, linting, CI or human review for high-risk changes.

## Update

Third-party marketplace auto-updates are off by default. To update manually, run:

```bash
claude plugin marketplace update skill-set
claude plugin update skillSet@skill-set
```

You can also open `/plugin`, select the **Marketplaces** tab, choose `skill-set`, and enable auto-update.

## Uninstall

Uninstall the plugin:

```bash
claude plugin uninstall skillSet@skill-set --scope user
```

Optionally remove the marketplace registration too:

```bash
claude plugin marketplace remove skill-set
```

## Repository layout

```text
.claude-plugin/
└── marketplace.json

.github/
├── copilot-instructions.md
└── skills/
    ├── angular-developer/
    ├── code-simplicity/
    ├── code-review/
    └── safe-refactoring/

plugins/
└── skillSet/
    ├── .claude-plugin/
    │   └── plugin.json
    ├── plugin.json              # GitHub Copilot CLI manifest
    ├── hooks/
    │   ├── hooks.json
    │   ├── copilot-hooks.json
    │   └── load-agents-instructions.py
    ├── skills/
    │   ├── angular-developer/SKILL.md
    │   ├── code-simplicity/SKILL.md
    │   ├── code-review/SKILL.md
    │   └── safe-refactoring/SKILL.md
    └── AGENTS.md

README.md
```

## Validate before publishing changes

From the repository root, run:

```bash
claude plugin validate .
claude plugin validate ./plugins/skillSet
```

Then test the marketplace installation on a machine or Claude Code profile where the plugin is not already installed.
