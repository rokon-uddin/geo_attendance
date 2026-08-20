import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/office_location.dart';

part 'office_location_model.freezed.dart';

@freezed
sealed class OfficeLocationModel with _$OfficeLocationModel {
  const OfficeLocationModel._();

  const factory OfficeLocationModel({
    required double latitude,
    required double longitude,
    required DateTime setAt,
  }) = _OfficeLocationModel;

  factory OfficeLocationModel.fromEntity(OfficeLocation entity) =>
      OfficeLocationModel(
        latitude: entity.latitude,
        longitude: entity.longitude,
        setAt: entity.setAt,
      );

  OfficeLocation toEntity() =>
      OfficeLocation(latitude: latitude, longitude: longitude, setAt: setAt);
}
