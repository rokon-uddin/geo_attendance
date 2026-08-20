import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_record.freezed.dart';

@freezed
sealed class AttendanceRecord with _$AttendanceRecord {
  const factory AttendanceRecord({
    required String id,
    required DateTime checkedInAt,
    required double latitude,
    required double longitude,
    required double distanceMeters,
  }) = _AttendanceRecord;
}
