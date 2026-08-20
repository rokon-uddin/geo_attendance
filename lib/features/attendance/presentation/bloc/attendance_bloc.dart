import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/utils/attendance_window.dart';
import '../../../../core/utils/clock.dart';
import '../../../../core/utils/extensions.dart';
import '../../domain/repositories/location_repository.dart';
import '../../domain/usecases/get_office_location.dart';
import '../../domain/usecases/get_today_attendance.dart';
import '../../domain/usecases/mark_attendance.dart';
import '../../domain/usecases/set_office_location.dart';
import '../../domain/usecases/verify_office_password.dart';
import 'attendance_block_reason.dart';
import 'attendance_event.dart';
import 'attendance_state.dart';

@injectable
class AttendanceBloc extends Bloc<AttendanceEvent, AttendanceState> {
  final LocationRepository _locationRepository;
  final GetOfficeLocation _getOfficeLocation;
  final SetOfficeLocation _setOfficeLocation;
  final VerifyOfficePassword _verifyOfficePassword;
  final GetTodayAttendance _getTodayAttendance;
  final MarkAttendance _markAttendance;
  final Clock _clock;

  StreamSubscription<void>? _positionSubscription;

  AttendanceBloc(
    this._locationRepository,
    this._getOfficeLocation,
    this._setOfficeLocation,
    this._verifyOfficePassword,
    this._getTodayAttendance,
    this._markAttendance,
    this._clock,
  ) : super(const AttendanceState()) {
    on<AttendanceEventStarted>(_onStarted);
    on<AttendanceEventPositionUpdated>(_onPositionUpdated);
    on<AttendanceEventPositionUnavailable>(_onPositionUnavailable);
    on<AttendanceEventSetOfficeLocationRequested>(_onSetOfficeLocationRequested);
    on<AttendanceEventEditOfficeLocationRequested>(_onEditOfficeLocationRequested);
    on<AttendanceEventMarkAttendanceRequested>(_onMarkAttendanceRequested);

    add(const AttendanceEvent.started());
  }

  Future<void> _onStarted(AttendanceEventStarted event, Emitter<AttendanceState> emit) async {
    final officeResult = await _getOfficeLocation(const NoParams());
    final todayResult = await _getTodayAttendance(const NoParams());

    final loadError =
        officeResult.fold((f) => f.message, (_) => null) ?? todayResult.fold((f) => f.message, (_) => null);

    emit(
      state.copyWith(
        isLoading: false,
        officeLocation: officeResult.fold((_) => null, (o) => o),
        todayRecord: todayResult.fold((_) => null, (r) => r),
        error: loadError,
      ),
    );
    _recomputeStatus(emit);

    await _positionSubscription?.cancel();
    _positionSubscription = _locationRepository.watchPosition().listen((either) {
      either.fold(
        (failure) => add(AttendanceEvent.positionUnavailable(failure.message)),
        (fix) => add(AttendanceEvent.positionUpdated(fix)),
      );
    });
  }

  void _onPositionUpdated(AttendanceEventPositionUpdated event, Emitter<AttendanceState> emit) {
    emit(state.copyWith(currentFix: event.fix, error: null));
    _recomputeStatus(emit);
  }

  void _onPositionUnavailable(AttendanceEventPositionUnavailable event, Emitter<AttendanceState> emit) {
    emit(state.copyWith(currentFix: null, error: event.message));
    _recomputeStatus(emit);
  }

  Future<void> _onSetOfficeLocationRequested(
    AttendanceEventSetOfficeLocationRequested event,
    Emitter<AttendanceState> emit,
  ) => _saveOfficeLocation(emit);

  Future<void> _onEditOfficeLocationRequested(
    AttendanceEventEditOfficeLocationRequested event,
    Emitter<AttendanceState> emit,
  ) async {
    if (!_verifyOfficePassword(event.password)) {
      emit(state.copyWith(officeLocationError: 'Incorrect password.'));
      return;
    }
    await _saveOfficeLocation(emit);
  }

  Future<void> _saveOfficeLocation(Emitter<AttendanceState> emit) async {
    final fix = state.currentFix;
    if (fix == null) {
      emit(state.copyWith(officeLocationError: 'Current location is not available yet.'));
      return;
    }

    emit(state.copyWith(isSavingOfficeLocation: true, officeLocationError: null));
    final result = await _setOfficeLocation(fix);
    result.fold(
      (failure) => emit(state.copyWith(isSavingOfficeLocation: false, officeLocationError: failure.message)),
      (office) => emit(state.copyWith(isSavingOfficeLocation: false, officeLocation: office)),
    );
    _recomputeStatus(emit);
  }

  Future<void> _onMarkAttendanceRequested(
    AttendanceEventMarkAttendanceRequested event,
    Emitter<AttendanceState> emit,
  ) async {
    emit(state.copyWith(isMarking: true, markAttendanceError: null));
    final result = await _markAttendance(const NoParams());
    result.fold(
      (failure) => emit(state.copyWith(isMarking: false, markAttendanceError: failure.message)),
      (record) => emit(state.copyWith(isMarking: false, todayRecord: record)),
    );
    _recomputeStatus(emit);
  }

  void _recomputeStatus(Emitter<AttendanceState> emit) {
    final s = state;
    double? distance;
    if (s.officeLocation != null && s.currentFix != null) {
      distance = (latitude: s.currentFix!.latitude, longitude: s.currentFix!.longitude).distanceTo((
        latitude: s.officeLocation!.latitude,
        longitude: s.officeLocation!.longitude,
      ));
    }

    final AttendanceBlockReason reason;
    if (s.todayRecord != null) {
      reason = AttendanceBlockReason.alreadyMarked;
    } else if (s.officeLocation == null) {
      reason = AttendanceBlockReason.officeLocationNotSet;
    } else if (s.currentFix == null) {
      reason = AttendanceBlockReason.positionUnavailable;
    } else if (!isWithinAttendanceWindow(_clock.now())) {
      reason = AttendanceBlockReason.outsideWindow;
    } else if (distance! > AppConstants.attendanceRadiusMeters) {
      reason = AttendanceBlockReason.outOfRange;
    } else {
      reason = AttendanceBlockReason.none;
    }

    emit(state.copyWith(distanceMeters: distance, blockReason: reason));
  }

  @override
  Future<void> close() {
    _positionSubscription?.cancel();
    return super.close();
  }
}
