import 'package:netsight/src/core/netsight_core.dart';

/// Adapter mixin which is used in http client adapters.
mixin NetSightAdapter {
  late final NetSightCore netsightCore;

  /// Injects [NetSightCore] into adapter.
  void injectCore(NetSightCore netsightCore) => this.netsightCore = netsightCore;
}
