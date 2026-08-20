import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/location_access.dart';

part 'location_access_state.freezed.dart';

@freezed
sealed class LocationAccessState with _$LocationAccessState {
  const factory LocationAccessState({
    @Default(true) bool isChecking,
    // Bumped on every check()/request() completion so the state always
    // changes even when `access` resolves to the same value twice in a row —
    // otherwise Cubit's equality-based dedup would silently drop the second
    // "still denied" result and the UI wouldn't re-show the settings dialog.
    @Default(0) int attempt,
    LocationAccess? access,
    String? error,
  }) = _LocationAccessState;
}
