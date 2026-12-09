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
