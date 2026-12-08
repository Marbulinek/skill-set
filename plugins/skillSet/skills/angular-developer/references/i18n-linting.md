# Localization, Formatting & Build Verification

## Localization & Static Assets

- Respect the project's existing i18n setup (e.g., `ngx-translate`) and asset structure (`public/i18n/` vs. `src/assets/i18n/`).
- Do not hardcode user-facing strings when localization is required.
- **Searchable, Complete Keys:** Never construct translation keys dynamically (e.g., `'common.' + action`) or concatenate translated sentence fragments. Write full keys directly in templates/code and keep complete sentences in single translation entries.

## Formatting, Linting & Verification

- Respect existing Prettier, ESLint, and Stylelint configs. Do not introduce new linting tools or modify lint/build configs to satisfy preferences in this skill.
- Keep imports clean, remove unused code, and leave no commented-out code or debug logs.
- Inspect `package.json` for existing scripts before running commands. Do not run repo-wide auto-fix commands if they modify unrelated files.
- **Before finishing:** Run relevant lint, focused unit tests, and build checks; fix any errors you introduced; and explicitly report any checks that could not be executed.
