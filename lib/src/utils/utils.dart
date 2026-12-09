import 'package:flutter/foundation.dart' show kReleaseMode, debugPrint;

/// Utils used across multiple classes in app.
class NetSightUtils {
  /// Logs debug text.
  static void log(String logMessage) {
    if (!kReleaseMode) {
      debugPrint(logMessage);
    }
  }
}
