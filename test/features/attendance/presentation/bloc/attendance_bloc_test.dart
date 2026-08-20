import 'package:bloc_test/bloc_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:geo_attendance/core/usecases/usecase.dart';
import 'package:geo_attendance/core/utils/clock.dart';
import 'package:geo_attendance/features/attendance/domain/entities/attendance_record.dart';
import 'package:geo_attendance/features/attendance/domain/entities/location_fix.dart';
import 'package:geo_attendance/features/attendance/domain/entities/office_location.dart';
import 'package:geo_attendance/features/attendance/domain/repositories/location_repository.dart';
import 'package:geo_attendance/features/attendance/domain/usecases/get_office_location.dart';
import 'package:geo_attendance/features/attendance/domain/usecases/get_today_attendance.dart';
import 'package:geo_attendance/features/attendance/domain/usecases/mark_attendance.dart';
import 'package:geo_attendance/features/attendance/domain/usecases/set_office_location.dart';
import 'package:geo_attendance/features/attendance/domain/usecases/verify_office_password.dart';
import 'package:geo_attendance/features/attendance/presentation/bloc/attendance_block_reason.dart';
import 'package:geo_attendance/features/attendance/presentation/bloc/attendance_bloc.dart';
import 'package:geo_attendance/features/attendance/presentation/bloc/attendance_event.dart';
import 'package:geo_attendance/features/attendance/presentation/bloc/attendance_state.dart';

class MockLocationRepository extends Mock implements LocationRepository {}

class MockGetOfficeLocation extends Mock implements GetOfficeLocation {}

class MockSetOfficeLocation extends Mock implements SetOfficeLocation {}

class MockVerifyOfficePassword extends Mock implements VerifyOfficePassword {}

class MockGetTodayAttendance extends Mock implements GetTodayAttendance {}

class MockMarkAttendance extends Mock implements MarkAttendance {}

class FakeClock extends Clock {
  FakeClock(this._now);
  final DateTime _now;
  @override
  DateTime now() => _now;
}

