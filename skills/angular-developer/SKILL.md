---
name: angular-developer
description: "ALWAYS load this skill before writing or editing Angular code. Defines my personal Angular architecture, coding style, Signals, API communication, error handling, mocking and testing conventions. Use for any Angular component, facade, service, form, route, template, SCSS, MSW mock or unit test work, even if the user does not mention these standards."
paths:
  - "**/*.ts"
  - "**/*.html"
  - "**/*.scss"
  - "angular.json"
  - "package.json"
---

# Angular Development – Personal Coding Standards

Follow these rules when developing Angular applications. These are personal development preferences, not generic recommendations.

The goal is clean, readable, maintainable and straightforward code.

# 1. Core Principles

## Simplicity First

- Avoid overengineering. Implement only what is needed.
- Prefer straightforward solutions over unnecessary abstractions.
- Do not introduce additional layers, interfaces, factories, helpers or utilities without a concrete reason.
- Do not introduce dependencies unless genuinely needed.
- Do not build functionality for hypothetical future requirements.
- Avoid premature optimization.
- Reuse existing project functionality.

## Readability

- Prefer simple methods with straightforward logic.
- Avoid classes with many small private methods that only delegate to other methods.
- Keep related logic together when it improves readability.
- Extract methods when they represent meaningful or reusable functionality.
- Prefer early returns over deeply nested conditions.
- Avoid unnecessary comments.
- Use descriptive variable and property names.

Bad:
```typescript
items.map((i) => i.name);
items.filter((x) => x.active);
items.reduce((a, b) => a + b.value, 0);
```

Good:
```typescript
items.map((item) => item.name);
items.filter((item) => item.active);
items.reduce((total, item) => total + item.value, 0);
```

Avoid meaningless abbreviations such as `r`, `t`, `x`, `u` or `i` when descriptive names make the code clearer.

## Type Safety

- Never use `any` as a type.
- Prefer explicit types, interfaces, generics or `unknown` when the type is not known.
- Use `unknown` instead of `any` when handling values with an uncertain type, and narrow the type before accessing its properties or using it.
- A small type that is genuinely private to one implementation file may remain local to that file; do not create a separate model file solely to move a trivial local type.
- Avoid type assertions (`as`) unless they are genuinely necessary and the type can be safely justified.
- Do not use `any` to bypass TypeScript compiler errors.
- If an existing API or third-party library exposes `any`, define an appropriate type at the application boundary instead of propagating `any` throughout the codebase.
- Do not introduce implicit `any` through untyped parameters, callbacks or variables.

## Existing Projects

- Inspect the existing implementation before changing anything.
- Respect the Angular version, dependencies and existing architecture.
- Do not upgrade dependencies as part of unrelated tasks.
- Do not introduce new patterns when established conventions already exist.
- Check the installed Angular version before using newer APIs.

# 2. Architecture and Project Structure

Organize application code into three main areas:

```text
src/
  app/
    core/
    features/
    shared/
```

## Core

Contains application-wide infrastructure and functionality.

```text
core/
  facades/
  guards/
  interceptors/
  layouts/
  models/
  resolvers/
  services/
  types/
  utils/
```

Responsibilities:

- **facades/** – Application state management and coordination using Signals.
- **guards/** – Route access control.
- **interceptors/** – HTTP request and response interception.
- **layouts/** – Application-wide layouts.
- **models/** – Application data models and entities.
- **resolvers/** – Route data loading.
- **services/** – Backend API communication.
- **types/** – Shared TypeScript types.
- **utils/** – Shared utility functions.

Do not create empty folders just to match this structure.

## Services – API Communication

Services are responsible for communication with backend APIs.

- Keep API services focused on API communication and API-boundary concerns.
- Use the existing REST API infrastructure (for example, `RestApi`).
- Return RxJS Observables from API methods.
- Do not put application state management or UI logic into API services.
- Keep API methods simple and predictable.

Example:

```typescript
@Injectable({ providedIn: 'root' })
export class SessionsService extends RestApi {
  /**
   * Retrieve all sessions (users connected).
   */
  getSessions(): Observable<Session[]> {
    return this.get<Session[]>('/sessions');
  }
}
```

## Facades – Application State and Coordination

Facades consume API services and manage application state.

- Use Angular Signals for state.
- Use `computed()` for derived state.
- Coordinate API calls and update application state.
- For simple request/response operations, consuming API Observables with `firstValueFrom()` and `async/await` is often a good fit.
- Keep an operation as an Observable when cancellation, composition, streaming, retries, or other stream semantics are important.
- Do not expose RxJS streams merely to represent simple application state when Signals are clearer.
- Keep methods straightforward.
- Do not handle UI notifications, dialogs or other presentation concerns.
- Do not swallow API errors or handle user-facing errors inside facades.

**Important error-handling rule:** Facades must allow API errors to propagate to their callers. The calling smart component is responsible for handling errors and deciding how to communicate them to the user.

Use `try/finally` when necessary for technical cleanup, such as resetting loading state. Do not add a `catch` just to swallow an error.

Example:

```typescript
@Injectable({ providedIn: 'root' })
export class SessionsFacade {
  private readonly sessionsService = inject(SessionsService);

