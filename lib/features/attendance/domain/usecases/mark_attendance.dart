import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/utils/attendance_window.dart';
import '../../../../core/utils/clock.dart';
import '../../../../core/utils/extensions.dart';
import '../entities/attendance_record.dart';
import '../repositories/attendance_repository.dart';
import '../repositories/location_repository.dart';
import '../repositories/office_location_repository.dart';

class _MarkAttendanceRejected implements Exception {
  final Failure failure;
  const _MarkAttendanceRejected(this.failure);
}

/// Re-validates radius/time-window/not-already-marked server-side — defense in
/// depth against a stale UI-disabled button, not just a duplicate of the check
/// [AttendanceBloc] already runs for display purposes.
@injectable
class MarkAttendance implements UseCase<AttendanceRecord, NoParams> {
  final OfficeLocationRepository _officeLocationRepository;
  final LocationRepository _locationRepository;
  final AttendanceRepository _attendanceRepository;
  final Clock _clock;

  MarkAttendance(
    this._officeLocationRepository,
    this._locationRepository,
    this._attendanceRepository,
    this._clock,
  );

  @override
  Future<Either<Failure, AttendanceRecord>> call(NoParams params) async {
    try {
      final office = await _unwrap(await _officeLocationRepository.getOfficeLocation());
      if (office == null) {
        throw const _MarkAttendanceRejected(
          Failure.validation(message: 'Office location has not been set yet.'),
        );
      }

      final now = _clock.now();
      if (!isWithinAttendanceWindow(now)) {
        throw const _MarkAttendanceRejected(
          Failure.validation(
            message: 'Attendance can only be marked between 09:00 AM and 10:30 AM.',
          ),
        );
      }

      final todayRecord = await _unwrap(await _attendanceRepository.getTodayRecord());
      if (todayRecord != null) {
        throw const _MarkAttendanceRejected(
          Failure.validation(message: 'Attendance has already been marked today.'),
        );
      }

      final fix = await _unwrap(await _locationRepository.watchPosition().first);
      final distance = (latitude: fix.latitude, longitude: fix.longitude).distanceTo(
        (latitude: office.latitude, longitude: office.longitude),
      );
      if (distance > AppConstants.attendanceRadiusMeters) {
        throw _MarkAttendanceRejected(
          Failure.validation(
            message: 'You are ${distance.toStringAsFixed(0)}m away — move within '
                '${AppConstants.attendanceRadiusMeters.toStringAsFixed(0)}m to mark attendance.',
          ),
        );
      }

      final record = AttendanceRecord(
        id: now.microsecondsSinceEpoch.toString(),
        checkedInAt: now,
        latitude: fix.latitude,
        longitude: fix.longitude,
        distanceMeters: distance,
      );

      return await _attendanceRepository.markAttendance(record);
    } on _MarkAttendanceRejected catch (e) {
      return Left(e.failure);
    } catch (e) {
      // Belt-and-suspenders: callers rely on this never throwing (the
      // UseCase<R, Params> contract is Future<Either<Failure, R>>, not
      // Future<R>). Nothing upstream is expected to throw today, but a
      // future repository/datasource bug shouldn't be able to leave the
      // caller's "isMarking" state stuck forever.
      return Left(Failure.server(message: 'Unexpected error while marking attendance: $e'));
    }
  }

  Future<T> _unwrap<T>(Either<Failure, T> either) {
    return either.fold(
      (failure) => Future<T>.error(_MarkAttendanceRejected(failure)),
      (value) => Future.value(value),
    );
  }
}
