# Personal Angular SkillSet

A personal Claude Code plugin for delivering readable, maintainable, production-quality Angular and TypeScript code.

The intended workflow is simple: **describe the problem in natural language and let Claude Code choose and apply the relevant engineering guidance.** You should not need to invoke skills manually for normal implementation tasks.

## Included skills

| Skill | Purpose |
|---|---|
| `angular-developer` | Angular and TypeScript implementation guidance, including architecture, Signals, RxJS, forms, templates, SCSS, testing and project conventions. |
| `code-simplicity` | Readability, focused changes, pragmatic design and avoiding unnecessary abstractions or overengineering. |
| `code-review` | Independent review of the final diff for correctness, requirement compliance, regressions and maintainability. |
| `safe-refactoring` | A behavior-preserving workflow for refactoring, cleanup, extraction, renaming and structural changes. |

## Requirements

- Claude Code **v2.1.157 or later** (skills-directory plugin support).
- Bash (for example, WSL on Windows or Linux).
- Python 3 (used by the SessionStart hook to load `AGENTS.md`).

## Installation in WSL/Linux

1. Download and extract this repository, or clone it.
2. Open a WSL/Linux terminal.
3. Change to the extracted repository directory (the directory containing `install-skills.sh`).
4. Run:

   ```bash
   chmod +x install-skills.sh
   ./install-skills.sh
   ```

The installer will:

- Install the complete Claude Code plugin to `~/.claude/skills/skillSet/`.
- Back up and remove the previous standalone copies of these four skills to prevent duplicate, unnamespaced entries.
- Back up an existing `skillSet` plugin before replacing it.
- Remove only the old SkillSet-managed block from `~/AGENTS.md`, preserving unrelated content. The plugin now loads its bundled `AGENTS.md` through a `SessionStart` hook.
- Store backups in `~/.claude/skillset-backups/`.

The resulting structure is:

```text
~/.claude/skills/skillSet/
├── .claude-plugin/
│   └── plugin.json
├── hooks/
│   ├── hooks.json
│   └── load-agents-instructions.py
├── skills/
│   ├── angular-developer/SKILL.md
│   ├── code-simplicity/SKILL.md
│   ├── code-review/SKILL.md
│   └── safe-refactoring/SKILL.md
└── AGENTS.md
```

Restart Claude Code after installation. The plugin is discovered automatically from the personal skills directory; no marketplace registration is required.

## Verify the installation

In Claude Code:

1. Run `/plugin` and open the **Installed** tab. You should see `skillSet` as a plugin.
2. Run `/skills` and check that the four plugin skills are listed.
3. The skills are namespaced by the plugin name and can be invoked manually as:

   ```text
   /skillSet:angular-developer
   /skillSet:code-simplicity
   /skillSet:code-review
   /skillSet:safe-refactoring
   ```

Plugin-provided skills are managed by the plugin and appear as locked by the plugin in the skill manager. The plugin ID is `skillSet@skills-dir`.

## How to use it

Open any Angular project in Claude Code and describe the task normally. For example:

```text
Add the ability to deactivate a user. Ask for confirmation, call the existing API, and update the users list after a successful response.
```

You do not need to mention `skillSet` or invoke any skill manually.

At session start, the plugin injects the bundled `AGENTS.md` into Claude's context. It tells Claude to:

1. Inspect the repository, framework versions, architecture and existing conventions.
2. Apply `angular-developer` and `code-simplicity` to Angular/TypeScript implementation work.
3. Apply `safe-refactoring` when the task is primarily a behavior-preserving refactor.
4. Apply `code-review` to the actual final diff before reporting completion.
5. Add or update focused tests and run relevant checks when practical.
6. Report what changed and which checks were actually run.

Skill selection is model-driven: Claude sees skill descriptions and the workflow instructions, then loads relevant skills for the task. This makes the intended workflow automatic in normal use, but it is not a hard guarantee that every skill will be loaded on every turn. The workflow does not replace project-specific instructions, tests, linting, CI or human review for high-risk changes.

## Updating

Pull or download the latest SkillSet files, then run the installer again:

```bash
./install-skills.sh
```

The current plugin directory is backed up before replacement. Previous backups remain in `~/.claude/skillset-backups/`.

## Uninstalling

Remove the plugin directory:

```bash
rm -rf ~/.claude/skills/skillSet
```

Restart Claude Code. This does not remove your backups or unrelated global instructions.

## Development and troubleshooting

- Check Claude Code's plugin list with `claude plugin list`.
- In an active session, use `/plugin` and inspect the **Installed** and **Errors** tabs.
- Run `/reload-plugins` after editing plugin hooks or other plugin components during development. Restarting Claude Code also reloads the plugin.
- If the plugin is not discovered, verify that `~/.claude/skills/skillSet/.claude-plugin/plugin.json` exists and that your Claude Code version supports skills-directory plugins.
