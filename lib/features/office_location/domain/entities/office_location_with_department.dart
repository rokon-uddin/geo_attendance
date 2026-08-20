import 'package:freezed_annotation/freezed_annotation.dart';
import 'department.dart';
import 'office_location.dart';

part 'office_location_with_department.freezed.dart';

@freezed
sealed class OfficeLocationWithDepartment with _$OfficeLocationWithDepartment {
  const factory OfficeLocationWithDepartment({
    required OfficeLocation officeLocation,
    required Department department,
  }) = _OfficeLocationWithDepartment;
}
