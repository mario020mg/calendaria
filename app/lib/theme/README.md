# lib/theme/

`app_theme.dart` defines the app's single (dark) visual style:

- `AppColors` — the raw color palette (backgrounds, brand
  violet/teal/amber, semantic error/success, text/outline colors).
- `AppStatusColors` — theme extension for the status colours the
  `ColorScheme` has no role for: `success`, `moderate` (lime), `warning`
  (amber) and `severe` (orange). Read it with `AppStatusColors.of(context)`.
  Danger is `colorScheme.error`; secondary text is `onSurfaceVariant`.
  Widgets should not hold status hex values of their own.
- `aiCalendarTheme()` — builds the `ThemeData` passed to `MaterialApp` in
  `main.dart`, derived from `AppColors`. It also sets the one
  `pageTransitionsTheme` (zoom transition on every platform) that all
  `MaterialPageRoute`s use — don't give individual routes their own
  transition. Its builder, `_AppPageTransitionsBuilder`, skips the zoom
  when the system "reduce motion" setting is on.

There is currently no light theme or theme-switching — `MaterialApp` in
`lib/main.dart` always uses `aiCalendarTheme()`.
