# NetSight

HTTP network inspector and logger for Flutter, with a built-in Dio interceptor.

> Use only in debug/staging builds. NetSight shows full request and response
> headers and bodies, including auth tokens.

## Install

```yaml
dependencies:
  netsight:
    git:
      url: https://github.com/kevinrisqi/netsight.git
      ref: v1.0.0
```

## Usage

```dart
import 'package:dio/dio.dart';
import 'package:netsight/netsight.dart';

final netsight = NetSight(
  configuration: NetSightConfiguration(navigatorKey: navigatorKey),
);
final dioAdapter = NetSightDioAdapter();
netsight.addAdapter(dioAdapter);

final dio = Dio()..interceptors.add(dioAdapter);
```

## License

Apache License 2.0 — see [LICENSE](LICENSE).

Derived from [Alice](https://github.com/jhomlala/alice) and alice_dio by
Jakub Homlala (Apache-2.0). All files have been modified: the package, public
API, and UI strings were renamed, and the Dio adapter was merged into this
package.
