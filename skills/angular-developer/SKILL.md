---
name: angular-developer
description: "ALWAYS load this skill before writing or editing Angular code. Defines Angular architecture, coding style, Signals, API communication, error handling, mocking, and testing conventions for existing Angular projects. TicketFlow owns the task workflow."
paths:
  - "**/*.ts"
  - "**/*.html"
  - "**/*.scss"
  - "angular.json"
  - "package.json"
---

# Angular Development – Personal Coding Standards

Follow these rules when developing inside an existing Angular application. Prefer clarity and simplicity over cleverness, abstraction, and unnecessary architectural complexity.

## 1. Relationship with TicketFlow

TicketFlow is the single source of truth for **how the task is approached**: task understanding, adaptive level selection, requirements and test intent, technical approach, implementation, validation, review, and closure.

This skill defines **how Angular and TypeScript code should be written**. It is not a second workflow and must not impose additional phases, documents, approvals, or test rituals.

Load this skill before writing or editing Angular/TypeScript code, regardless of whether TicketFlow classifies the task as Lightweight, Standard, or Full. Apply only the relevant technical guidance:
- During inspection and planning, identify installed Angular/TypeScript versions and follow the existing architecture.
- During test design and implementation, use project tooling and `references/mocking-testing.md` when tests or MSW mocks are involved.
- During implementation, apply relevant Angular, TypeScript, state-management, and architecture rules below.
- When editing `.html` or `.scss`, read `references/templates-styling.md`.
- When handling translations or running relevant lint/build checks, read `references/i18n-linting.md`.
- During review, check Angular-specific correctness without replacing TicketFlow's proportionate final diff review.

For a small fix, load and apply the relevant rules without expanding the task into a formal Angular workflow or creating documentation.

## 2. Contextual References (Load When Relevant)

- **Editing `.html` or `.scss` files:** Read `references/templates-styling.md` for control flow and BEM/SCSS conventions.
- **Writing tests or MSW mocks:** Read `references/mocking-testing.md` for unit testing and environment/MSW rules.
- **Handling translations or running lint/build checks:** Read `references/i18n-linting.md` for localization and script conventions.

## 3. Core Principles

- **Simplicity First:** Implement only what is needed. Do not introduce extra layers, interfaces, factories, helpers, dependencies, or premature optimizations without a concrete reason.
- **Readability:** Prefer straightforward methods and early returns over deep nesting or chains of tiny delegating private methods. Avoid unnecessary comments. Use descriptive variable and lambda parameter names (e.g., `(item) => item.name`, never `(x) => x.name`).
- **Strict Type Safety:**
  - Never use `any` (explicit or implicit). Use `unknown` with type narrowing for uncertain values, and type third-party `any` values at the application boundary.
  - Avoid type assertions (`as`) unless strictly necessary and safely justified.
  - Do not declare supporting types, interfaces, enums, classes, or helper functions inside Angular component files. This includes private declarations used by only one component. Keep component files focused on component behavior and UI orchestration.
  - Put supporting declarations in the appropriate existing project location: `models/` for models and types, `helpers/` for feature-specific helper functions, and the project's established `types/` or `utils/` locations where appropriate.
  - Reuse an existing declaration when possible. Do not create a new file or folder automatically for every small type; follow the existing feature structure and naming conventions.
  - Trivial types genuinely local to one non-component file may stay local.
- **Callback Parameter Types:** Explicitly annotate callback parameters when their types are not immediately clear from a complex expression or property initializer, such as a chained access to injected configuration. For destructured parameters, put the type annotation after the complete binding pattern: `map(({ id }: { id: number }) => id)`. Do not write `({ id: number })` expecting a type annotation; that syntax renames the `id` property to a local variable named `number`. Prefer an existing named model/type (e.g. `({ id }: Locale) => id`) over an inline object type when one is available. Avoid redundant annotations when the callback parameter type is already obvious.
- **Existing Project Priority:** Respect established architecture, file naming, and conventions. When a rule here conflicts with a working project convention, preserve the project convention unless asked to migrate. Do not upgrade dependencies or refactor unrelated code.

## 4. Architecture & Project Structure

