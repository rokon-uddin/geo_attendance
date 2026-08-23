import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/location_access.dart';
import '../cubit/location_access_cubit.dart';
import '../cubit/location_access_state.dart';

class OnboardingLocationScreen extends StatelessWidget {
  const OnboardingLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<LocationAccessCubit, LocationAccessState>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.location_on, size: 72, color: Colors.blue),
                  const SizedBox(height: 24),
                  Text(
                    'Precise Location Required',
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Geo Attendance uses your precise location to confirm you are physically at '
                    'the office when you set the office location or mark attendance.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: AppTheme.primaryButtonHeight,
                    child: FilledButton(
                      onPressed: state.isChecking ? null : () => _requestAccess(context),
                      child: state.isChecking
                          ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                          : const Text('Enable Precise Location'),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  /// Only an explicit tap should surface the "still not granted" dialog. The
  /// cubit also runs a silent check() on cold start (to seed AppGate's
  /// onboarding-vs-attendance screen selection) — that must not pop this
  /// dialog up before the user has ever asked for access.
  Future<void> _requestAccess(BuildContext context) async {
    final cubit = context.read<LocationAccessCubit>();
    await cubit.request();
    if (!context.mounted) return;
    final access = cubit.state.access;
    if (access != null && access != LocationAccess.preciseGranted) {
      _showAccessProblemDialog(context, access);
    }
  }

  void _showAccessProblemDialog(BuildContext context, LocationAccess access) {
    final message = switch (access) {
      LocationAccess.serviceDisabled => 'Location services are turned off on this device. Enable them to continue.',
      LocationAccess.denied => 'Location permission was denied. Grant permission to continue.',
      LocationAccess.deniedForever =>
        'Location permission is permanently denied. Enable it from Settings to continue.',
      LocationAccess.impreciseOnly => 'Precise location is disabled. Enable "Precise Location" for this app in Settings.',
      LocationAccess.preciseGranted => '',
    };
    if (message.isEmpty) return;

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Precise Location Needed'),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Navigator.of(dialogContext).pop(), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              context.read<LocationAccessCubit>().openSettings();
            },
            child: const Text('Go to Settings'),
          ),
        ],
      ),
    );
  }
}
