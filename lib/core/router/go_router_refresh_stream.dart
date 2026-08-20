import 'dart:async';

import 'package:flutter/foundation.dart';

/// Standard go_router community pattern: turns a Stream into a Listenable so
/// GoRouter's `redirect` re-evaluates whenever the stream emits.
class GoRouterRefreshStream extends ChangeNotifier {
  late final StreamSubscription<dynamic> _subscription;

  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
