/// Callback for phone shakes
typedef PhoneShakeCallback = void Function();

/// No-op ShakeDetector. This compat variant does not depend on `sensors_plus`,
/// so shake-to-open is unavailable on every platform; open the inspector with
/// `NetSightOverlayButton` or `NetSight.showInspector()` instead.
class ShakeDetector {
  final PhoneShakeCallback? onPhoneShake;
  final double shakeThresholdGravity;
  final int shakeSlopTimeMS;
  final int shakeCountResetTime;

  ShakeDetector.waitForStart({
    this.onPhoneShake,
    this.shakeThresholdGravity = 2.7,
    this.shakeSlopTimeMS = 500,
    this.shakeCountResetTime = 3000,
  });

  ShakeDetector.autoStart({
    this.onPhoneShake,
    this.shakeThresholdGravity = 2.7,
    this.shakeSlopTimeMS = 500,
    this.shakeCountResetTime = 3000,
  });

  /// No-op on unsupported platforms.
  void startListening() {}

  /// No-op on unsupported platforms.
  void stopListening() {}

  /// No-op on unsupported platforms.
  void dispose() {}
}