  readonly sessions = signal<Session[]>([]);
  readonly isLoading = signal(false);

  readonly activeSessions = computed(() =>
    this.sessions().filter((session) => session.active)
  );

  async getSessionsAsync(): Promise<void> {
    this.isLoading.set(true);

    try {
      const sessions = await firstValueFrom(
        this.sessionsService.getSessions()
      );

      this.sessions.set(sessions);
    } finally {
      this.isLoading.set(false);
    }
  }
}
```

## Features

Contains functionality grouped by business domain.

```text
features/
  sessions/
    components/
    models/
    services/
    sessions.routes.ts
```

- Keep feature-specific functionality inside its feature.
- Do not move feature-specific logic into `core` or `shared`.
- Keep feature components and supporting code close to the feature that uses them.
- Avoid unnecessary nested folders.

### Model Definitions

- Never define application data types, interfaces, enums or classes (including subclasses) inside component files.
- Keep these definitions in a dedicated `model/` folder at the appropriate scope:
  - Feature-specific definitions belong in that feature's `models/` folder.
  - Application-wide definitions belong in the project's established shared model location (for example, `core/models/` or `core/models/`).
- Use the `*.model.ts` naming convention for files containing these definitions (for example, `session.model.ts`).
- Import the required model definitions into components, services and facades.
- Do not create a model file for a type that is genuinely local to a single non-component implementation file and does not represent a shared/application model. However, component files must not become the place where model definitions are declared.

Example:

```text
features/
  sessions/
    components/
    models/
      session.model.ts
    services/
    sessions.routes.ts
```

## Shared

Contains reusable UI components and functionality.

```text
shared/
  components/
    button/
    notification/
    dialog/
  directives/
  pipes/
```

Examples:
- Buttons
- Notifications
- Dialogs
- Reusable form controls
- Shared UI components
- Directives and pipes

Shared components should not contain feature-specific business logic.

Do not put something into `shared` simply because it is used by two components. It should represent genuinely reusable functionality.

# 3. Angular Components

## Component File Structure

For non-trivial components, prefer three separate files:

```text
user-card/
  user-card.ts
  user-card.html
  user-card.scss
```

- TypeScript: component logic.
- HTML: component template.
- SCSS: component styles.

Never declare type aliases, interfaces, enums, classes or subclasses inside a component TypeScript file. Move model definitions into the appropriate `models/` folder and use `*.model.ts` files, then import them into the component.

Prefer external templates and styles. Inline templates or styles are acceptable only for genuinely tiny components where splitting files would add navigation overhead; follow the existing project convention.

Use modern Angular naming without `.component` where appropriate, when consistent with the project.

Other Angular files should use suitable naming conventions:

- `auth.guard.ts`
- `user.resolver.ts`
- `auth.interceptor.ts`
- `focus.directive.ts`
- `user.model.ts`

## Standalone Components

- Always prefer standalone components for new development.
- Use standalone APIs and current Angular conventions.
- Do not introduce NgModules for new functionality unless required by the existing project.

## Smart and Dumb Components

Follow a Smart/Dumb component architecture where it provides meaningful separation.

### Smart Components (Container Components)

Smart components connect application state with the UI.

Responsibilities:
- Consume facades.
- Read and update application state.
- Handle user interactions.
- Handle user-facing API errors.
- Coordinate navigation and business-related actions.
- Pass data to dumb components.

Example:

```typescript
@Component({
  selector: 'app-sessions',
  standalone: true,
  imports: [SessionsList],
  templateUrl: './sessions.html',
  styleUrl: './sessions.scss'
})
export class Sessions {
  readonly sessionsFacade = inject(SessionsFacade);
  private readonly notificationService = inject(NotificationService);

  readonly sessions = this.sessionsFacade.sessions;

