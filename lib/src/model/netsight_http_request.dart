import 'package:netsight/src/model/netsight_cookie.dart';
import 'package:netsight/src/model/netsight_form_data_file.dart';
import 'package:netsight/src/model/netsight_form_data_field.dart';
import 'package:equatable/equatable.dart';

/// Definition of http request data holder.
// ignore: must_be_immutable
class NetSightHttpRequest extends Equatable {
  int size = 0;
  DateTime time = DateTime.now();
  Map<String, String> headers = <String, String>{};
  dynamic body = '';
  String? contentType = '';
  List<NetSightCookie> cookies = [];
  Map<String, dynamic> queryParameters = <String, dynamic>{};
  List<NetSightFormDataFile>? formDataFiles;
  List<NetSightFormDataField>? formDataFields;

  @override
  List<Object?> get props => [
    size,
    time,
    headers,
    body,
    contentType,
    cookies,
    queryParameters,
    formDataFiles,
    formDataFields,
  ];
}
