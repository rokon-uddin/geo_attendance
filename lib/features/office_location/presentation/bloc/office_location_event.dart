import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/office_location.dart';

part 'office_location_event.freezed.dart';

@freezed
sealed class OfficeLocationEvent with _$OfficeLocationEvent {
  const factory OfficeLocationEvent.loadOfficeLocations() = OfficeLocationEventLoadOfficeLocations;
  const factory OfficeLocationEvent.loadByDepartment(String departmentId) =
      OfficeLocationEventLoadByDepartment;
  const factory OfficeLocationEvent.createOfficeLocation(OfficeLocation officeLocation) =
      OfficeLocationEventCreateOfficeLocation;
  const factory OfficeLocationEvent.updateOfficeLocation(OfficeLocation officeLocation) =
      OfficeLocationEventUpdateOfficeLocation;
  const factory OfficeLocationEvent.deleteOfficeLocation(String id) =
      OfficeLocationEventDeleteOfficeLocation;
  const factory OfficeLocationEvent.loadDepartments() = OfficeLocationEventLoadDepartments;
}