  async onRefresh(): Promise<void> {
    try {
      await this.sessionsFacade.getSessionsAsync();
    } catch (error) {
      this.notificationService.showError('Failed to load sessions.');
    }
  }
}
```

### Dumb Components (Presentational Components)

Dumb components are reusable UI components.

Responsibilities:
- Display data.
- Receive data through inputs.
- Emit user interactions through outputs.
- Manage local presentation state when needed.

Rules:
- Do not inject application facades or API services.
- Do not perform backend API calls.
- Do not contain business logic.
- Keep components reusable and independent of specific features.
- Use `input()`, `input.required()`, `output()` and `model()`.

Example:

```typescript
@Component({
  selector: 'app-sessions-list',
  standalone: true,
  templateUrl: './sessions-list.html',
  styleUrl: './sessions-list.scss'
})
export class SessionsList {
  readonly sessions = input.required<Session[]>();
  readonly refresh = output<void>();
}
```

Do not force every component into a separate smart/dumb hierarchy.

# 4. Error Handling

Error handling must follow the application architecture.

## Responsibility Separation

**API Services**
- Return HTTP Observables.
- Do not handle presentation-related errors.
- Do not swallow errors.

**Facades**
- Allow API errors to propagate to the caller.
- Use `try/finally` for cleanup, such as resetting loading states.
- Do not catch errors just to log them or return an empty value.
- Do not display notifications, dialogs or other UI messages.
- Do not decide how an error should be presented to the user.

**Smart Components**
- Use `try/catch` around facade calls.
- Decide how to communicate errors to the user.
- Use the appropriate notification, dialog or inline error mechanism.
- Handle different errors differently when necessary.
- Keep error handling close to the user interaction that triggered the operation.

**Dumb Components**
- Display error information passed through inputs when needed.
- Do not handle API errors or call notification services.

**HTTP Interceptors**
- Handle genuinely cross-cutting HTTP concerns, such as authentication expiration or common technical logging.
- Do not duplicate component-specific error presentation in interceptors.
- Avoid globally displaying a notification for every failed HTTP request.

## Error Handling Example

Facade:

```typescript
async getSessionsAsync(): Promise<void> {
  this.isLoading.set(true);

  try {
    const sessions = await firstValueFrom(
      this.sessionsService.getSessions()
    );

    this.sessions.set(sessions);
  } finally {
    this.isLoading.set(false);
  }
}
```

Smart component:

```typescript
async onRefresh(): Promise<void> {
  try {
    await this.sessionsFacade.getSessionsAsync();
  } catch (error) {
    this.notificationService.showError('Failed to load sessions.');
  }
}
```

Important:
- Never silently swallow errors.
- Do not use empty `catch` blocks.
- Do not return fake success values when an API call fails.
- Preserve the original error when rethrowing is necessary.
- Do not create generic error-handling abstractions for simple use cases.
- Avoid duplicating complex error parsing in every component. If the project already has a shared error-message utility, reuse it.

The smart component owns the decision about what the user should see. The facade owns application state and operation coordination, not UI error presentation.

# 5. Angular Signals and Reactivity

Signals are the preferred approach for application and component state.

Prefer modern Angular APIs:

- `signal()`
- `computed()`
- `input()`
- `input.required()`
- `output()`
- `model()`
- `linkedSignal()`
- `viewChild()`
- `viewChildren()`
- `contentChild()`
- `contentChildren()`

## State Management

- Use `signal()` for writable state.
- Use `computed()` for derived values.
- Use `linkedSignal()` when writable state should be initialized or reset based on another reactive value.
- Avoid manually maintaining state that can be derived using `computed()`.
- Avoid duplicating state across components and facades.

## Effects

Use `effect()` only when genuinely necessary.

Effects are primarily intended for side effects and synchronization with non-reactive APIs or external systems.

Examples:
- Synchronizing state with browser APIs.
- Interacting with third-party libraries.
- Persisting state to external storage when appropriate.

Do NOT use effects:
- To calculate derived values.
- To synchronize signals when `computed()` or `linkedSignal()` is appropriate.
- To implement ordinary component state updates.
- As a replacement for straightforward event handlers.

Prefer declarative reactivity over imperative synchronization.

## RxJS

Use Signals as the default for synchronous application state and derived state. Use RxJS where its stream model is a natural fit.

Rules:
- API services return `Observable<T>` when using Angular HttpClient or the existing API infrastructure.
- For simple request/response operations, consuming an Observable with `firstValueFrom()` and `async/await` is often a good fit.
- Keep operations as Observables when cancellation, composition, debouncing, switching, streaming, retries, or timing semantics matter.
- Use Signals for local and application state when they make the state model clearer.
- Avoid `BehaviorSubject` and `ReplaySubject` as state containers when Signals are simpler; do not ban them where stream semantics are genuinely needed.
- Do not introduce RxJS pipelines for simple synchronous state transformations.
- Avoid converting a naturally stream-oriented workflow to `async/await` merely to avoid RxJS.

Choose the model that makes the behavior easiest to understand and safest to maintain.

# 6. Angular Forms

- Prefer Signal Forms (`form()` and related APIs) for new forms when supported by the project's Angular version.
- Follow existing project conventions if the application does not support Signal Forms.
- Keep validation straightforward and close to the relevant form.
- Do not duplicate validation logic unnecessarily.
- Reuse shared form controls when appropriate.
- Do not introduce generic form frameworks for simple forms.

# 7. Dependency Injection

- Prefer `inject()` over constructor injection in new code.
- Use `providedIn: 'root'` for application-wide services when appropriate.
- Use component-level providers when state should be scoped to a component or feature instance.
- Avoid unnecessary service providers and redundant dependency layers.

# 8. Routing

- Prefer standalone route configurations.
- Use lazy-loaded routes and `loadComponent()` where appropriate.
- Use guards for access control.
- Use resolvers when route data needs to be available before rendering.
- Keep route configuration readable.
- Avoid complex navigation logic directly in templates.

# 9. Mocking and Development Environments

Use **Mock Service Worker (MSW)** for API mocking.

Mock implementations should live in a dedicated `mocks/` folder.

Example:

```text
src/
  app/
    core/
    features/
    shared/
  mocks/
    handlers/
    data/
    browser.ts
    server.ts
