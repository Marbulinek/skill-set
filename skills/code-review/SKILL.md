---
name: code-review
description: Reviews code changes for correctness, unnecessary complexity, readability, maintainability, regressions, and adherence to project conventions. Use for Standard and Full implementation work, when risk warrants an independent review, or when explicitly asked to review a diff or pull request.
---

# Code Review

## Core Philosophy

Review code as an experienced senior developer responsible for maintaining the codebase.

The objective is to identify real problems, not to maximize the number of review comments.

Prioritize:
- Correctness
- Simplicity
- Readability
- Maintainability
- Consistency with existing architecture
- Regression prevention
- Reviewability

**Do not confuse personal preferences with actual code quality issues.**

A different implementation is not automatically a better implementation.

## 1. Review Scope

- Focus primarily on changed code.
- Inspect surrounding code when necessary to understand behavior.
- Understand the original requirement before evaluating the implementation.
- Check whether every change is relevant to the requirement.
- Identify unrelated modifications and unnecessary refactoring.
- Inspect newly created files, not only tracked changes.
- Consider the impact on existing functionality.

Do not review the entire codebase unless explicitly requested.

## 2. Requirement and Design Compliance

Treat the user's explicit requirements, acceptance criteria, and approved design decisions as the source of truth.

- Verify whether the implementation correctly follows the requested behavior.
- Do not flag an intentional behavior change as a regression merely because it differs from the previous implementation.
- Do not recommend reverting an explicitly requested change because you personally prefer the old behavior.
- Distinguish an implementation defect from a product, UX, or design decision.
- If a requirement is ambiguous, state what is ambiguous and assess only what can be established; do not invent expected behavior.
- Preserve explicit values, thresholds, visibility rules, sorting rules, and business decisions unless there is evidence that the implementation does not match the requirement.

## 3. Correctness

Check whether the implementation actually solves the requested problem.

Look for:
- Incorrect business logic.
- Incorrect conditions and branching.
- Missing handling of realistic scenarios.
- Nullability issues.
- Incorrect state transitions.
- Race conditions and asynchronous execution problems.
- Resource leaks.
- Incorrect API communication.
- Broken contracts between application layers.
- Potential regressions in existing functionality.

Do not invent hypothetical bugs without a plausible execution path.

## 4. Detect AI Slop and Overengineering

Pay particular attention to unnecessary complexity introduced by the implementation.

Look for:

- Unnecessary helper methods.
- Excessive private methods that fragment simple logic.
- Additional classes without a meaningful responsibility.
- Unnecessary interfaces and abstraction layers.
- Wrappers around existing functionality.
- Unnecessary factories, builders, and providers.
- Redundant temporary variables.
- Excessive defensive programming.
- Duplicate null checks and validation.
- Redundant fallback values.
- Repeated error handling.
- Unnecessary configuration options.
- Speculative future-proofing.
- Generic implementations for simple one-time use cases.
- Excessive comments explaining obvious code.
- Unnecessary dependencies.
- Duplicated business logic.

Ask:

1. Does this abstraction solve a real problem?
2. Could the same functionality be implemented more simply?
3. Does this helper method genuinely improve readability?
4. Is this validation already performed elsewhere?
5. Is this additional code required by the actual requirement?
6. Does this change increase cognitive complexity without providing meaningful value?

Do not blindly prefer fewer lines. Prefer lower cognitive complexity and better readability.

## 5. Readability and Maintainability

Evaluate whether another developer can quickly understand the implementation.

Check:
- Naming clarity.
- Logical structure.
- Method responsibilities.
- Conditional complexity.
- Nesting depth.
- Duplication.
- Consistency with existing project conventions.
- Separation of concerns where it provides real value.

Avoid recommending abstractions merely to make individual methods shorter.

The main execution flow should remain easy to follow.

## 6. Scope and Diff Quality

Check whether the implementation changes more than necessary.

