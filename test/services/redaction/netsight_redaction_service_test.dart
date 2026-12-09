import 'package:netsight/netsight.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NetSightRedactionService', () {
    test('does nothing when no redaction rules are configured', () {
      final config = NetSightConfiguration();
      final call = NetSightHttpCall(1)
        ..request = (NetSightHttpRequest()
          ..headers = {'Authorization': 'Bearer 12345'}
          ..body = '{"password": "secret"}')
        ..response = (NetSightHttpResponse()
          ..headers = {'Set-Cookie': 'session=abc'}
          ..body = {'token': 'xyz'});

      final service = NetSightRedactionService(configuration: config);
      expect(service.isEnabled, isFalse);

      service.redactCall(call);

      expect(call.request?.headers['Authorization'], 'Bearer 12345');
      expect(call.request?.body, '{"password": "secret"}');
      expect(call.response?.headers?['Set-Cookie'], 'session=abc');
      expect((call.response?.body as Map)['token'], 'xyz');
    });

    test('redacts headers case-insensitively', () {
      final config = NetSightConfiguration(
        redactedHeaders: {'authorization', 'x-api-key'},
      );
      final call = NetSightHttpCall(1)
        ..request = (NetSightHttpRequest()
          ..headers = {
            'AUTHORIZATION': 'Bearer secret_token',
            'X-Api-Key': '123-abc',
            'Content-Type': 'application/json',
          })
        ..response = (NetSightHttpResponse()
          ..headers = {'x-api-key': 'echoed_key', 'Server': 'nginx'});

      final service = NetSightRedactionService(configuration: config);
      service.redactCall(call);

      expect(call.request?.headers['AUTHORIZATION'], '[REDACTED]');
      expect(call.request?.headers['X-Api-Key'], '[REDACTED]');
      expect(call.request?.headers['Content-Type'], 'application/json');

      expect(call.response?.headers?['x-api-key'], '[REDACTED]');
      expect(call.response?.headers?['Server'], 'nginx');
    });

    test('redacts query parameters, form fields, and cookies', () {
      final config = NetSightConfiguration(
        redactedHeaders: {'cookie'},
        redactedBodyKeys: {'token', 'password'},
      );
      final call = NetSightHttpCall(1)
        ..request = (NetSightHttpRequest()
          ..queryParameters = {'token': 'query_token_123', 'limit': 10}
          ..formDataFields = [
            NetSightFormDataField('password', 'p@ssword'),
            NetSightFormDataField('username', 'netsight_user'),
          ]
          ..cookies = [
            NetSightCookie('session', 'secret_session'),
            NetSightCookie('theme', 'dark'),
          ]);

      final service = NetSightRedactionService(configuration: config);
      service.redactCall(call);

      expect(call.request?.queryParameters['token'], '[REDACTED]');
      expect(call.request?.queryParameters['limit'], 10);

      expect(call.request?.formDataFields?[0].value, '[REDACTED]');
      expect(call.request?.formDataFields?[1].value, 'netsight_user');

      expect(call.request?.cookies[0].value, '[REDACTED]');
      expect(call.request?.cookies[1].value, '[REDACTED]');
    });

    test('redacts sensitive query parameters in uri and endpoint', () {
      final config = NetSightConfiguration(redactedBodyKeys: {'token', 'key'});
      final call = NetSightHttpCall(1)
        ..uri = 'https://example.com/api?token=secret123&user=john'
        ..endpoint = '/api?key=my_key&page=1';

      final service = NetSightRedactionService(configuration: config);
      service.redactCall(call);

      expect(call.uri, contains('token=%5BREDACTED%5D'));
      expect(call.uri, contains('user=john'));
      expect(call.endpoint, contains('key=%5BREDACTED%5D'));
      expect(call.endpoint, contains('page=1'));
    });

    test('redacts JSON string and Map bodies recursively', () {
      final config = NetSightConfiguration(
        redactedBodyKeys: {'password', 'credit_card', 'secret'},
      );
      final service = NetSightRedactionService(configuration: config);

      // JSON string body
      final request = NetSightHttpRequest()
        ..body =
            '{"user": {"Password": "my-password", "name": "John"}, "credit_CARD": "4111"}';

      service.redactRequest(request);

      expect(request.body, contains('"Password":"[REDACTED]"'));
      expect(request.body, contains('"credit_CARD":"[REDACTED]"'));
      expect(request.body, contains('"name":"John"'));

      // Map body
      final response = NetSightHttpResponse()
        ..body = {
          'data': [
            {'Secret': 'top-secret', 'id': 1},
            {
              'id': 2,
              'nested': {'secret': 'nested-secret'},
            },
          ],
        };

      service.redactResponse(response);
      final responseData = (response.body as Map)['data'] as List;
      expect(responseData[0]['Secret'], '[REDACTED]');
      expect(responseData[0]['id'], 1);
      expect((responseData[1]['nested'] as Map)['secret'], '[REDACTED]');
    });
  });
}
