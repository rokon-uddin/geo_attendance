import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/repositories/location_repository.dart';
import '../../domain/usecases/check_location_access.dart';
import '../../domain/usecases/request_location_access.dart';
import 'location_access_state.dart';

/// Gates the whole app on precise-location permission. Drives the router's
/// redirect (between onboarding and the attendance screen) and the
/// onboarding page's UI — both need the same live state, hence the singleton
/// rather than scoping this to one widget tree.
@lazySingleton
class LocationAccessCubit extends Cubit<LocationAccessState> {
  final CheckLocationAccess _checkLocationAccess;
  final RequestLocationAccess _requestLocationAccess;
  // Injected directly (bypassing the usecase layer) only for openSettings():
  // a pure OS-settings passthrough with no business logic isn't worth a
  // usecase wrapper. check()/request() still go through their usecases.
  final LocationRepository _locationRepository;

  LocationAccessCubit(
    this._checkLocationAccess,
    this._requestLocationAccess,
    this._locationRepository,
  ) : super(const LocationAccessState()) {
    check();
  }

  Future<void> check() async {
    emit(state.copyWith(isChecking: true, error: null));
    final result = await _checkLocationAccess(const NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(isChecking: false, error: failure.message, attempt: state.attempt + 1),
      ),
      (access) => emit(state.copyWith(isChecking: false, access: access, attempt: state.attempt + 1)),
    );
  }

  Future<void> request() async {
    emit(state.copyWith(isChecking: true, error: null));
    final result = await _requestLocationAccess(const NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(isChecking: false, error: failure.message, attempt: state.attempt + 1),
      ),
      (access) => emit(state.copyWith(isChecking: false, access: access, attempt: state.attempt + 1)),
    );
  }

  Future<void> openSettings() => _locationRepository.openAppSettings();
}