```

Adapt the structure to the existing MSW setup.

## Rules

- Use MSW to mock backend API responses during local development.
- Keep mock handlers separate from application services.
- Reuse mock data where appropriate.
- Mock responses should match actual backend API contracts.
- Do not hardcode mock data directly inside components or facades.
- Organize mocks by API domain.

## Angular Environments

Use Angular environment configuration to control mock behavior.

- Development environment: enable MSW.
- Production environment: disable MSW completely.
- Production builds must never start or register the mock service worker.
- Keep environment-specific configuration in Angular environment files.
- Do not scatter environment checks throughout components.

Example development environment:

```typescript
export const environment = {
  production: false,
  useMocks: true
};
```

Example production environment:

```typescript
export const environment = {
  production: true,
  useMocks: false
};
```

Initialize MSW during application startup only when `environment.useMocks` is enabled.

Do not add unnecessary mocking infrastructure if the project already has a working solution.

# 10. Unit Testing

Write unit tests to support implemented functionality.

Testing should provide confidence without unnecessary maintenance overhead.

## General Rules

- Respect the existing testing framework.
- Write tests for new functionality.
- Add or update tests when modifying existing functionality.
- Prefer focused unit tests.
- Test meaningful behavior rather than implementation details.
- Avoid brittle DOM assertions.
- Mock API services when testing facades or components.
- Test important state transitions, computed values and user interactions.
- Do not introduce unnecessary test abstractions.

## What to Test

**Facades:**
- API interaction.
- State updates.
- Loading states.
- Computed values.
- Error propagation.

**Smart components:**
- User interactions.
- Integration with facades.
- Correct rendering based on state.
- Error handling and notifications.

**Dumb components:**
- Input rendering.
- Output events.
- UI behavior.

**Services:**
- Correct API endpoints.
- HTTP methods.
- Request parameters and payloads.

Prefer existing testing utilities and patterns.

# 11. HTML Templates

- Keep templates clean and readable.
- Prefer modern Angular control flow: `@if`, `@else`, `@for` and `@switch`.
- Use `track` in `@for` loops.
- Prefer Signals directly in templates.
- Avoid unnecessary method calls in templates.
- Avoid complicated expressions in HTML.
- Move genuinely complex presentation logic into computed properties.
- Do not duplicate template logic unnecessarily.

Example:

```html
@if (sessions().length > 0) {
  @for (session of sessions(); track session.id) {
    <app-session-card [session]="session" />
  }
} @else {
  <p>No sessions available.</p>
}
```

# 12. SCSS and Styling

- Use SCSS for component styling.
- Keep component styles inside their respective SCSS files.
- Follow the existing design system and CSS conventions.
- Reuse existing variables, mixins and design tokens.
- Avoid duplicating styles.
- Prefer simple selectors and maintainable CSS.
- Do not introduce unnecessary global styles.
- Do not use inline styles for ordinary component styling.

## BEM Naming Convention

- Use BEM (Block Element Modifier) for CSS class naming.
- Follow the `block__element--modifier` naming convention.
- Use the component name as the block name.
- Use `__` to separate elements from their block.
- Use `--` to define modifiers or variations.
- Avoid deeply nested BEM elements.
- Do not use arbitrary class names when a meaningful BEM name is appropriate.
- Keep class names descriptive and consistent.

Example:

```scss
.user-card {
  &__header {
    display: flex;
  }

  &__title {
    font-weight: 600;
  }

  &__content {
    padding: 16px;
  }

  &--compact {
    padding: 8px;
  }
}
```

```html
<div class="user-card user-card--compact">
  <div class="user-card__header">
    <h2 class="user-card__title">User name</h2>
  </div>
  <div class="user-card__content">
    Content
  </div>
