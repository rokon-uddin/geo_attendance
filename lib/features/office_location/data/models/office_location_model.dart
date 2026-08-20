import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/office_location.dart';

part 'office_location_model.freezed.dart';

@freezed
sealed class OfficeLocationModel with _$OfficeLocationModel {
  const OfficeLocationModel._();

  const factory OfficeLocationModel({
    required String id,
    required String name,
    required String departmentId,
    required double latitude,
    required double longitude,
    required double radiusMeters,
    String? address,
    required bool isActive,
    required DateTime createdAt,
  }) = _OfficeLocationModel;

  factory OfficeLocationModel.fromEntity(OfficeLocation entity) => OfficeLocationModel(
    id: entity.id,
    name: entity.name,
    departmentId: entity.departmentId,
    latitude: entity.latitude,
    longitude: entity.longitude,
    radiusMeters: entity.radiusMeters,
    address: entity.address,
    isActive: entity.isActive,
    createdAt: entity.createdAt,
  );

  OfficeLocation toEntity() => OfficeLocation(
    id: id,
    name: name,
    departmentId: departmentId,
    latitude: latitude,
    longitude: longitude,
    radiusMeters: radiusMeters,
    address: address,
    isActive: isActive,
    createdAt: createdAt,
  );
}
