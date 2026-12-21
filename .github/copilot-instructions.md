# Earth Mart Flutter Rules

## Stack
- Flutter with Dart, Material 3
- State management: **Provider** (`provider` package) with `ChangeNotifier`. Do not use Bloc, Riverpod, GetX, or any other state management package.
- Navigation: `go_router`

## UI Rules
- Use colors and text styles from `lib/core/theme/app_theme.dart`. Never hardcode colors.
- Do not hardcode screen widths like 390. Use Expanded, Flexible, and LayoutBuilder so the UI is responsive.
- Break every screen into small reusable widgets. No `build` method longer than ~80 lines.
- Use `const` constructors wherever possible.
- Handle loading, error, and empty states on every screen that shows a list.

## Folder Structure (feature-first)
- Customer screens: `lib/customer/<feature>/`
- Rider screens: `lib/rider/<feature>/`
- Shared widgets: `lib/core/widgets/`
- Inside each feature folder:
  - `models/` for plain Dart data classes
  - `providers/` for ChangeNotifier classes
  - `screens/` for full pages
  - `widgets/` for feature-specific widgets
  - `data/` for dummy data and, later, repositories

## Provider Rules
- Business logic lives in `ChangeNotifier` classes (for example `CartProvider`, `ProductProvider`), never inside widgets.
- Always call `notifyListeners()` after changing state.
- Expose lists as unmodifiable getters (`List.unmodifiable(_items)`) so the UI cannot mutate them directly.
- Use `context.watch<T>()` inside `build()` to display data.
- Use `context.read<T>()` inside callbacks like `onPressed`. Never use `read` to display data.
- Use `Consumer<T>` or `context.select` to limit rebuilds to the smallest widget that needs the data.
- Register providers with `MultiProvider` at the top of the app in `lib/app.dart`. Providers needed only by one feature may be scoped to that feature's route.
- Dispose controllers, streams, and timers in the provider's `dispose()` method.
- Do not call `notifyListeners()` after a provider is disposed.

## Data Rules
- Use dummy data in a separate `data/` file for now. No API calls yet.
- Access data through a repository class so Firebase can replace the dummy data later without changing the UI.

## Code Quality
- Add a short comment above each widget and provider explaining its purpose.
- Use clear names (`CartProvider`, `ProductCard`), not `Provider1` or `MyWidget`.
- Keep files small. Split any file over ~200 lines.