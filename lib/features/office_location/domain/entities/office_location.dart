import 'package:freezed_annotation/freezed_annotation.dart';

part 'office_location.freezed.dart';

@freezed
sealed class OfficeLocation with _$OfficeLocation {
  const factory OfficeLocation({
    required String id,
    required String name,
    required String departmentId,
    required double latitude,
    required double longitude,
    required double radiusMeters,
    String? address,
    @Default(true) bool isActive,
    required DateTime createdAt,
  }) = _OfficeLocation;
}
