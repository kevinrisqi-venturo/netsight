import 'dart:async';

import 'package:netsight/src/services/storage/netsight_storage.dart';
import 'package:flutter/widgets.dart';

/// Interface for external notification adapters (e.g. `netsight_notification`).
abstract interface class NetSightNotificationAdapter {
  /// Configures the notification adapter and registers [openInspectorCallback].
  void configure({required VoidCallback openInspectorCallback});

  /// Displays or updates the notification with the latest [stats].
  FutureOr<void> showStatsNotification({
    required BuildContext context,
    required NetSightStats stats,
  });

  /// Disposes any resources held by the adapter.
  void dispose() {}
}
