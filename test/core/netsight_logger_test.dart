import 'package:netsight/src/services/logger/netsight_logger.dart';
import 'package:netsight/src/model/netsight_log.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late NetSightLogger netsightLogger;
  setUp(() {
    netsightLogger = NetSightLogger(maximumSize: 1000);
  });

  group("NetSightLogger", () {
    test("should add log", () {
      final log = NetSightLog(message: "test");

      netsightLogger.add(log);

      expect(netsightLogger.logs, [log]);
    });

    test("should add logs", () {
      final logs = [NetSightLog(message: "test"), NetSightLog(message: "test2")];

      netsightLogger.addAll(logs);

      expect(netsightLogger.logs, logs);
    });

    test("should clear logs", () {
      final logs = [NetSightLog(message: "test"), NetSightLog(message: "test2")];

      netsightLogger.addAll(logs);

      expect(netsightLogger.logs.isNotEmpty, true);

      netsightLogger.clearLogs();

      expect(netsightLogger.logs.isEmpty, true);
    });

    test(
      "should return empty android raw logs on non-android platforms",
      () async {
        debugDefaultTargetPlatformOverride = TargetPlatform.windows;
        final logs = await netsightLogger.getAndroidRawLogs();
        expect(logs, '');
        debugDefaultTargetPlatformOverride = null;
      },
    );

    test("clearAndroidRawLogs should complete without throwing on non-android platforms", () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      expect(netsightLogger.clearAndroidRawLogs(), completes);
      debugDefaultTargetPlatformOverride = null;
    });
  });
}
