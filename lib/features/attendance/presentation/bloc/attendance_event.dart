import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/location_fix.dart';

part 'attendance_event.freezed.dart';

@freezed
sealed class AttendanceEvent with _$AttendanceEvent {
  const factory AttendanceEvent.started() = AttendanceEventStarted;
  const factory AttendanceEvent.positionUpdated(LocationFix fix) =
      AttendanceEventPositionUpdated;
  const factory AttendanceEvent.positionUnavailable(String message) =
      AttendanceEventPositionUnavailable;
  const factory AttendanceEvent.setOfficeLocationRequested() =
      AttendanceEventSetOfficeLocationRequested;
  const factory AttendanceEvent.editOfficeLocationRequested(String password) =
      AttendanceEventEditOfficeLocationRequested;
  const factory AttendanceEvent.markAttendanceRequested() =
      AttendanceEventMarkAttendanceRequested;
}
