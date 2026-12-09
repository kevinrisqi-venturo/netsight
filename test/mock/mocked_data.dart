import 'package:netsight/src/model/netsight_http_call.dart';
import 'package:netsight/src/model/netsight_http_request.dart';
import 'package:netsight/src/model/netsight_http_response.dart';

class MockedData {
  static NetSightHttpCall getHttpCallWithResponseStatus({
    required int statusCode,
  }) {
    final httpCall = NetSightHttpCall(DateTime.now().millisecondsSinceEpoch)
      ..loading = false;
    httpCall.request = NetSightHttpRequest();
    httpCall.response = NetSightHttpResponse()..status = statusCode;
    return httpCall;
  }

  static NetSightHttpCall getLoadingHttpCall() {
    final httpCall = NetSightHttpCall(DateTime.now().millisecondsSinceEpoch);
    return httpCall;
  }

  static NetSightHttpCall getHttpCall({required int id}) {
    final httpCall = NetSightHttpCall(id);
    return httpCall;
  }

  static NetSightHttpCall getFilledHttpCall() =>
      NetSightHttpCall(DateTime.now().microsecondsSinceEpoch)
        ..loading = false
        ..request = (NetSightHttpRequest()
          ..headers = {}
          ..body = '{"id": 0}'
          ..contentType = "application/json"
          ..size = 0
          ..time = DateTime.now())
        ..response = (NetSightHttpResponse()
          ..headers = {}
          ..body = '{"id": 0}'
          ..size = 0
          ..time = DateTime.now())
        ..method = "POST"
        ..endpoint = "/test"
        ..server = "https://test.com"
        ..secure = true;
}