void main() {
  late MockLocationRepository locationRepository;
  late MockGetOfficeLocation getOfficeLocation;
  late MockSetOfficeLocation setOfficeLocation;
  late MockVerifyOfficePassword verifyOfficePassword;
  late MockGetTodayAttendance getTodayAttendance;
  late MockMarkAttendance markAttendance;

  final withinWindowClock = FakeClock(DateTime(2026, 1, 1, 9, 30));
  final office = OfficeLocation(latitude: 0, longitude: 0, setAt: DateTime(2026, 1, 1));

  setUpAll(() {
    registerFallbackValue(LocationFix(latitude: 0, longitude: 0, accuracyMeters: 0, timestamp: DateTime(2026)));
  });

  setUp(() {
    locationRepository = MockLocationRepository();
    getOfficeLocation = MockGetOfficeLocation();
    setOfficeLocation = MockSetOfficeLocation();
    verifyOfficePassword = MockVerifyOfficePassword();
    getTodayAttendance = MockGetTodayAttendance();
    markAttendance = MockMarkAttendance();

    when(() => locationRepository.watchPosition()).thenAnswer((_) => const Stream.empty());
    when(() => getOfficeLocation(const NoParams())).thenAnswer((_) async => Right(office));
    when(() => getTodayAttendance(const NoParams())).thenAnswer((_) async => const Right(null));
  });

  AttendanceBloc buildBloc({Clock? clock}) => AttendanceBloc(
    locationRepository,
    getOfficeLocation,
    setOfficeLocation,
    verifyOfficePassword,
    getTodayAttendance,
    markAttendance,
    clock ?? withinWindowClock,
  );

  blocTest<AttendanceBloc, AttendanceState>(
    'blocks with officeLocationNotSet when no office location exists',
    setUp: () => when(() => getOfficeLocation(const NoParams())).thenAnswer((_) async => const Right(null)),
    build: buildBloc,
    wait: const Duration(milliseconds: 10),
    verify: (bloc) {
      expect(bloc.state.blockReason, AttendanceBlockReason.officeLocationNotSet);
      expect(bloc.state.canMarkAttendance, isFalse);
    },
  );

  blocTest<AttendanceBloc, AttendanceState>(
    'blocks with positionUnavailable when office is set but no fix has arrived',
    build: buildBloc,
    wait: const Duration(milliseconds: 10),
    verify: (bloc) => expect(bloc.state.blockReason, AttendanceBlockReason.positionUnavailable),
  );

  blocTest<AttendanceBloc, AttendanceState>(
    'blocks with outOfRange when the fix is farther than the radius',
    build: buildBloc,
    wait: const Duration(milliseconds: 10),
    act: (bloc) => bloc.add(
      AttendanceEvent.positionUpdated(
        LocationFix(latitude: 1, longitude: 1, accuracyMeters: 5, timestamp: DateTime(2026, 1, 1)),
      ),
    ),
    verify: (bloc) {
      expect(bloc.state.blockReason, AttendanceBlockReason.outOfRange);
      expect(bloc.state.canMarkAttendance, isFalse);
    },
  );

  blocTest<AttendanceBloc, AttendanceState>(
    'blocks with outsideWindow when within radius but outside the attendance window',
    build: () => buildBloc(clock: FakeClock(DateTime(2026, 1, 1, 12, 0))),
    wait: const Duration(milliseconds: 10),
    act: (bloc) => bloc.add(
      AttendanceEvent.positionUpdated(
        LocationFix(latitude: 0.0001, longitude: 0.0001, accuracyMeters: 5, timestamp: DateTime(2026, 1, 1)),
      ),
    ),
    verify: (bloc) => expect(bloc.state.blockReason, AttendanceBlockReason.outsideWindow),
  );

  blocTest<AttendanceBloc, AttendanceState>(
    'allows marking attendance when in range, within window, and not already marked',
    build: buildBloc,
    wait: const Duration(milliseconds: 10),
    act: (bloc) => bloc.add(
      AttendanceEvent.positionUpdated(
        LocationFix(latitude: 0.0001, longitude: 0.0001, accuracyMeters: 5, timestamp: DateTime(2026, 1, 1)),
      ),
    ),
    verify: (bloc) {
      expect(bloc.state.blockReason, AttendanceBlockReason.none);
      expect(bloc.state.canMarkAttendance, isTrue);
    },
  );

  blocTest<AttendanceBloc, AttendanceState>(
    'blocks with alreadyMarked once a today record exists',
    setUp: () => when(() => getTodayAttendance(const NoParams())).thenAnswer(
      (_) async => Right(
        AttendanceRecord(id: 'x', checkedInAt: DateTime(2026, 1, 1, 9, 5), latitude: 0, longitude: 0, distanceMeters: 5),
      ),
    ),
    build: buildBloc,
    wait: const Duration(milliseconds: 10),
    verify: (bloc) {
      expect(bloc.state.blockReason, AttendanceBlockReason.alreadyMarked);
      expect(bloc.state.canMarkAttendance, isFalse);
    },
  );

  blocTest<AttendanceBloc, AttendanceState>(
    'wrong password leaves the office location unchanged and sets an error',
    setUp: () => when(() => verifyOfficePassword('wrong')).thenReturn(false),
    build: buildBloc,
    wait: const Duration(milliseconds: 10),
    act: (bloc) => bloc.add(const AttendanceEvent.editOfficeLocationRequested('wrong')),
    verify: (bloc) {
      expect(bloc.state.officeLocation, office);
      expect(bloc.state.officeLocationError, 'Incorrect password.');
      verifyNever(() => setOfficeLocation(any()));
    },
  );

  blocTest<AttendanceBloc, AttendanceState>(
    'correct password updates the office location to the current fix',
    setUp: () {
      when(() => verifyOfficePassword('right')).thenReturn(true);
      when(() => setOfficeLocation(any())).thenAnswer(
        (_) async => Right(OfficeLocation(latitude: 9, longitude: 9, setAt: DateTime(2026, 1, 2))),
      );
    },
    build: buildBloc,
    act: (bloc) async {
      await Future<void>.delayed(const Duration(milliseconds: 10));
      bloc.add(
        AttendanceEvent.positionUpdated(
          LocationFix(latitude: 9, longitude: 9, accuracyMeters: 5, timestamp: DateTime(2026, 1, 2)),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 10));
      bloc.add(const AttendanceEvent.editOfficeLocationRequested('right'));
    },
    wait: const Duration(milliseconds: 20),
    verify: (bloc) => expect(bloc.state.officeLocation?.latitude, 9),
  );
}
