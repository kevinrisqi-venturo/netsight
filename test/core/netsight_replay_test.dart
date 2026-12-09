import 'package:netsight/src/core/netsight_core.dart';
import 'package:netsight/src/services/replay/replay_service.dart';
import 'package:netsight/src/model/netsight_configuration.dart';
import 'package:netsight/src/model/netsight_form_data_file.dart';
import 'package:netsight/src/model/netsight_http_call.dart';
import 'package:netsight/src/model/netsight_http_request.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('NetSightHttpCall has isReplay default false and can be set to true', () {
    final call = NetSightHttpCall(1);
    expect(call.isReplay, false);
    call.isReplay = true;
    expect(call.isReplay, true);
  });

  testWidgets('ReplayService blocks multipart requests and shows dialog', (
    WidgetTester tester,
  ) async {
    final core = NetSightCore(configuration: NetSightConfiguration());
    final service = ReplayService(core);

    final call = NetSightHttpCall(1);
    call.request = NetSightHttpRequest()
      ..formDataFiles = [NetSightFormDataFile('file.txt', 'text/plain', 10)];

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(splashFactory: InkRipple.splashFactory),
        home: Builder(
          builder: (context) {
            return ElevatedButton(
              onPressed: () {
                service.replayCall(originalCall: call, context: context);
              },
              child: const Text('Replay'),
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('Replay'));
    await tester.pumpAndSettle();

    // Should show an error dialog
    expect(find.text('Error'), findsOneWidget);
    expect(
      find.text('Multipart/FormData replays are not yet supported.'),
      findsOneWidget,
    );
  });
}
