import 'package:netsight/src/core/netsight_core.dart';

import 'replay_service_stub.dart'
    if (dart.library.io) 'replay_service_io.dart'
    if (dart.library.js_interop) 'replay_service_web.dart';

import 'package:netsight/src/model/netsight_http_call.dart';
import 'package:flutter/material.dart';

abstract class ReplayService {
  factory ReplayService(NetSightCore core) => ReplayServiceImpl(core);

  Future<void> replayCall({
    required NetSightHttpCall originalCall,
    required BuildContext context,
  });
}
