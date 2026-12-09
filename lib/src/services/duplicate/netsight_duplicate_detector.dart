import 'package:netsight/src/model/netsight_http_call.dart';

class NetSightDuplicateDetector {
  static void inspect({
    required NetSightHttpCall newCall,
    required List<NetSightHttpCall> existingCalls,
    required Duration window,
  }) {
    final cutoff = newCall.createdTime.subtract(window);
    final duplicates = existingCalls
        .where(
          (call) =>
              call.id != newCall.id &&
              call.method == newCall.method &&
              call.endpoint == newCall.endpoint &&
              call.createdTime.isAfter(cutoff),
        )
        .toList();

    if (duplicates.isNotEmpty) {
      newCall.isDuplicate = true;
      for (final duplicate in duplicates) {
        duplicate.isDuplicate = true;
      }
    }
  }
}
