---
name: code-simplicity
description: Enforces simple, readable, maintainable, and review-friendly code. Prevents overengineering, unnecessary abstractions, excessive code generation, and unrelated refactoring. Use alongside technology-specific development skills.
---

# Code Simplicity & Reviewability

## Core Philosophy

Write code that solves the actual requirement with the lowest reasonable complexity.

The goal is not to demonstrate how much code can be written, but to deliver a solution that another developer can quickly understand, review, maintain, and safely modify.

**Optimize for cognitive simplicity, not code volume.**

Fewer lines are not automatically better. Readability and maintainability always take priority over minimizing line count.

## 1. Minimal Implementation

- Prefer the simplest solution that correctly solves the actual requirement.
- Keep the change focused and avoid unnecessary modifications. Do not sacrifice readability or maintainability merely to reduce the number of changed lines.
- Implement only what is explicitly required.
- Do not introduce functionality that was not requested.
- Avoid unnecessary temporary variables and intermediate transformations.
- Avoid excessive method extraction when the extracted method does not improve readability or reuse.
- Do not expand a simple implementation into multiple methods or classes without a meaningful benefit.
- Prefer straightforward control flow over unnecessarily sophisticated solutions.

## 2. Avoid Overengineering

Do not introduce unnecessary:

- Abstractions and abstraction layers.
- Interfaces and additional implementations.
- Helper classes, utility classes, and wrappers.
- Factories, builders, and providers.
- Configuration options and extension points.
- Generic solutions for one-time use cases.
- Design patterns without a concrete need.
- Additional dependencies.

Before introducing any abstraction, consider whether a straightforward implementation would be sufficient.

An abstraction should solve an actual problem, not a hypothetical future problem.

## 3. Avoid Excessive Defensive Programming

- Do not add defensive checks for impossible states.
- Do not validate data that has already been validated by an existing application layer.
- Avoid redundant null checks and fallback values.
- Do not add multiple layers of error handling for the same failure.
- Do not silently swallow exceptions.
- Follow the existing application's error-handling conventions.
- Handle realistic failure scenarios, not every theoretically imaginable scenario.

Defensive programming is valuable when it protects against real risks. It becomes harmful when it obscures the actual business logic.

## 4. Reuse Existing Functionality

Before implementing something new:

- Look for existing methods, services, utilities, and components.
- Follow established project conventions.
- Reuse existing types and models.
- Avoid duplicating existing business logic.
- Do not create alternative implementations of functionality that already exists.
- Do not introduce a new abstraction when an existing one is sufficient.

Do not refactor existing architecture just to make it conform to a personal preference.

## 5. Keep Changes Focused

- Change only what is necessary to fulfill the requirement.
- Do not refactor unrelated code.
- Do not rename unrelated variables, methods, or classes.
- Do not reformat entire files for a small change.
- Do not modify unrelated imports, comments, or documentation.
- Preserve existing code structure unless changing it is necessary.
- Avoid touching files that do not need to change.

Every changed line should have a clear purpose related to the requirement.

## 6. Readability Over Abstraction

Prefer code that is immediately understandable.

- Use descriptive names.
- Prefer straightforward conditions and control flow.
- Avoid deeply nested structures.
- Avoid unnecessary indirection.
- Avoid excessive splitting of simple logic into small private methods.
- Extract methods when they improve comprehension, eliminate meaningful duplication, or establish a reusable responsibility.
- Avoid clever one-liners that make the code harder to understand.
- Do not compress code merely to reduce line count.

A developer should be able to understand the main execution flow without navigating through numerous helper methods.

## 7. Code Formatting and Readability

- Do not optimize code for the fewest possible lines. Readability and scanability take priority over compactness.
- Use blank lines deliberately to make the structure of classes, functions, and methods immediately visible.
- In classes, keep related properties together in logical groups (for example, injected dependencies, signals/computed values, form state, and other component state). Separate distinct groups with one blank line. Do not add a blank line between every property in the same group.
- Separate class properties from methods with a blank line. Separate individual methods and standalone functions with a blank line, keeping related methods in a sensible order.
- Inside methods and functions, use blank lines to separate distinct logical steps or phases (for example, preparing data, performing an operation, and handling its result). Keep statements that form one continuous operation together.
- Do not add blank lines mechanically between every statement or split a short, cohesive block unnecessarily. Formatting should reveal the logic, not fragment it.
- Prefer readable multi-line conditions, arguments, and expressions over compressed one-liners when they improve scanning.
- Avoid putting multiple independent logical operations on a single line.
- Structure methods so their execution flow can be understood quickly.
- Preserve the project's formatter and lint conventions; do not introduce formatting that conflicts with them.

The goal is to make code easy to scan, understand, and review — not merely compact.
 
## 8. Control Cognitive Complexity

Avoid unnecessarily increasing the mental effort required to understand the implementation.

Watch out for:

- Excessive conditional branches.
- Deeply nested conditions.
- Multiple levels of indirection.
- Unnecessary state management.
- Redundant transformations.
- Duplicate error-handling paths.
- Overly generic implementations.
- Too many small methods with no meaningful responsibility.

Prefer a clear and linear implementation whenever possible.

## 9. No Speculative Future-Proofing

- Do not implement features that might be useful in the future unless requested.
- Do not introduce extension points for hypothetical requirements.
- Do not generalize a solution beyond its actual use cases.
- Do not add configuration options without a current requirement.
- Do not create reusable infrastructure for a single simple use case without a concrete justification.

Solve today's problem cleanly. Do not build an unnecessary framework around it.

## 10. Code Reviewability

The resulting diff should be easy to review.

- Keep the diff small and focused.
- Make the purpose of every change obvious.
- Avoid mixing feature implementation with unrelated cleanup.
- Preserve existing naming and architectural conventions.
- Avoid unnecessary file creation.
- Avoid introducing large amounts of boilerplate.
- Prefer a small, understandable diff over a comprehensive rewrite.

A reviewer should be able to quickly answer:
1. What changed?
2. Why was it necessary?
3. Does the implementation solve the requirement?
4. Did the change introduce unnecessary complexity?

## 11. Mandatory Final Self-Review

Before finishing any implementation, review your own changes.

Ask yourself:

1. Can this be implemented with fewer lines without sacrificing readability?
2. Did I introduce unnecessary abstractions, classes, methods, or interfaces?
3. Did I add handling for hypothetical scenarios?
4. Can I reuse existing project functionality?
5. Did I modify unrelated code?
6. Is there duplicated or redundant logic?
7. Is the main execution flow easy to understand?
8. Would another developer understand this diff quickly during code review?
9. Did I increase the cognitive complexity of the codebase unnecessarily?
10. Are methods formatted into clear logical steps rather than compressed into dense blocks?

If the implementation can be simplified without sacrificing correctness, readability, or maintainability, simplify it before presenting the result.

## 12. Important Decision Rule

When choosing between two valid implementations, prefer the one that:

1. Correctly solves the requirement.
2. Introduces less complexity.
3. Requires fewer conceptual abstractions.
4. Is easier to read and understand.
5. Is easier to review and maintain.
6. Follows existing project conventions.

Do not automatically choose the implementation with the fewest lines.

**The best implementation is the simplest implementation that is correct, readable, and maintainable.**

## Final Principle

Do not write code to demonstrate engineering sophistication.

Write code that makes the problem easier to understand and the solution easier to maintain.

**Every additional line, abstraction, method, class, and conditional should have a reason to exist.**
