import 'package:flutter/foundation.dart';

import '../constants/app_constants.dart';

bool isWithinAttendanceWindow(DateTime now) {
  if (AppConstants.debugBypassAttendanceRules && kDebugMode) return true;

  final start = DateTime(
    now.year,
    now.month,
    now.day,
    AppConstants.attendanceWindowStartHour,
    AppConstants.attendanceWindowStartMinute,
  );
  final end = DateTime(
    now.year,
    now.month,
    now.day,
    AppConstants.attendanceWindowEndHour,
    AppConstants.attendanceWindowEndMinute,
  );
  return !now.isBefore(start) && !now.isAfter(end);
}
