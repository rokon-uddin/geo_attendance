import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/department.dart';
import '../../domain/entities/office_location_with_department.dart';

part 'office_location_state.freezed.dart';

@freezed
sealed class OfficeLocationState with _$OfficeLocationState {
  const factory OfficeLocationState({
    @Default([]) List<OfficeLocationWithDepartment> officeLocations,
    @Default([]) List<Department> departments,
    @Default(false) bool isLoading,
    String? error,
    String? selectedDepartmentId,
  }) = _OfficeLocationState;
}
