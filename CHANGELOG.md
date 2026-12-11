## 1.2.0-compat.1

- Compat variant of 1.2.0 for apps on older plugin majors (see 1.1.1-compat.1).

## 1.2.0

- Added `NetSightVisibilityConfig` to discard request, response, and overview
  sections at capture time, before calls reach storage, exports, sharing, or
  cURL output.
- Added an inspector Settings page with runtime visibility switches; capture
  time hidden sections are locked.
- Added calls-list filtering by HTTP method, status group, and duplicates.
  Filters combine with search and sort, show an active summary with a clear
  action, and display an empty state when nothing matches.
- Logger inserts logs in timestamp order without re-sorting, emits a new
  unmodifiable list on every change, and gained `d`/`i`/`w`/`e` helpers plus an
  optional `tag` on `NetSightLog`.
- Logger tab gained multi-select level chips, case-insensitive search with
  highlighted matches, a visible/total count, clear/copy/share/auto-scroll
  actions, tag labels and per-entry copy buttons.
- Added opt-in `NetSightConsoleLogConfig` (`consoleLogging`) that prints
  redacted completed HTTP calls to the debug console in a boxed format.
- Added per-section copy buttons and an app-bar Copy menu in call details;
  copied text omits hidden sections. Request and response tabs gained
  case-insensitive search across all visible fields with match counts and
  next/previous navigation; hidden sections are not searched.
- Query strings are now stripped from stored URLs/endpoints when query
  parameters are hidden at capture time.

## 1.1.1-compat.1

Compatibility variant for apps that cannot move to the latest plugin majors.
Not a replacement for 1.1.1; it trades two features for a smaller dependency set.

- Removed `sensors_plus`: shake-to-open is gone (`showInspectorOnShake` is kept
  but is a no-op). Use `NetSightOverlayButton` or `NetSight.showInspector()`.
- Removed `open_file`: the export success dialog no longer has a "View file"
  button on Android.
- Removed `permission_handler`: the package never requests a runtime permission
  (iOS storage permission was only used for export and is not needed for
  app-private files).
- Removed the unused `cupertino_ui` dependency, and swapped `material_ui` for
  `package:flutter/material.dart` (Material still ships with Flutter 3.47);
  `material_ui` pulls `flutter_localizations` and `intl ^0.20.3`.
- Lowered constraints: `share_plus ^10.1.4` (uses `Share.share`), `package_info_plus >=9.0.0 <11.0.0`,
  `xml >=6.6.1 <8.0.0`, `dio ^5.7.0`.

## 1.1.1

- Widened `equatable` to `>=2.0.7 <4.0.0` so apps that pin generators on
  equatable 2 (for example `envied_generator`) can resolve.

## 1.1.0

- Added `NetSightOverlayButton`, a draggable floating button to place in a
  `Stack` above the app. It is visible before the first call and hides while
  the inspector is open.
- Added `NetSight.core` and `NetSightCore.inspectorOpenedListenable`.
- `NetSightOverlayBubble` gained `showWhenEmpty`.

## 1.0.0

- Initial release, derived from Alice 2.0.0 and alice_dio 1.4.0 (Apache-2.0).
- Renamed package, public API, and UI strings to NetSight.
- Bundled the Dio interceptor (`NetSightDioAdapter`) into the main package.
