import 'package:netsight/src/core/netsight_core.dart';
import 'package:netsight/src/services/replay/replay_service.dart';
import 'package:netsight/src/model/netsight_http_call.dart';
import 'package:flutter/material.dart';

class ReplayServiceImpl implements ReplayService {
  final NetSightCore core;

  ReplayServiceImpl(this.core);

  @override
  Future<void> replayCall({
    required NetSightHttpCall originalCall,
    required BuildContext context,
  }) => throw UnimplementedError('Not supported on this platform');
}
