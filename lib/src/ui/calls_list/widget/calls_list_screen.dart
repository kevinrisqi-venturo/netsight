import 'package:netsight/src/model/netsight_http_call.dart';
import 'package:netsight/src/ui/calls_list/model/calls_list_sort_option.dart';
import 'package:netsight/src/ui/calls_list/widget/call_list_item_widget.dart';
import 'package:netsight/src/ui/common/scroll_behavior.dart';
import 'package:material_ui/material_ui.dart';

/// Widget which displays calls list. It's hosted in tab in calls list page.
class CallsListScreen extends StatelessWidget {
  const CallsListScreen({
    super.key,
    required this.calls,
    this.sortOption,
    this.sortAscending = false,
    required this.onListItemClicked,
  });

  final List<NetSightHttpCall> calls;
  final CallsListSortOption? sortOption;
  final bool sortAscending;
  final void Function(NetSightHttpCall) onListItemClicked;

  /// Returns sorted calls based [sortOption] and [sortAscending].
  List<NetSightHttpCall> get _sortedCalls => switch (sortOption) {
    CallsListSortOption.time =>
      sortAscending
          ? (calls..sort(
              (NetSightHttpCall call1, NetSightHttpCall call2) =>
                  call1.createdTime.compareTo(call2.createdTime),
            ))
          : (calls..sort(
              (NetSightHttpCall call1, NetSightHttpCall call2) =>
                  call2.createdTime.compareTo(call1.createdTime),
            )),
    CallsListSortOption.responseTime =>
      sortAscending
          ? (calls
              ..sort()
              ..sort(
                (NetSightHttpCall call1, NetSightHttpCall call2) =>
                    call1.response?.time.compareTo(call2.response!.time) ?? -1,
              ))
          : (calls..sort(
              (NetSightHttpCall call1, NetSightHttpCall call2) =>
                  call2.response?.time.compareTo(call1.response!.time) ?? -1,
            )),
    CallsListSortOption.responseCode =>
      sortAscending
          ? (calls..sort(
              (NetSightHttpCall call1, NetSightHttpCall call2) =>
                  call1.response?.status?.compareTo(call2.response!.status!) ??
                  -1,
            ))
          : (calls..sort(
              (NetSightHttpCall call1, NetSightHttpCall call2) =>
                  call2.response?.status?.compareTo(call1.response!.status!) ??
                  -1,
            )),
    CallsListSortOption.responseSize =>
      sortAscending
          ? (calls..sort(
              (NetSightHttpCall call1, NetSightHttpCall call2) =>
                  call1.response?.size.compareTo(call2.response!.size) ?? -1,
            ))
          : (calls..sort(
              (NetSightHttpCall call1, NetSightHttpCall call2) =>
                  call2.response?.size.compareTo(call1.response!.size) ?? -1,
            )),
    CallsListSortOption.endpoint =>
      sortAscending
          ? (calls..sort(
              (NetSightHttpCall call1, NetSightHttpCall call2) =>
                  call1.endpoint.compareTo(call2.endpoint),
            ))
          : (calls..sort(
              (NetSightHttpCall call1, NetSightHttpCall call2) =>
                  call2.endpoint.compareTo(call1.endpoint),
            )),
    _ => calls,
  };

  @override
  Widget build(BuildContext context) {
    return ScrollConfiguration(
      behavior: CustomScrollBehavior(),
      child: ListView.builder(
        itemCount: calls.length,
        itemBuilder: (_, int index) =>
            CallListItemWidget(_sortedCalls[index], onListItemClicked),
      ),
    );
  }
}
