import 'package:netsight/src/model/netsight_configuration.dart';
import 'package:netsight/src/core/netsight_core.dart';
import 'package:netsight/src/model/netsight_http_call.dart';
import 'package:netsight/src/model/netsight_http_response.dart';
import 'package:netsight/src/model/netsight_http_request.dart';
import 'package:netsight/src/model/netsight_http_error.dart';
import 'package:netsight/src/ui/stats/stats_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockNetSightCore extends Mock implements NetSightCore {}

class MockNetSightConfiguration extends Mock implements NetSightConfiguration {}

void main() {
  late MockNetSightCore mockNetSightCore;
  late MockNetSightConfiguration mockNetSightConfiguration;

  setUp(() {
    mockNetSightCore = MockNetSightCore();
    mockNetSightConfiguration = MockNetSightConfiguration();
    when(() => mockNetSightConfiguration.directionality)
        .thenReturn(TextDirection.ltr);
    when(() => mockNetSightCore.configuration).thenReturn(mockNetSightConfiguration);
  });

  Widget createTestWidget(Widget child) {
    return MaterialApp(home: child);
  }

  testWidgets('StatsPage renders overview and insights tabs correctly', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1000, 4000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final calls = [
      NetSightHttpCall(1)
        ..method = 'GET'
        ..server = 'api.example.com'
        ..endpoint = '/api/v1/users'
        ..duration = 1500
        ..loading = false
        ..request = (NetSightHttpRequest()..size = 200)
        ..response = (NetSightHttpResponse()
          ..status = 200
          ..size = 1000),
      NetSightHttpCall(2)
        ..method = 'POST'
        ..server = 'api.example.com'
        ..endpoint = '/api/v1/upload'
        ..duration = 3000
        ..loading = false
        ..error = (NetSightHttpError()..error = 'Timeout')
        ..request = (NetSightHttpRequest()..size = 5000)
        ..response = (NetSightHttpResponse()
          ..status = 500
          ..size = 50),
    ];

    when(() => mockNetSightCore.callsStream)
        .thenAnswer((_) => Stream.value(calls));
    when(() => mockNetSightCore.getCalls()).thenReturn(calls);

    await tester.pumpWidget(createTestWidget(StatsPage(mockNetSightCore)));
    await tester.pumpAndSettle();

    // Verify tabs
    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Stats'), findsOneWidget);

    // Verify overview tab components
    expect(find.text('Total Data'), findsOneWidget);
    expect(find.text('Status Distribution'), findsOneWidget);
    expect(find.text('HTTP Methods'), findsOneWidget);

    // Switch to insights tab
    await tester.tap(find.text('Stats'));
    await tester.pumpAndSettle();

    // Verify insights tab components
    expect(find.text('Top 3 Slowest', skipOffstage: false), findsOneWidget);
    expect(find.text('Recent Errors', skipOffstage: false), findsOneWidget);
    expect(find.text('Largest Payloads', skipOffstage: false), findsOneWidget);

    // Verify some insight data is rendered
    expect(find.text('/api/v1/users', skipOffstage: false), findsWidgets);
    expect(find.text('/api/v1/upload', skipOffstage: false), findsWidgets);
  });
}
