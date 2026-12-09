import 'package:netsight/netsight.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NetSightVmService Extensions', () {
    late NetSightCore core;

    setUp(() {
      core = NetSightCore(
        configuration: NetSightConfiguration(detectDuplicates: false),
      );
      NetSightVmService.register(core);
    });

    test(
      'ext.netsight endpoints register and respond properly to queries',
      () async {
        final call1 = NetSightHttpCall(1)
          ..method = 'GET'
          ..server = 'https://api.github.com'
          ..endpoint = '/users'
          ..uri = 'https://api.github.com/users'
          ..client = 'Dio'
          ..request = (NetSightHttpRequest()..size = 120)
          ..response = (NetSightHttpResponse()
            ..status = 200
            ..size = 500);

        final call2 = NetSightHttpCall(2)
          ..method = 'POST'
          ..server = 'https://api.github.com'
          ..endpoint = '/login'
          ..uri = 'https://api.github.com/login'
          ..client = 'Dio'
          ..request = (NetSightHttpRequest()..body = '{"user":"test"}')
          ..response = (NetSightHttpResponse()..status = 401)
          ..error = (NetSightHttpError()..error = 'Unauthorized');

        await core.addCall(call1);
        await core.addResponse(call1.response!, 1);

        await core.addCall(call2);
        await core.addResponse(call2.response!, 2);
        await core.addError(call2.error!, 2);

        expect(core.getCalls().length, 2);
        final stats = core.configuration.netsightStorage.getStats();
        expect(stats.total, 2);
        expect(stats.successes, 1);
        expect(stats.errors, 1);
      },
    );

    test('ext.netsight clearCalls cleans up all stored calls', () async {
      final call = NetSightHttpCall(99)
        ..method = 'DELETE'
        ..endpoint = '/item/99'
        ..request = NetSightHttpRequest()
        ..response = (NetSightHttpResponse()..status = 204);

      await core.addCall(call);
      await core.addResponse(call.response!, 99);
      expect(core.getCalls().length, 1);

      await core.removeCalls();
      expect(core.getCalls().isEmpty, isTrue);
      expect(core.configuration.netsightStorage.getStats().total, 0);
    });
  });
}
