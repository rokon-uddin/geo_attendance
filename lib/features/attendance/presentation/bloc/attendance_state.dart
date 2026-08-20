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
    @Default(true) bool isLoading,
    OfficeLocation? officeLocation,
    LocationFix? currentFix,
    double? distanceMeters,
    AttendanceRecord? todayRecord,
    @Default(AttendanceBlockReason.officeLocationNotSet) AttendanceBlockReason blockReason,
    @Default(false) bool isMarking,
    @Default(false) bool isSavingOfficeLocation,
    String? officeLocationError,
    String? markAttendanceError,
  }) = _AttendanceState;

  bool get canMarkAttendance => blockReason == AttendanceBlockReason.none && !isMarking;
}
