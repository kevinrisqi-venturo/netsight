import 'package:netsight/src/services/logger/netsight_logger.dart';
import 'package:netsight/src/ui/calls_list/widget/empty_logs_widget.dart';
import 'package:netsight/src/ui/calls_list/widget/log_list_widget.dart';
import 'package:netsight/src/ui/calls_list/widget/raw_log_list_widget.dart';
import 'package:material_ui/material_ui.dart';

/// Screen hosted in calls list which displays logs list.
class LogsScreen extends StatelessWidget {
  const LogsScreen({
    super.key,
    required this.scrollController,
    this.netsightLogger,
    this.isAndroidRawLogsEnabled = false,
  });

  final ScrollController scrollController;
  final NetSightLogger? netsightLogger;
  final bool isAndroidRawLogsEnabled;

  @override
  Widget build(BuildContext context) => netsightLogger != null
      ? isAndroidRawLogsEnabled
            ? RawLogListWidget(
                scrollController: scrollController,
                getRawLogs: netsightLogger?.getAndroidRawLogs(),
              )
            : LogListWidget(
                logsStream: netsightLogger?.logsStream,
                scrollController: scrollController,
              )
      : const EmptyLogsWidget();
}
