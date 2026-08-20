import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Temporary placeholder — Task 15 replaces this with the real permission-gate
// redirect (LocationAccessCubit + onboarding/attendance routes).
class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) =>
            const Scaffold(body: Center(child: CircularProgressIndicator())),
      ),
    ],
  );
}
