import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../bloc/attendance_block_reason.dart';
import '../bloc/attendance_bloc.dart';
import '../bloc/attendance_event.dart';
import '../bloc/attendance_state.dart';
import '../widgets/distance_ring.dart';
import '../widgets/edit_office_location_dialog.dart';
import '../widgets/map_preview.dart';
import '../widgets/mark_attendance_card.dart';
import '../widgets/range_status_badge.dart';

class AttendancePage extends StatelessWidget {
  const AttendancePage({super.key});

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
      appBar: AppBar(title: const Text('Attendance')),
      body: BlocConsumer<AttendanceBloc, AttendanceState>(
        listener: (context, state) {
          if (state.officeLocationError != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(state.officeLocationError!)));
          }
        },
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          final bloc = context.read<AttendanceBloc>();

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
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
                            color: state.officeLocation != null ? Colors.green : Colors.blue,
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
                        child: OutlinedButton.icon(
                          onPressed: state.isSavingOfficeLocation
                              ? null
                              : () => _handleOfficeLocationTap(context, bloc, state),
                          icon: Icon(state.officeLocation == null ? Icons.add : Icons.edit),
                          label: Text(state.officeLocation == null ? 'Set Office Location' : 'Edit Office Location'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: DistanceRing(
                  distanceMeters: state.distanceMeters,
                  inRange:
                      state.blockReason == AttendanceBlockReason.none ||
                      state.blockReason == AttendanceBlockReason.alreadyMarked,
                ),
              ),
              const SizedBox(height: 16),
              RangeStatusBadge(reason: state.blockReason),
              const SizedBox(height: 24),
              MarkAttendanceCard(
                canMark: state.canMarkAttendance,
                isMarking: state.isMarking,
                alreadyMarked: state.todayRecord != null,
                errorMessage: state.markAttendanceError,
                onPressed: () => bloc.add(const AttendanceEvent.markAttendanceRequested()),
              ),
            ],
          );
        },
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
