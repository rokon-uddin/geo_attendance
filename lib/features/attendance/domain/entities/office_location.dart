import 'package:freezed_annotation/freezed_annotation.dart';

part 'office_location.freezed.dart';

@freezed
sealed class OfficeLocation with _$OfficeLocation {
  const factory OfficeLocation({
    required double latitude,
    required double longitude,
    required DateTime setAt,
  }) = _OfficeLocation;
}
