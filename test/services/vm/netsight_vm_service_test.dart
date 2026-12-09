import 'package:netsight/netsight.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('NetSightVmService registration executes without crashing', () {
    final netsight = NetSight();
    expect(netsight, isNotNull);
  });
}