</div>
```

## SCSS Best Practices

- Prefer SCSS nesting with `&` for BEM selectors.
- Keep nesting shallow, ideally no more than 2–3 levels.
- Avoid styling elements through long descendant selectors.
- Prefer component-scoped styles over global styles.
- Avoid unnecessary selector specificity.
- Do not use `!important` unless there is a justified technical reason.
- Use existing design tokens instead of hardcoded colors, spacing or typography values whenever available.
- Do not introduce new global variables or mixins for one-time component-specific styles.

**Important:** BEM applies to application-owned CSS classes. When working with an existing design system or third-party library, preserve its established class naming conventions rather than renaming its classes to BEM.

# 13. Localization and Static Assets

- Respect the localization library already used by the project.
- For projects using `ngx-translate`, continue using its existing conventions.
- Keep translation keys consistent across languages.
- Do not hardcode user-facing strings when localization is required.
- Never build a translation key or user-facing translated string by appending or concatenating fragments. Always use one complete, searchable translation key/string.
- Avoid patterns such as `'common.' + action`, `prefix + '.title'` or splitting one sentence across multiple translation entries.
- Write the complete translation key directly in the template or code so it can be found with a normal text search.
- Keep the full translated sentence in a single translation entry; do not compose sentences from smaller translated fragments.
- Follow the existing static asset structure.

# 14. Formatting, Linting and Build

- Respect existing Prettier, ESLint and Stylelint configuration.
- Do not introduce new formatting or linting tools unnecessarily.
- Follow existing naming conventions.
- Keep imports clean and remove unused code.
- Do not leave commented-out code or temporary debugging statements.

Before finishing:
1. Run relevant lint commands.
2. Run focused unit tests.
3. Run the build when appropriate.
4. Fix errors introduced by your changes.
5. Report any checks that could not be executed.

Do not fix unrelated existing issues unless explicitly requested.

# 15. Implementation Workflow

For every development task:

1. **Understand** – Inspect the relevant code, Angular version and existing architecture.
2. **Plan** – Identify the smallest reasonable implementation.
3. **Implement** – Follow the architecture and coding conventions.
4. **Test** – Add or update relevant unit tests.
5. **Verify** – Run lint, tests and build as appropriate.
6. **Review** – Check for unnecessary abstractions, duplicated state, excessive private methods and overcomplicated logic.

## Final Code Review Checklist

- [ ] Implementation is as simple as reasonably possible.
- [ ] No unnecessary abstractions, methods or dependencies were introduced.
- [ ] No `any` types are used.
- [ ] Unknown values use `unknown` with appropriate type narrowing.
- [ ] Signals and computed values are used for application state.
- [ ] Effects are used only for genuine side effects.
- [ ] Signals are the default for state; RxJS is used where stream semantics provide a clear benefit.
- [ ] API services contain only API communication logic.
- [ ] Facades handle application state and API orchestration.
- [ ] Facades propagate errors instead of swallowing them.
- [ ] Smart components handle user-facing errors.
- [ ] Dumb components remain presentation-focused.
- [ ] Non-trivial components use separate TypeScript, HTML and SCSS files, consistent with project conventions.
- [ ] Component files contain no application model/type declarations; shared or domain models live in the appropriate model location.
- [ ] Translation keys and translated strings are complete and searchable, never assembled by appending fragments.
- [ ] BEM naming conventions are followed for application-owned CSS classes.
- [ ] SCSS nesting is kept shallow and selectors remain maintainable.
- [ ] Variables and lambda parameters have descriptive names.
- [ ] MSW is used for development mocking.
- [ ] Production does not initialize mocks.
- [ ] Relevant unit tests are included.
- [ ] No unrelated code was changed.

**Most importantly: Write code as if another developer will need to understand and maintain it immediately. Prefer clarity and simplicity over cleverness, abstraction and unnecessary architectural complexity.**
