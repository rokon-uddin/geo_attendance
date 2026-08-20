import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/attendance_record.dart';

part 'attendance_record_model.freezed.dart';

@freezed
sealed class AttendanceRecordModel with _$AttendanceRecordModel {
  const AttendanceRecordModel._();

  const factory AttendanceRecordModel({
    required String id,
    required DateTime checkedInAt,
    required double latitude,
    required double longitude,
    required double distanceMeters,
  }) = _AttendanceRecordModel;

  factory AttendanceRecordModel.fromEntity(AttendanceRecord entity) =>
      AttendanceRecordModel(
        id: entity.id,
        checkedInAt: entity.checkedInAt,
        latitude: entity.latitude,
        longitude: entity.longitude,
        distanceMeters: entity.distanceMeters,
      );

  AttendanceRecord toEntity() => AttendanceRecord(
    id: id,
    checkedInAt: checkedInAt,
    latitude: latitude,
    longitude: longitude,
    distanceMeters: distanceMeters,
  );
}
