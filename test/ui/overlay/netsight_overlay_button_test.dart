import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:netsight/netsight.dart';

void main() {
  group('NetSightOverlayButton', () {
    late NetSight netsight;

    Future<void> pumpApp(WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          navigatorKey: netsight.getNavigatorKey(),
          home: const Scaffold(body: Text('home')),
          builder: (context, child) => Stack(
            children: [child!, NetSightOverlayButton(netsight: netsight)],
          ),
        ),
      );
      await tester.pump();
    }

    setUp(() {
      netsight = NetSight(
        configuration: NetSightConfiguration(showInspectorOnShake: false),
      );
    });

    testWidgets('is visible before any call is recorded', (tester) async {
      await pumpApp(tester);

      expect(find.byIcon(Icons.search), findsOneWidget);
      expect(find.text('0'), findsOneWidget);
    });

    testWidgets('shows live call stats', (tester) async {
      await pumpApp(tester);

      final call = NetSightHttpCall(1)
        ..method = 'GET'
        ..endpoint = '/test'
        ..request = NetSightHttpRequest()
        ..response = NetSightHttpResponse();
      netsight.core.addCall(call);
      netsight.core.addResponse(NetSightHttpResponse()..status = 200, 1);
      await tester.pump();
      await tester.pump();

      expect(find.byIcon(Icons.check), findsOneWidget);
      expect(find.text('1'), findsNWidgets(2));
    });

    testWidgets('hides while the inspector is open', (tester) async {
      await pumpApp(tester);

      netsight.core.inspectorOpenedListenable.value = true;
      await tester.pump();
      expect(find.byIcon(Icons.search), findsNothing);

      netsight.core.inspectorOpenedListenable.value = false;
      await tester.pump();
      expect(find.byIcon(Icons.search), findsOneWidget);
    });

    testWidgets('can be dragged', (tester) async {
      await pumpApp(tester);

      final before = tester.getTopLeft(find.byIcon(Icons.search));
      await tester.drag(find.byIcon(Icons.search), const Offset(-100, 200));
      await tester.pump();
      final after = tester.getTopLeft(find.byIcon(Icons.search));

      expect(after.dx, lessThan(before.dx));
      expect(after.dy, greaterThan(before.dy));
    });
  });
}
