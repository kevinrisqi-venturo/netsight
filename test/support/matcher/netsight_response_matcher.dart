import 'package:netsight/netsight.dart';
import 'header_matcher.dart';
import 'package:test/test.dart';

TypeMatcher<NetSightHttpResponse> buildResponseMatcher({
  int? status,
  int? size,
  bool? checkTime,
  String? body,
  Map<String, String>? headers,
}) {
  var matcher = const TypeMatcher<NetSightHttpResponse>();
  if (status != null) {
    matcher = matcher.having(
      (response) => response.status,
      "status",
      equals(status),
    );
  }
  if (size != null) {
    matcher = matcher.having((response) => response.size, "size", equals(size));
  }
  if (checkTime == true) {
    matcher = matcher.having(
      (response) => response.time.millisecondsSinceEpoch,
      "time",
      greaterThan(0),
    );
  }
  if (body != null) {
    matcher = matcher.having(
      (response) => response.body.toString(),
      "body",
      equals(body),
    );
  }
  if (headers != null) {
    for (var header in headers.entries) {
      matcher = matcher.having(
        (response) {
          return response.headers;
        },
        "header",
        HeaderMatcher(header),
      );
    }
  }
  return matcher;
}