Adapt to the existing workspace; do not reorganize folders or create empty directories.

```text
src/app/
  core/       # App-wide: facades/, guards/, interceptors/, layouts/, models/, resolvers/, services/, types/, utils/
  features/   # Domain-grouped: <feature>/{components/, models/, services/, helpers/, <feature>.routes.ts}
  shared/     # Genuinely reusable UI: components/, directives/, pipes/ (no feature business logic)
```

- Keep feature-specific code and `*.model.ts` files inside that feature. Only move code to `shared/` when it represents genuinely reusable UI/functionality, not merely because two components use it.
- Use feature-based file names without `.component` when consistent with the project (e.g., `user-card.ts`, `auth.guard.ts`, `user.model.ts`).

## 5. Components & Routing

- **Component responsibility:** A component file is not a general-purpose container for supporting declarations. Do not add private interfaces, type aliases, enums, extra classes/subclasses, or standalone helper functions to a component file. Move these to the appropriate existing `models/`, `helpers/`, `types/`, or `utils/` location. This applies even when the declaration is currently used by only that component.
- Keep components focused on Angular component configuration, inputs/outputs, view queries, component state, computed state, event handlers, lifecycle hooks when needed, and UI orchestration.
- **File Structure:** Split non-trivial components into separate `.ts`, `.html`, and `.scss` files. Inline templates/styles are acceptable only for tiny components.
- **Standalone & DI:** Prefer standalone components, standalone route configs with lazy `loadComponent()`, and `inject()` over constructor injection when supported by the project.
- **Smart vs. Dumb Separation (use where meaningful):**
  - **Smart (Container) Components:** Inject facades, coordinate actions/routing, pass data down, and handle user-facing API errors via `try/catch`.
  - **Dumb (Presentational) Components:** Receive data via `input()` / `input.required()`, emit events via `output()` / `model()`, and manage local UI state only. Never inject facades/API services or contain feature business logic.

## 6. Services, Facades & Error Handling

| Layer | Responsibilities | Error Handling |
| :--- | :--- | :--- |
| **API Services** | Backend communication via `HttpClient` or existing REST base class. Return `Observable<T>`. No state or UI logic. | Let errors propagate. Never swallow or show UI notifications. |
| **Facades** | Manage app state with `signal()` and `computed()`. Consume services (use `firstValueFrom()` + `async/await` for simple request/response; keep `Observable` when stream semantics matter). | Use `try/finally` for cleanup (e.g., `isLoading.set(false)`). **Never catch/swallow errors or trigger UI notifications.** |
| **Smart Components** | Call facade methods in response to user actions. | Wrap calls in `try/catch` and display user-facing notifications/errors. Never use empty `catch` blocks. |
| **Interceptors** | Cross-cutting HTTP concerns (auth expiration, technical logging). | Do not globally display notifications for every failed HTTP request. |

```typescript
// Facade + Smart Component Error Boundary Pattern
@Injectable({ providedIn: 'root' })
export class SessionsFacade {
  private readonly sessionsService = inject(SessionsService);
  readonly sessions = signal<Session[]>([]);
  readonly isLoading = signal(false);

  async getSessionsAsync(): Promise<void> {
    this.isLoading.set(true);
    try {
      this.sessions.set(await firstValueFrom(this.sessionsService.getSessions()));
    } finally {
      this.isLoading.set(false);
    }
  }
}
```

## 7. Signals, Reactivity & Forms

- **Signals First:** Prefer `signal()`, `computed()`, `linkedSignal()`, `input()`, `output()`, `model()`, `viewChild()`, and `contentChild()` over `BehaviorSubject` or manual state syncing when supported by the Angular version.
- **Effects (`effect()`):** Use *only* for genuine external side effects (browser APIs, third-party libraries, storage persistence). Never use `effect()` to derive state, synchronize signals, or replace event handlers.
- **RxJS:** Keep operations as Observables when cancellation, debouncing, switching, retries, or streaming semantics are needed.
- **Forms:** Prefer Signal Forms (`form()`) only when supported and aligned with the project; otherwise follow existing Reactive or Template-driven form conventions. Keep validation close to the form without generic form wrappers.
