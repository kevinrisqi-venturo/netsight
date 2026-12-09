import 'package:flutter/material.dart';
import 'package:netsight/src/core/netsight.dart';
import 'package:netsight/src/ui/overlay/netsight_overlay_bubble.dart';

/// A draggable floating button with live call stats that opens the inspector
/// when tapped.
///
/// Place it in a [Stack] above the app (for example inside
/// `MaterialApp.builder`) so it stays on top of every route:
///
/// ```dart
/// Stack(children: [child, NetSightOverlayButton(netsight: netsight)])
/// ```
///
/// Unlike [NetSightConfiguration.showOverlayBubble], it is visible before the
/// first call and does not depend on the navigator's overlay. It hides while
/// the inspector is open.
class NetSightOverlayButton extends StatelessWidget {
  const NetSightOverlayButton({super.key, required this.netsight});

  final NetSight netsight;

  @override
  Widget build(BuildContext context) {
    final core = netsight.core;
    return ValueListenableBuilder<bool>(
      valueListenable: core.inspectorOpenedListenable,
      builder: (context, opened, _) {
        if (opened) {
          return const SizedBox.shrink();
        }
        return NetSightOverlayBubble(
          callsStream: core.callsStream,
          storage: core.configuration.netsightStorage,
          showWhenEmpty: true,
          onTap: () => core.navigateToCallListScreen(),
          onDismiss: () {},
        );
      },
    );
  }
}
