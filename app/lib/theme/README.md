# lib/theme/

`app_theme.dart` defines the app's single (dark) visual style:

- `AppColors` — the raw color palette (backgrounds, brand
  violet/teal/amber, semantic error/success, text/outline colors).
- `AppStatusColors` — theme extension for the status colours the
  `ColorScheme` has no role for: `success`, `moderate` (lime), `warning`
  (amber) and `severe` (orange). Read it with `AppStatusColors.of(context)`.
  Danger is `colorScheme.error`; secondary text is `onSurfaceVariant`.
  Widgets should not hold status hex values of their own.
- `app_metrics.dart` — `AppSpace` (spacing scale: 4, 8, 12, 16 dp) and
  `AppRadius` (`card` 16, `control` 12, `pill` 20). Every card uses
  `AppRadius.card` through the theme's `CardTheme`, so cards share one shape.
  Use these instead of literal `EdgeInsets`, `SizedBox` and `BorderRadius` values.
- `aiCalendarTheme()` — builds the `ThemeData` passed to `MaterialApp` in
  `main.dart`, derived from `AppColors`. It also sets the one
  `pageTransitionsTheme` (zoom transition on every platform) that all
  `MaterialPageRoute`s use — don't give individual routes their own
  transition. Its builder, `_AppPageTransitionsBuilder`, skips the zoom
  when the system "reduce motion" setting is on.

There is currently no light theme or theme-switching — `MaterialApp` in
`lib/main.dart` always uses `aiCalendarTheme()`.
