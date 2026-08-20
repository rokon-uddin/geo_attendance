import 'package:go_router/go_router.dart';

import '../../features/attendance/domain/entities/location_access.dart';
import '../../features/attendance/presentation/cubit/location_access_cubit.dart';
import '../../features/attendance/presentation/pages/attendance_page.dart';
import '../../features/attendance/presentation/pages/onboarding_location_page.dart';
import 'go_router_refresh_stream.dart';

class AppRouter {
  AppRouter._();

  static const String onboarding = '/onboarding';
  static const String attendance = '/attendance';

  static GoRouter create(LocationAccessCubit cubit) {
    return GoRouter(
      initialLocation: onboarding,
      refreshListenable: GoRouterRefreshStream(cubit.stream),
      redirect: (context, state) {
        final hasPreciseAccess = cubit.state.access == LocationAccess.preciseGranted;
        final isOnboarding = state.matchedLocation == onboarding;

        if (!hasPreciseAccess && !isOnboarding) return onboarding;
        if (hasPreciseAccess && isOnboarding) return attendance;
        return null;
      },
      routes: [
        GoRoute(path: onboarding, builder: (context, state) => const OnboardingLocationPage()),
        GoRoute(path: attendance, builder: (context, state) => const AttendancePage()),
      ],
    );
  }
}
