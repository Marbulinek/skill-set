# HTML Templates & SCSS Styling

## HTML Templates

- Prefer modern built-in control flow (`@if`, `@else`, `@for` with `track`, `@switch`) when supported by the installed Angular version.
- Read Signals directly in templates. Avoid method calls or complex expressions in HTML—move presentation logic into `computed()` properties.
- Follow project accessibility conventions; ensure interactive elements have proper labels and semantics.

## SCSS & BEM

- Keep component styles in their respective `.scss` files; avoid inline styles and unnecessary global styles.
- Reuse existing design tokens, variables, and mixins instead of hardcoding colors, spacing, or typography.
- **BEM Naming:** Use `block__element--modifier` for application-owned classes (using the component name as the block) unless the project uses another established convention. Never rename classes from third-party libraries or existing design systems.
- **Selectors:** Use `&` nesting in SCSS, keep nesting shallow (max 2–3 levels), avoid long descendant selectors, and never use `!important` without a justified technical reason.

```scss
.user-card {
  &__header { display: flex; }
  &__title { font-weight: 600; }
  &--compact { padding: 8px; }
}
```
