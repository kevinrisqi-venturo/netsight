import 'package:netsight/netsight.dart';
import 'package:test/test.dart';

TypeMatcher<NetSightHttpError> buildErrorMatcher({
  bool? checkError,
  bool? checkStacktrace,
}) {
  var matcher = const TypeMatcher<NetSightHttpError>();
  if (checkError == true) {
    matcher = matcher.having(
      (error) => error.error.toString(),
      "error",
      isNotEmpty,
    );
  }
  if (checkStacktrace == true) {
    matcher = matcher.having(
      (error) => error.stackTrace.toString(),
      "stackTrace",
      isNotEmpty,
    );
  }

  return matcher;
}
