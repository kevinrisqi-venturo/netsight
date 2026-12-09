import 'package:netsight/src/services/logcat/logcat_service.dart';

import 'package:netsight/src/utils/operating_system.dart';
import 'package:netsight/src/model/netsight_log.dart';
import 'package:rxdart/rxdart.dart';

/// Logger used to handle logs from application.
class NetSightLogger {
  /// Maximum logs size. If 0, logs will be not rotated.
  final int maximumSize;

  /// Subject which keeps logs.
  final BehaviorSubject<List<NetSightLog>> _logsSubject;

  NetSightLogger({required this.maximumSize})
    : _logsSubject = BehaviorSubject.seeded([]);

  /// Getter of stream of logs
  Stream<List<NetSightLog>> get logsStream => _logsSubject.stream;

  /// Getter of all logs
  List<NetSightLog> get logs => _logsSubject.value;

  /// Adds all logs.
  void addAll(Iterable<NetSightLog> logs) {
    for (var log in logs) {
      add(log);
    }
  }

  /// Add one log. It sorts logs after adding new element. If [maximumSize] is
  /// set and max size is reached, first log will be deleted.
  void add(NetSightLog log) {
    final values = _logsSubject.value;
    final count = values.length;
    if (maximumSize > 0 && count >= maximumSize) {
      values.removeAt(0);
    }

    values.add(log);
    values.sort((log1, log2) => log1.timestamp.compareTo(log2.timestamp));
    _logsSubject.add(values);
  }

  /// Clears all logs.
  void clearLogs() => _logsSubject.add([]);

  /// Returns raw logs from Android via ADB.
  Future<String> getAndroidRawLogs() async {
    if (OperatingSystem.isAndroid) {
      return await LogcatService.getAndroidRawLogs();
    }
    return '';
  }

  /// Clears all raw logs.
  Future<void> clearAndroidRawLogs() async {
    if (OperatingSystem.isAndroid) {
      await LogcatService.clearAndroidRawLogs();
    }
  }
}