Look for:
- Unrelated refactoring.
- Unnecessary file modifications.
- Formatting-only changes mixed with functional changes.
- Unrelated renaming.
- Changes to existing behavior that were not requested.
- Large rewrites where a focused modification would suffice.

Every changed line should have a clear justification.

A small, focused diff is generally preferable to a comprehensive rewrite.

However, do not recommend reducing the diff when doing so would compromise correctness or maintainability.

## 7. Project Convention Compliance

Check whether the implementation follows the project's established conventions and architecture.

- Prefer existing project patterns over introducing new ones.
- Reuse existing utilities, services, models, and components.
- Check consistency with neighboring implementations.
- Avoid introducing competing architectural approaches.
- Verify that the implementation follows applicable technology-specific development standards.

When technology-specific skills are available, use them as the reference for framework and language conventions.

Do not impose generic conventions that conflict with established project decisions.

## 8. Tests and Verification

Evaluate whether the implementation has appropriate test coverage.

Check:
- Whether relevant existing tests were updated.
- Whether new behavior is tested.
- Whether important edge cases are covered.
- Whether tests verify actual behavior rather than implementation details.
- Whether test assertions are meaningful.
- Whether tests introduce unnecessary complexity.
- Whether existing tests still represent the expected behavior.

Do not demand tests for every trivial change when existing coverage is sufficient.

Never claim tests passed unless they were actually executed successfully.

## 9. Review Comment Rules

Only report actionable findings.

Every finding must:
- Identify a specific location in the changed code.
- Explain the actual problem.
- Explain the possible consequence.
- Suggest a practical correction when appropriate.

Avoid:
- Vague comments.
- Subjective style preferences.
- Suggestions that do not improve correctness or maintainability.
- Recommending alternative implementations without a concrete benefit.
- Repeating the same issue in multiple comments.
- Nitpicking harmless implementation details.

Do not report something as a bug without understanding its execution context.

### Severity Levels

Use the following severity levels:

- **Critical:** Severe correctness, security, or data-integrity problem.
- **High:** Significant functional bug or likely regression.
- **Medium:** Real maintainability, reliability, or correctness issue that should be addressed.
- **Low:** Minor but concrete improvement with measurable value.
- **Info:** Optional observation, not a required correction.

Do not inflate severity.

## 10. Independent Review

When reviewing code generated by an AI agent, do not assume that the implementation is correct because it was generated successfully.

Evaluate the result independently.

Pay special attention to:
- Whether the agent misunderstood the requirement.
- Whether it introduced unnecessary complexity.
- Whether it duplicated existing functionality.
- Whether it changed unrelated behavior.
- Whether it added speculative error handling.
- Whether the implementation is significantly larger than the problem requires.

Do not automatically trust the agent's explanation of its own changes.

Verify claims against the actual diff and implementation.

## 11. Review Output Format

Keep the review concise and actionable.

Use this structure:

### Summary
One or two sentences describing the overall quality of the implementation.

### Findings
List only actual issues.

For each finding:

- **Severity:** Critical / High / Medium / Low / Info
- **Location:** File and relevant line.
- **Problem:** What is wrong and why it matters.
- **Recommendation:** What should be changed.

If no actionable issues are found, explicitly state:

"No actionable findings. The implementation is consistent with the requirement and existing project conventions."

Optionally mention minor observations separately, without presenting them as blockers.

## 12. Reviewer Discipline

The purpose of code review is to improve the codebase, not to demonstrate reviewing activity.

- Do not manufacture findings.
- Do not request changes solely because another implementation is possible.
- Do not enforce personal preferences without a meaningful benefit.
- Do not request unnecessary refactoring.
- Do not demand additional abstractions.
- Do not turn a small implementation into a larger one.
- Do not recommend changes that introduce more complexity than they remove.

**A review with zero findings is a perfectly valid outcome.**

## Final Principle

Review for real problems, not stylistic differences.

The best review is one that catches meaningful defects while preserving simple, readable, and maintainable code.
