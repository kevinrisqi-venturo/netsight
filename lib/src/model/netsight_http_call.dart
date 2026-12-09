import 'package:netsight/src/model/netsight_http_error.dart';
import 'package:netsight/src/model/netsight_http_request.dart';
import 'package:netsight/src/model/netsight_http_response.dart';
import 'package:equatable/equatable.dart';

/// Definition of http calls data holder.
// ignore: must_be_immutable
class NetSightHttpCall extends Equatable {
  NetSightHttpCall(this.id);

  final int id;
  final DateTime createdTime = DateTime.now();
  String client = '';
  bool loading = true;
  bool secure = false;
  String method = '';
  String endpoint = '';
  String server = '';
  String uri = '';
  int duration = 0;
  bool isReplay = false;
  bool isDuplicate = false;
  String? tag;

  NetSightHttpRequest? request;
  NetSightHttpResponse? response;
  NetSightHttpError? error;

  @override
  List<Object?> get props => [
    id,
    createdTime,
    client,
    loading,
    secure,
    method,
    endpoint,
    server,
    uri,
    duration,
    isReplay,
    isDuplicate,
    tag,
    request,
    response,
    error,
  ];
}
