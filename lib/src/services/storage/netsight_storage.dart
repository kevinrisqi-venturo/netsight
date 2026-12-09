import 'package:netsight/src/model/netsight_http_call.dart';

import 'dart:async' show FutureOr;

import 'package:netsight/src/model/netsight_http_error.dart';
import 'package:netsight/src/model/netsight_http_response.dart';

/// Definition of call stats.
typedef NetSightStats = ({
  int total,
  int successes,
  int redirects,
  int errors,
  int loading,
});

/// Definition of storage
abstract interface class NetSightStorage {
  /// Stream which returns all HTTP calls on change.
  abstract final Stream<List<NetSightHttpCall>> callsStream;

  /// Max calls number which should be stored.
  abstract final int maxCallsCount;

  /// Returns all HTTP calls.
  List<NetSightHttpCall> getCalls();

  /// Returns stats based on calls.
  NetSightStats getStats();

  /// Searches for call with specific [requestId]. It may return null.
  NetSightHttpCall? selectCall(int requestId);

  /// Adds new call to calls list.
  FutureOr<void> addCall(NetSightHttpCall call);

  /// Adds error to a specific call.
  FutureOr<void> addError(NetSightHttpError error, int requestId);

  /// Adds response to a specific call.
  FutureOr<void> addResponse(NetSightHttpResponse response, int requestId);

  /// Removes all calls.
  FutureOr<void> removeCalls();
}
