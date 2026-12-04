# Mocking, Environments & Unit Testing

## MSW & Environments

- Use **Mock Service Worker (MSW)** in a dedicated `mocks/` folder (`handlers/`, `data/`, `browser.ts`, `server.ts`) when introducing or maintaining API mocks, unless the project already uses another working mock setup.
- Organize mock handlers by domain, keep mock responses aligned with backend API contracts, and never hardcode mock data inside components or facades.
- Control MSW via Angular environment files (`environment.useMocks`). **Production builds must never start or register MSW.** Do not scatter environment checks across components.

## Unit Testing

- Respect existing TestBed setup, test utilities, and component harnesses. Avoid brittle DOM assertions and unnecessary test abstractions.
- Test meaningful behavior and state transitions rather than implementation details. Mock API services when testing facades or smart components.

**Coverage Targets:**
- **Services:** Endpoints, HTTP methods, request parameters/payloads.
- **Facades:** API calls, state updates, `isLoading` transitions, `computed()` values, and error propagation.
- **Smart Components:** User interactions, facade integration, state rendering, and error handling/notifications.
- **Dumb Components:** Input rendering, emitted outputs, and local UI behavior.
