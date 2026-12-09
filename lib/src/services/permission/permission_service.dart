/// Storage permission gate. This compat variant never requests a runtime
/// permission: exports are written to the app's own directory, which needs none
/// on Android or iOS. Kept as a stub so [ExportService] is unchanged.
class PermissionService {
  /// Always true: no permission is needed for app-private storage.
  static Future<bool> getPermissionStatus() async => true;

  /// Always true and never shows a permission dialog.
  static Future<bool> requestPermission() async => true;
}
