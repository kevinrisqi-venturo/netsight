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
