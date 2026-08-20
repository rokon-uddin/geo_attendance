import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../bloc/attendance_block_reason.dart';

class RangeStatusBadge extends StatelessWidget {
  final AttendanceBlockReason reason;

  const RangeStatusBadge({super.key, required this.reason});

  @override
  Widget build(BuildContext context) {
    // Each reason gets its own title — collapsing every blocked reason into
    // a single "OUT OF RANGE" label misrepresented non-distance causes (e.g.
    // outsideWindow) as a distance problem.
    final (label, color) = switch (reason) {
      AttendanceBlockReason.officeLocationNotSet => (
        'SETUP NEEDED',
        Colors.orange,
      ),
      AttendanceBlockReason.positionUnavailable => ('NO SIGNAL', Colors.orange),
      AttendanceBlockReason.outsideWindow => ('OUTSIDE WINDOW', Colors.red),
      AttendanceBlockReason.outOfRange => ('OUT OF RANGE', Colors.red),
      AttendanceBlockReason.alreadyMarked => ('CHECKED IN', Colors.blue),
      AttendanceBlockReason.none => ('IN RANGE', Colors.blue),
    };
    final message = switch (reason) {
      AttendanceBlockReason.officeLocationNotSet =>
        'Set the office location to start tracking your distance.',
      AttendanceBlockReason.positionUnavailable =>
        'Unable to determine your current location.',
      AttendanceBlockReason.outsideWindow =>
        'Attendance can only be marked between 09:00 AM and 10:30 AM.',
      AttendanceBlockReason.outOfRange =>
        'Move within ${AppConstants.attendanceRadiusMeters.toStringAsFixed(0)} meters of the designated office '
            'location to enable check-in.',
      AttendanceBlockReason.alreadyMarked =>
        'You have already marked attendance today.',
      AttendanceBlockReason.none =>
        'You are within range. You can mark attendance now.',
    };

    return FittedBox(
      fit: BoxFit.scaleDown,
      child: SizedBox(
        width: 280,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.circle, size: 8, color: color),
                  const SizedBox(width: 6),
                  Text(
                    label,
                    style: Theme.of(context).textTheme.labelSmall
                        ?.copyWith(color: color, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
