import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'core/constants/app_constants.dart';
import 'core/di/injection.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/attendance/presentation/cubit/location_access_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(GeoAttendanceApp(locationAccessCubit: getIt<LocationAccessCubit>()));
}

class GeoAttendanceApp extends StatefulWidget {
  final LocationAccessCubit locationAccessCubit;

  const GeoAttendanceApp({super.key, required this.locationAccessCubit});

  @override
  State<GeoAttendanceApp> createState() => _GeoAttendanceAppState();
}

class _GeoAttendanceAppState extends State<GeoAttendanceApp> with WidgetsBindingObserver {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _router = AppRouter.create(widget.locationAccessCubit);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Precise location can be revoked from OS Settings while backgrounded —
    // re-check on resume so the router redirect and onboarding UI reflect
    // reality instead of staying on stale state indefinitely.
    if (state == AppLifecycleState.resumed) {
      widget.locationAccessCubit.check();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: widget.locationAccessCubit,
      child: MaterialApp.router(
        title: AppConstants.appName,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        routerConfig: _router,
      ),
    );
  }
}
