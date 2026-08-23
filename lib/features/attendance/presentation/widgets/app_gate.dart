import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/location_access.dart';
import '../cubit/location_access_cubit.dart';
import '../cubit/location_access_state.dart';
import '../screens/attendance_screen.dart';
import '../screens/onboarding_location_screen.dart';

/// Root-level gate: watches [LocationAccessCubit] and builds the correct
/// screen directly, rather than routing between them.
class AppGate extends StatelessWidget {
  const AppGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocationAccessCubit, LocationAccessState>(
      builder: (context, state) {
        return state.access == LocationAccess.preciseGranted
            ? const AttendanceScreen()
            : const OnboardingLocationScreen();
      },
    );
  }
}
