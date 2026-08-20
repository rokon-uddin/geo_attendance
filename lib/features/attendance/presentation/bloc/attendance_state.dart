import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/attendance_record.dart';
import '../../domain/entities/location_fix.dart';
import '../../domain/entities/office_location.dart';
import 'attendance_block_reason.dart';

part 'attendance_state.freezed.dart';

@freezed
sealed class AttendanceState with _$AttendanceState {
  const AttendanceState._();

  const factory AttendanceState({
    // True only during the initial started() bootstrap load. Always false
    // before isMarking or isSavingOfficeLocation can become true — those two
    // track separate, later, user-triggered actions on an already-loaded
    // screen, not the initial load.
    @Default(true) bool isLoading,
    OfficeLocation? officeLocation,
    LocationFix? currentFix,
    double? distanceMeters,
    AttendanceRecord? todayRecord,
    @Default(AttendanceBlockReason.officeLocationNotSet)
    AttendanceBlockReason blockReason,
    @Default(false) bool isMarking,
    @Default(false) bool isSavingOfficeLocation,
    String? officeLocationError,
    String? markAttendanceError,
    // Ambient issues not tied to a specific user-triggered action: the
    // initial started() bootstrap load failing, or the position stream
    // reporting positionUnavailable while the screen is already loaded.
    String? error,
  }) = _AttendanceState;

  bool get canMarkAttendance =>
      blockReason == AttendanceBlockReason.none && !isMarking;
}
