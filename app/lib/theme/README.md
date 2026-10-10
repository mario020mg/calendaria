# lib/theme/

`app_theme.dart` defines the app's single (dark) visual style:

- `AppColors` — the raw color palette (backgrounds, brand
  violet/teal/amber, semantic error/success, text/outline colors).
- `aiCalendarTheme()` — builds the `ThemeData` passed to `MaterialApp` in
  `main.dart`, derived from `AppColors`.

There is currently no light theme or theme-switching — `MaterialApp` in
`lib/main.dart` always uses `aiCalendarTheme()`.
