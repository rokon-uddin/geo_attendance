import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../bloc/attendance_block_reason.dart';
import '../bloc/attendance_bloc.dart';
import '../bloc/attendance_event.dart';
import '../bloc/attendance_state.dart';
import '../widgets/distance_ring.dart';
import '../widgets/edit_office_location_dialog.dart';
import '../widgets/map_preview.dart';
import '../widgets/mark_attendance_card.dart';
import '../widgets/range_status_badge.dart';

/// Minimum/maximum size the distance ring may be scaled to when adapting to
/// available vertical space — never so small it's unusable, never larger
/// than its original design size.
const double _minRingSize = 100;
const double _maxRingSize = 160;

/// Vertical space reserved (below the ring) for the range status badge and
/// the padding around it, when computing how large the ring can be.
const double _rangeBadgeReserve = 90;

bool _isWithinRadius(AttendanceState state) =>
    state.distanceMeters != null && state.distanceMeters! <= AppConstants.attendanceRadiusMeters;

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => getIt<AttendanceBloc>(), child: const _AttendanceView());
  }
}

class _AttendanceView extends StatelessWidget {
  const _AttendanceView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: MultiBlocListener(
          listeners: [
            BlocListener<AttendanceBloc, AttendanceState>(
              listenWhen: (previous, current) =>
                  previous.officeLocationError != current.officeLocationError &&
                  current.officeLocationError != null,
              listener: (context, state) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(SnackBar(content: Text(state.officeLocationError!)));
              },
            ),
            // Distinct haptic pulses for crossing into vs. out of the
            // attendance radius — only once both readings are known, so the
            // very first position fix doesn't count as a "transition".
            BlocListener<AttendanceBloc, AttendanceState>(
              listenWhen: (previous, current) =>
                  previous.distanceMeters != null &&
                  current.distanceMeters != null &&
                  _isWithinRadius(previous) != _isWithinRadius(current),
              listener: (context, state) {
                if (_isWithinRadius(state)) {
                  HapticFeedback.lightImpact();
                } else {
                  HapticFeedback.mediumImpact();
                }
              },
            ),
            // Success feedback: a distinct (heavier) haptic plus a system
            // sound the moment attendance is actually marked.
            BlocListener<AttendanceBloc, AttendanceState>(
              listenWhen: (previous, current) => previous.todayRecord == null && current.todayRecord != null,
              listener: (context, state) {
                HapticFeedback.heavyImpact();
                SystemSound.play(SystemSoundType.click);
              },
            ),
          ],
          child: BlocBuilder<AttendanceBloc, AttendanceState>(
            builder: (context, state) {
              if (state.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              final bloc = context.read<AttendanceBloc>();

              return Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Attendance', style: Theme.of(context).textTheme.headlineSmall),
                    const SizedBox(height: 12),
                    Card(
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'STEP 1: OFFICE CONTEXT',
                                  style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.5),
                                ),
                                Icon(
                                  Icons.circle,
                                  size: 10,
                                  color: state.officeLocation != null ? Colors.blue : Colors.grey,
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            MapPreview(
                              latitude: state.officeLocation?.latitude,
                              longitude: state.officeLocation?.longitude,
                              userLatitude: state.currentFix?.latitude,
                              userLongitude: state.currentFix?.longitude,
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'To mark your attendance, ensure your current office location is correctly identified.',
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              height: AppTheme.primaryButtonHeight,
                              child: OutlinedButton.icon(
                                onPressed: state.isSavingOfficeLocation
                                    ? null
                                    : () => _handleOfficeLocationTap(context, bloc, state),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppColors.primaryDark,
                                  side: const BorderSide(color: AppColors.primaryDark, width: 2),
                                ),
                                icon: Icon(state.officeLocation == null ? Icons.add_circle_outline : Icons.edit),
                                label: Text(
                                  state.officeLocation == null ? 'Set Office Location' : 'Edit Office Location',
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final ringSize = (constraints.maxHeight - _rangeBadgeReserve)
                              .clamp(_minRingSize, _maxRingSize)
                              .toDouble();

                          // Center wraps the whole block because RangeStatusBadge's
                          // FittedBox shrink-wraps to its own fixed width rather than
                          // filling available width, so the composite (ring + badge)
                          // needs explicit centering rather than relying on the
                          // Column's cross-axis alignment alone.
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                DistanceRing(
                                  size: ringSize,
                                  distanceMeters: state.distanceMeters,
                                  inRange:
                                      state.blockReason == AttendanceBlockReason.none ||
                                      state.blockReason == AttendanceBlockReason.alreadyMarked,
                                ),
                                RangeStatusBadge(reason: state.blockReason),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    MarkAttendanceCard(
                      canMark: state.canMarkAttendance,
                      isMarking: state.isMarking,
                      alreadyMarked: state.todayRecord != null,
                      errorMessage: state.markAttendanceError,
                      onPressed: () => bloc.add(const AttendanceEvent.markAttendanceRequested()),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _handleOfficeLocationTap(BuildContext context, AttendanceBloc bloc, AttendanceState state) async {
    if (state.officeLocation == null) {
      bloc.add(const AttendanceEvent.setOfficeLocationRequested());
      return;
    }
    final password = await showDialog<String>(context: context, builder: (_) => const EditOfficeLocationDialog());
    if (password != null) {
      bloc.add(AttendanceEvent.editOfficeLocationRequested(password));
    }
  }
}
