import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';

class MarkAttendanceCard extends StatelessWidget {
  final bool canMark;
  final bool isMarking;
  final bool alreadyMarked;
  final String? errorMessage;
  final VoidCallback onPressed;

  const MarkAttendanceCard({
    super.key,
    required this.canMark,
    required this.isMarking,
    required this.alreadyMarked,
    required this.errorMessage,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        radius: const Radius.circular(16),
        padding: EdgeInsets.zero,
        strokeWidth: 1.5,
        color: Colors.grey.shade400,
        dashPattern: const [6, 4],
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(
              alreadyMarked
                  ? Icons.check_circle
                  : canMark
                  ? Icons.lock_open
                  : Icons.lock_outline,
              size: 40,
              color: alreadyMarked || canMark ? Colors.blue : Colors.grey,
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: AppTheme.primaryButtonHeight,
              child: FilledButton(
                onPressed: canMark && !isMarking ? onPressed : null,
                child: isMarking
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(alreadyMarked ? 'Checked In' : 'Mark Attendance'),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              AppConstants.debugBypassAttendanceRules && kDebugMode
                  ? 'DEBUG MODE — time window and radius checks are bypassed'
                  : 'AVAILABLE 09:00 AM - 10:30 AM',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(color: Colors.grey),
            ),
            if (errorMessage != null) ...[
              const SizedBox(height: 8),
              Text(
                errorMessage!,
                style: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(color: Colors.red),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
