import 'package:netsight/netsight.dart';
import 'package:netsight/src/services/overlay/netsight_overlay_service.dart';
import 'package:netsight/src/ui/common/theme.dart';
import 'package:netsight/src/ui/overlay/netsight_overlay_bubble.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NetSightOverlayBubble & Service', () {
    testWidgets(
      'NetSightOverlayBubble stays hidden when calls count is 0 and appears when call arrives',
      (tester) async {
        final storage = NetSightMemoryStorage(maxCallsCount: 10);

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Stack(
                children: [
                  NetSightOverlayBubble(
                    callsStream: storage.callsStream,
                    storage: storage,
                    onTap: () {},
                    onDismiss: () {},
                  ),
                ],
              ),
            ),
          ),
        );

        await tester.pump();

        // 0 calls -> SizedBox.shrink(), no Material pill or text rendered
        expect(find.byType(InkWell), findsNothing);
        expect(find.text('0'), findsNothing);

        // Add a successful call
        final call = NetSightHttpCall(1)
          ..method = 'GET'
          ..endpoint = '/test'
          ..request = NetSightHttpRequest()
          ..response = (NetSightHttpResponse()..status = 200);

        storage.addCall(call);
        storage.addResponse(call.response!, 1);
        await tester.pump();
        await tester.pump();

        // Now the bubble is visible with total 1 and success badge 1
        expect(find.byType(InkWell), findsOneWidget);
        expect(find.byIcon(Icons.check), findsOneWidget);
        expect(find.text('1'), findsNWidgets(2)); // Total 1, Success badge 1
      },
    );

    testWidgets(
      'NetSightOverlayBubble renders live call stats and taps callback',
      (tester) async {
        final storage = NetSightMemoryStorage(maxCallsCount: 10);
        var tapped = false;
        var dismissed = false;

        final call = NetSightHttpCall(1)
          ..method = 'GET'
          ..endpoint = '/test'
          ..request = NetSightHttpRequest()
          ..response = (NetSightHttpResponse()..status = 500);

        storage.addCall(call);
        storage.addResponse(call.response!, 1);

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Stack(
                children: [
                  NetSightOverlayBubble(
                    callsStream: storage.callsStream,
                    storage: storage,
                    onTap: () => tapped = true,
                    onDismiss: () => dismissed = true,
                  ),
                ],
              ),
            ),
          ),
        );

        await tester.pump();

        // Stats total should be 1, error badge 1
        expect(find.text('1'), findsNWidgets(2)); // Total and Error both 1

        // Tap the bubble
        await tester.tap(find.byType(NetSightOverlayBubble));
        await tester.pump();

        expect(tapped, isTrue);
        expect(dismissed, isFalse);
      },
    );

    testWidgets(
      'NetSightOverlayBubble renders NetSight emblem and stats when traffic succeeds',
      (tester) async {
        final storage = NetSightMemoryStorage(maxCallsCount: 10);

        final successfulCall = NetSightHttpCall(1)
          ..method = 'GET'
          ..endpoint = '/success'
          ..request = NetSightHttpRequest()
          ..response = (NetSightHttpResponse()..status = 200);

        final failedCall = NetSightHttpCall(2)
          ..method = 'GET'
          ..endpoint = '/fail'
          ..request = NetSightHttpRequest()
          ..response = (NetSightHttpResponse()..status = 500);

        storage.addCall(successfulCall);
        storage.addResponse(successfulCall.response!, 1);
        storage.addCall(failedCall);
        storage.addResponse(failedCall.response!, 2);

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Stack(
                children: [
                  NetSightOverlayBubble(
                    callsStream: storage.callsStream,
                    storage: storage,
                    onTap: () {},
                    onDismiss: () {},
                  ),
                ],
              ),
            ),
          ),
        );

        await tester.pump();

        // NetSight brand emblem (without "NetSight" text label)
        expect(find.byIcon(Icons.search), findsOneWidget);

        // Total 2, success 1, error 1
        expect(find.text('2'), findsOneWidget); // Total calls
        expect(find.byIcon(Icons.check), findsOneWidget); // Success
        expect(
          find.byIcon(Icons.warning_amber_rounded),
          findsOneWidget,
        ); // Error

        // NetSight red circular emblem
        final emblemFinder = find.byWidgetPredicate((widget) {
          if (widget is Container && widget.decoration is BoxDecoration) {
            final box = widget.decoration as BoxDecoration;
            return box.shape == BoxShape.circle &&
                box.color == NetSightAppTheme.lightRed;
          }
          return false;
        });
        expect(emblemFinder, findsOneWidget);
      },
    );

    testWidgets(
      'NetSightOverlayBubble renders redirect badge when HTTP 3xx occurs',
      (tester) async {
        final storage = NetSightMemoryStorage(maxCallsCount: 10);

        final redirectCall = NetSightHttpCall(1)
          ..method = 'GET'
          ..endpoint = '/redirect'
          ..request = NetSightHttpRequest()
          ..response = (NetSightHttpResponse()..status = 302);

        storage.addCall(redirectCall);
        storage.addResponse(redirectCall.response!, 1);

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Stack(
                children: [
                  NetSightOverlayBubble(
                    callsStream: storage.callsStream,
                    storage: storage,
                    onTap: () {},
                    onDismiss: () {},
                  ),
                ],
              ),
            ),
          ),
        );

        await tester.pump();

        expect(find.byIcon(Icons.search), findsOneWidget);
        expect(find.byIcon(Icons.alt_route), findsOneWidget);
        expect(find.text('1'), findsNWidgets(2)); // Total 1, Redirect badge 1
      },
    );

    testWidgets(
      'NetSightOverlayBubble renders loading indicator when calls are in-flight',
      (tester) async {
        final storage = NetSightMemoryStorage(maxCallsCount: 10);

        // Active in-flight call (loading = true)
        final call = NetSightHttpCall(1)
          ..method = 'GET'
          ..endpoint = '/loading'
          ..loading = true
          ..request = NetSightHttpRequest();

        storage.addCall(call);

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Stack(
                children: [
                  NetSightOverlayBubble(
                    callsStream: storage.callsStream,
                    storage: storage,
                    onTap: () {},
                    onDismiss: () {},
                  ),
                ],
              ),
            ),
          ),
        );

        await tester.pump();

        // Total 1, loading 1, CircularProgressIndicator rendered
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        expect(find.text('1'), findsNWidgets(2)); // Total 1, Loading 1
      },
    );

    testWidgets('NetSightOverlayService manages lifecycle', (tester) async {
      final service = NetSightOverlayService();
      expect(service.isInserted, isFalse);

      final navKey = GlobalKey<NavigatorState>();
      final netsight = NetSight(
        configuration: NetSightConfiguration(
          navigatorKey: navKey,
          showOverlayBubble: true,
        ),
      );

      await tester.pumpWidget(
        MaterialApp(
          navigatorKey: navKey,
          home: const Scaffold(body: Center(child: Text('Home'))),
        ),
      );

      // Trigger showOverlayBubble
      netsight.showOverlayBubble();
      await tester.pump();

      expect(find.byType(NetSightOverlayBubble), findsOneWidget);
      expect(netsight.isOverlayBubbleVisible, isTrue);

      // Hide bubble
      netsight.hideOverlayBubble();
      await tester.pump();

      expect(find.byType(NetSightOverlayBubble), findsNothing);
      expect(netsight.isOverlayBubbleVisible, isFalse);

      // Show again
      netsight.showOverlayBubble();
      await tester.pump();

      expect(find.byType(NetSightOverlayBubble), findsOneWidget);

      // Call showInspector and ensure bubble becomes hidden (SizedBox.shrink)
      netsight.showInspector();
      await tester.pumpAndSettle();

      expect(find.byType(NetSightOverlayBubble), findsNothing);
    });
  });
}
