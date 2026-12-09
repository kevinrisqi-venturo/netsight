import 'package:netsight/netsight.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'mock/mocked_data.dart';

void main() {
  group("NetSight", () {
    late NetSight netsight;
    late NetSightStorage netsightStorage;
    late NetSightLogger netsightLogger;
    setUp(() {
      netsightStorage = NetSightMemoryStorage(maxCallsCount: 1000);
      netsightLogger = NetSightLogger(maximumSize: 1000);
      netsight = NetSight(
        configuration: NetSightConfiguration(
          showInspectorOnShake: false,

          logger: netsightLogger,
          storage: netsightStorage,
        ),
      );
    });

    test("should set new navigator key", () {
      final navigatorKey = GlobalKey<NavigatorState>();

      expect(netsight.getNavigatorKey() != navigatorKey, true);

      netsight.setNavigatorKey(navigatorKey);

      expect(netsight.getNavigatorKey() == navigatorKey, true);
    });

    test("should add log", () {
      final log = NetSightLog(message: "test");

      netsight.addLog(log);

      expect(netsightLogger.logs, [log]);
    });

    test("should add logs", () {
      final logs = [NetSightLog(message: "test 1"), NetSightLog(message: "test 2")];

      netsight.addLogs(logs);

      expect(netsightLogger.logs, logs);
    });

    test("should add call", () {
      final call = MockedData.getFilledHttpCall();

      netsight.addHttpCall(call);

      expect(netsightStorage.getCalls(), [call]);
    });

    test("should add adapter", () {
      final call = MockedData.getFilledHttpCall();
      final adapter = FakeAdapter();
      netsight.addAdapter(adapter);

      adapter.addCallLog(call);

      expect(netsightStorage.getCalls(), [call]);
    });

    test("should return is inspector opened flag", () {
      expect(netsight.isInspectorOpened, false);
    });
  });
}

class FakeAdapter with NetSightAdapter {
  void addCallLog(NetSightHttpCall call) {
    netsightCore.addCall(call);
  }
}
