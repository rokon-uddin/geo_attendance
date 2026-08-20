import 'package:freezed_annotation/freezed_annotation.dart';

part 'location_fix.freezed.dart';

/// Decouples the domain from geolocator's `Position` type.
@freezed
sealed class LocationFix with _$LocationFix {
  const factory LocationFix({
    required double latitude,
    required double longitude,
    required double accuracyMeters,
    required DateTime timestamp,
  }) = _LocationFix;
}
