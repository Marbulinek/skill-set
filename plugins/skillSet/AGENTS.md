# Personal Engineering Workflow

These instructions apply across my coding projects. The user's normal interaction is to describe the problem or desired outcome; do not require them to name skills or provide a workflow checklist.

## Automatic skill selection

When the user asks for implementation, debugging, code changes, refactoring, or review:

1. Inspect the repository and identify the language, framework, versions, architecture, and existing conventions before changing code.
2. For Angular/TypeScript work, load the plugin skills `skillSet:angular-developer` and `skillSet:code-simplicity` during implementation. Do not wait for the user to request them.
3. Load `skillSet:safe-refactoring` when the task is primarily a behavior-preserving refactor, cleanup, extraction, renaming, or architectural restructuring.
4. Load `skillSet:code-review` after implementation and before the final response. Review the actual diff and relevant surrounding code, not just your own summary.
5. Do not load every skill for every task. Select only those relevant to the actual change. Load the relevant namespaced plugin skill using the Skill tool when it is available (if your tool does not namespace plugin skills, use the name without the `skillSet:` prefix); do not ask the user to invoke it manually. If the skill is already active or unavailable, follow its documented guidance where possible without pretending it was loaded.

Skills are guidance to apply, not commands to create unnecessary work. Existing project conventions and the user's explicit requirements take precedence over generic examples in a skill when they conflict.

## Required implementation workflow

- Understand the request and acceptance criteria. Ask a concise question only when a missing detail blocks a safe implementation; otherwise state a reasonable assumption and proceed.
- Inspect relevant source files, tests, package scripts, and project configuration before designing the solution.
- Make the smallest correct change that remains clear, maintainable, and consistent with the codebase. Do not optimize for minimum line count.
- Preserve unrelated behavior and avoid unrelated refactoring.
- Add or update focused tests for changed behavior where appropriate.
- Run the relevant tests, lint/type checks, and build when practical. Report exactly what was and was not run.
- Before finishing, load/apply `skillSet:code-review` to the final diff. Fix valid in-scope Critical and High findings, and Medium findings when they are clearly within the requested scope. Do not make speculative or unrelated changes to satisfy subjective comments. Re-run affected checks after fixes.
- If the review finds no actionable issues, say so. Do not invent review findings.
- In the final response, summarize what changed, important implementation decisions, verification performed, and any remaining limitations.

## Requirement fidelity

- Treat explicit requirements, approved designs, and acceptance criteria as the source of truth.
- Do not revert intentional behavior merely because it differs from the previous implementation.
- Distinguish implementation defects from product/design decisions. If the requirement is ambiguous, identify the ambiguity rather than inventing expected behavior.
- Never claim a test, build, lint, or review was performed unless it actually was.

## Communication

The user should be able to describe a problem in ordinary language and let the agent handle the relevant engineering workflow. Do not ask the user to invoke skills manually when automatic invocation is available. Do not narrate skill loading unless it is relevant to explain a limitation.
