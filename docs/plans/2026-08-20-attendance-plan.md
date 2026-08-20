# Geo-Fenced Attendance Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use flutter-craft:flutter-executing to implement this plan task-by-task.

**Goal:** Replace the placeholder `office_location` scaffold with a working single-office
geofenced attendance feature: permission onboarding, office location set/edit
(password-gated), live distance tracking, and a time/radius-gated Mark Attendance action,
matching the provided screenshot.

**Architecture:** Clean Architecture with BLoC

**Dependencies:**
```bash
flutter pub add geolocator flutter_map latlong2
flutter pub add dev:bloc_test dev:mocktail
```

Deviates slightly from the design doc: `shared_preferences` is dropped because the
permission gate re-checks live device state on every launch rather than caching a flag
(matches spec: "if the user doesn't enable precise location and launches the app again,
show the same setup flow again"). No `uuid` package either — attendance record IDs use a
timestamp string, sufficient for a single-user local table.

**Ordering note:** Task 1 deletes the old feature and stubs the router to a trivial
placeholder so `flutter analyze`/`flutter test` stay green (0 issues) after every single
task in this plan, not just at the end. Later tasks build the real feature underneath
that stub, and Task 15 swaps the stub for the real router. Run
`dart run build_runner build --delete-conflicting-outputs` after any task that adds a
`@freezed`/`@injectable`/`@Injectable`/`@DriftDatabase` annotated file — it's called out
explicitly in that task's Verification block.

---

## Phase 0: Cleanup & Setup

### Task 1: Remove obsolete office_location feature, stub router, add dependencies

**Layer:** Cleanup

**Files:**
- Delete: `lib/features/office_location/` (entire directory)
- Delete: `lib/core/database/tables/departments_table.dart`
- Delete: `lib/core/database/tables/office_locations_table.dart`
- Modify: `lib/core/router/app_router.dart` (temporary stub — replaced in Task 15)
- Modify: `test/widget_test.dart` (temporary placeholder — replaced in Task 28)
- Modify: `pubspec.yaml` (new dependencies)

**Implementation:**

```bash
rm -rf lib/features/office_location
rm lib/core/database/tables/departments_table.dart
rm lib/core/database/tables/office_locations_table.dart
flutter pub add geolocator flutter_map latlong2
flutter pub add dev:bloc_test dev:mocktail
```

```dart
// lib/core/router/app_router.dart (temporary — Task 15 replaces this)
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const Scaffold(body: Center(child: CircularProgressIndicator())),
      ),
    ],
  );
}
```

```dart
// test/widget_test.dart (temporary — Task 28 replaces this)
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('placeholder — replaced by real attendance tests in Task 28', () {
    expect(true, isTrue);
  });
}
```

**Verification:**

```bash
flutter analyze
# Expected: No issues found!
flutter test
# Expected: All tests passed!
```

**Commit:**

```bash
git add -A
git commit -m "chore(attendance): remove office_location scaffold, add geofencing deps"
```

---

## Phase 1: Domain Layer

### Task 2: Core utilities — Clock, attendance window, AppConstants

**Layer:** Domain (core)

**Files:**
- Create: `lib/core/utils/clock.dart`
- Create: `lib/core/utils/attendance_window.dart`
- Modify: `lib/core/constants/app_constants.dart`

**Implementation:**

```dart
// lib/core/utils/clock.dart
import 'package:injectable/injectable.dart';

/// Testable indirection over [DateTime.now] — inject a fake subclass in tests
/// to control "now" for time-window and already-marked-today checks.
@lazySingleton
class Clock {
  DateTime now() => DateTime.now();
}
```

```dart
// lib/core/utils/attendance_window.dart
import '../constants/app_constants.dart';

bool isWithinAttendanceWindow(DateTime now) {
  final start = DateTime(
    now.year,
    now.month,
    now.day,
    AppConstants.attendanceWindowStartHour,
    AppConstants.attendanceWindowStartMinute,
  );
  final end = DateTime(
    now.year,
    now.month,
    now.day,
    AppConstants.attendanceWindowEndHour,
    AppConstants.attendanceWindowEndMinute,
  );
  return !now.isBefore(start) && !now.isAfter(end);
}
```

```dart
// lib/core/constants/app_constants.dart (full replacement)
class AppConstants {
  AppConstants._();

  static const String appName = 'Geo Attendance';

  /// Maximum distance (meters) from the office within which attendance may be marked.
  static const double attendanceRadiusMeters = 50;

  /// Hardcoded authorization password for editing the office location.
  /// Real authentication is out of scope for this assessment.
  static const String officeEditPassword = 'admin123';

  static const int attendanceWindowStartHour = 9;
  static const int attendanceWindowStartMinute = 0;
  static const int attendanceWindowEndHour = 10;
  static const int attendanceWindowEndMinute = 30;
}
```

**Verification:**

```bash
flutter analyze lib/core/
# Expected: No issues found!
```

**Commit:**

```bash
git add lib/core/utils/clock.dart lib/core/utils/attendance_window.dart lib/core/constants/app_constants.dart
git commit -m "feat(attendance): add Clock utility, attendance window check, app constants"
```

---

### Task 3: Domain entities

**Layer:** Domain

**Files:**
- Create: `lib/features/attendance/domain/entities/location_fix.dart`
- Create: `lib/features/attendance/domain/entities/location_access.dart`
- Create: `lib/features/attendance/domain/entities/office_location.dart`
- Create: `lib/features/attendance/domain/entities/attendance_record.dart`

**Implementation:**

```dart
// lib/features/attendance/domain/entities/location_fix.dart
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
```

```dart
// lib/features/attendance/domain/entities/location_access.dart
enum LocationAccess {
  preciseGranted,
  impreciseOnly,
  denied,
  deniedForever,
  serviceDisabled,
}
```

```dart
// lib/features/attendance/domain/entities/office_location.dart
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
```

```dart
// lib/features/attendance/domain/entities/attendance_record.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_record.freezed.dart';

@freezed
sealed class AttendanceRecord with _$AttendanceRecord {
  const factory AttendanceRecord({
    required String id,
    required DateTime checkedInAt,
    required double latitude,
    required double longitude,
    required double distanceMeters,
  }) = _AttendanceRecord;
}
```

**Verification:**

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze lib/features/attendance/
# Expected: No issues found!
```

**Commit:**

```bash
git add lib/features/attendance/domain/entities/
git commit -m "feat(attendance): add domain entities (LocationFix, LocationAccess, OfficeLocation, AttendanceRecord)"
```

---

### Task 4: Domain repository interfaces

**Layer:** Domain

**Files:**
- Create: `lib/features/attendance/domain/repositories/location_repository.dart`
- Create: `lib/features/attendance/domain/repositories/office_location_repository.dart`
- Create: `lib/features/attendance/domain/repositories/attendance_repository.dart`

**Implementation:**

```dart
// lib/features/attendance/domain/repositories/location_repository.dart
import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../entities/location_access.dart';
import '../entities/location_fix.dart';

abstract class LocationRepository {
  Future<Either<Failure, LocationAccess>> checkAccess();
  Future<Either<Failure, LocationAccess>> requestAccess();
  Stream<Either<Failure, LocationFix>> watchPosition();
  Future<void> openAppSettings();
}
```

```dart
// lib/features/attendance/domain/repositories/office_location_repository.dart
import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../entities/office_location.dart';

abstract class OfficeLocationRepository {
  Future<Either<Failure, OfficeLocation?>> getOfficeLocation();
  Future<Either<Failure, OfficeLocation>> saveOfficeLocation(OfficeLocation location);
}
```

```dart
// lib/features/attendance/domain/repositories/attendance_repository.dart
import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../entities/attendance_record.dart';

abstract class AttendanceRepository {
  Future<Either<Failure, AttendanceRecord?>> getTodayRecord();
  Future<Either<Failure, AttendanceRecord>> markAttendance(AttendanceRecord record);
}
```

**Verification:**

```bash
flutter analyze lib/features/attendance/
# Expected: No issues found!
```

**Commit:**

```bash
git add lib/features/attendance/domain/repositories/
git commit -m "feat(attendance): add domain repository interfaces"
```

---

### Task 5: Simple usecases

**Layer:** Domain

**Files:**
- Create: `lib/features/attendance/domain/usecases/check_location_access.dart`
- Create: `lib/features/attendance/domain/usecases/request_location_access.dart`
- Create: `lib/features/attendance/domain/usecases/get_office_location.dart`
- Create: `lib/features/attendance/domain/usecases/set_office_location.dart`
- Create: `lib/features/attendance/domain/usecases/get_today_attendance.dart`
- Create: `lib/features/attendance/domain/usecases/verify_office_password.dart`

**Implementation:**

```dart
// lib/features/attendance/domain/usecases/check_location_access.dart
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/location_access.dart';
import '../repositories/location_repository.dart';

@injectable
class CheckLocationAccess implements UseCase<LocationAccess, NoParams> {
  final LocationRepository _repository;
  CheckLocationAccess(this._repository);

  @override
  Future<Either<Failure, LocationAccess>> call(NoParams params) => _repository.checkAccess();
}
```

```dart
// lib/features/attendance/domain/usecases/request_location_access.dart
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/location_access.dart';
import '../repositories/location_repository.dart';

@injectable
class RequestLocationAccess implements UseCase<LocationAccess, NoParams> {
  final LocationRepository _repository;
  RequestLocationAccess(this._repository);

  @override
  Future<Either<Failure, LocationAccess>> call(NoParams params) => _repository.requestAccess();
}
```

```dart
// lib/features/attendance/domain/usecases/get_office_location.dart
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/office_location.dart';
import '../repositories/office_location_repository.dart';

@injectable
class GetOfficeLocation implements UseCase<OfficeLocation?, NoParams> {
  final OfficeLocationRepository _repository;
  GetOfficeLocation(this._repository);

  @override
  Future<Either<Failure, OfficeLocation?>> call(NoParams params) => _repository.getOfficeLocation();
}
```

```dart
// lib/features/attendance/domain/usecases/set_office_location.dart
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../core/utils/clock.dart';
import '../entities/location_fix.dart';
import '../entities/office_location.dart';
import '../repositories/office_location_repository.dart';

@injectable
class SetOfficeLocation implements UseCase<OfficeLocation, LocationFix> {
  final OfficeLocationRepository _repository;
  final Clock _clock;

  SetOfficeLocation(this._repository, this._clock);

  @override
  Future<Either<Failure, OfficeLocation>> call(LocationFix params) {
    final office = OfficeLocation(
      latitude: params.latitude,
      longitude: params.longitude,
      setAt: _clock.now(),
    );
    return _repository.saveOfficeLocation(office);
  }
}
```

```dart
// lib/features/attendance/domain/usecases/get_today_attendance.dart
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/attendance_record.dart';
import '../repositories/attendance_repository.dart';

@injectable
class GetTodayAttendance implements UseCase<AttendanceRecord?, NoParams> {
  final AttendanceRepository _repository;
  GetTodayAttendance(this._repository);

  @override
  Future<Either<Failure, AttendanceRecord?>> call(NoParams params) => _repository.getTodayRecord();
}
```

```dart
// lib/features/attendance/domain/usecases/verify_office_password.dart
import 'package:injectable/injectable.dart';
import '../../../../core/constants/app_constants.dart';

/// Single source of truth for the hardcoded office-edit password. Real
/// authentication is out of scope for this assessment.
@injectable
class VerifyOfficePassword {
  bool call(String password) => password == AppConstants.officeEditPassword;
}
```

**Verification:**

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze lib/features/attendance/
# Expected: No issues found!
```

**Commit:**

```bash
git add lib/features/attendance/domain/usecases/
git commit -m "feat(attendance): add simple domain usecases"
```

---

### Task 6: MarkAttendance usecase (business rules)

**Layer:** Domain

**Files:**
- Create: `lib/features/attendance/domain/usecases/mark_attendance.dart`

**Implementation:**

```dart
// lib/features/attendance/domain/usecases/mark_attendance.dart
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
    }
  }

  Future<T> _unwrap<T>(Either<Failure, T> either) {
    return either.fold(
      (failure) => Future<T>.error(_MarkAttendanceRejected(failure)),
      (value) => Future.value(value),
    );
  }
}
```

**Verification:**

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze lib/features/attendance/
# Expected: No issues found!
```

**Commit:**

```bash
git add lib/features/attendance/domain/usecases/mark_attendance.dart
git commit -m "feat(attendance): add MarkAttendance usecase with server-side re-validation"
```

---

## Phase 2: Data Layer

### Task 7: Drift tables + AppDatabase rewrite

**Layer:** Data

**Files:**
- Create: `lib/core/database/tables/office_location_table.dart`
- Create: `lib/core/database/tables/attendance_records_table.dart`
- Modify: `lib/core/database/app_database.dart`

**Implementation:**

```dart
// lib/core/database/tables/office_location_table.dart
import 'package:drift/drift.dart';

/// Singleton config table — always exactly one row (id fixed at 1 by the
/// datasource), enforced via upsert rather than a DB-level constraint.
@DataClassName('OfficeLocationRow')
class OfficeLocations extends Table {
  IntColumn get id => integer()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  DateTimeColumn get setAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
```

```dart
// lib/core/database/tables/attendance_records_table.dart
import 'package:drift/drift.dart';

@DataClassName('AttendanceRecordRow')
class AttendanceRecords extends Table {
  TextColumn get id => text()();
  DateTimeColumn get checkedInAt => dateTime()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  RealColumn get distanceMeters => real()();

  @override
  Set<Column> get primaryKey => {id};
}
```

```dart
// lib/core/database/app_database.dart (full replacement)
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'tables/attendance_records_table.dart';
import 'tables/office_location_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [OfficeLocations, AttendanceRecords])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// In-memory constructor for tests — avoids the path_provider platform
  /// channel that the default constructor's file-backed connection needs.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'app.db'));
    return NativeDatabase.createInBackground(file);
  });
}
```

**Verification:**

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze lib/core/
# Expected: No issues found!
```

**Commit:**

```bash
git add lib/core/database/
git commit -m "feat(attendance): replace multi-location Drift schema with singleton office + attendance tables"
```

---

### Task 8: Data models

**Layer:** Data

**Files:**
- Create: `lib/features/attendance/data/models/office_location_model.dart`
- Create: `lib/features/attendance/data/models/attendance_record_model.dart`

**Implementation:**

```dart
// lib/features/attendance/data/models/office_location_model.dart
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

  factory OfficeLocationModel.fromEntity(OfficeLocation entity) => OfficeLocationModel(
    latitude: entity.latitude,
    longitude: entity.longitude,
    setAt: entity.setAt,
  );

  OfficeLocation toEntity() => OfficeLocation(latitude: latitude, longitude: longitude, setAt: setAt);
}
```

```dart
// lib/features/attendance/data/models/attendance_record_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/attendance_record.dart';

part 'attendance_record_model.freezed.dart';

@freezed
sealed class AttendanceRecordModel with _$AttendanceRecordModel {
  const AttendanceRecordModel._();

  const factory AttendanceRecordModel({
    required String id,
    required DateTime checkedInAt,
    required double latitude,
    required double longitude,
    required double distanceMeters,
  }) = _AttendanceRecordModel;

  factory AttendanceRecordModel.fromEntity(AttendanceRecord entity) => AttendanceRecordModel(
    id: entity.id,
    checkedInAt: entity.checkedInAt,
    latitude: entity.latitude,
    longitude: entity.longitude,
    distanceMeters: entity.distanceMeters,
  );

  AttendanceRecord toEntity() => AttendanceRecord(
    id: id,
    checkedInAt: checkedInAt,
    latitude: latitude,
    longitude: longitude,
    distanceMeters: distanceMeters,
  );
}
```

**Verification:**

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze lib/features/attendance/
# Expected: No issues found!
```

**Commit:**

```bash
git add lib/features/attendance/data/models/
git commit -m "feat(attendance): add data models"
```

---

### Task 9: GeolocatorLocationDataSource

**Layer:** Data

**Files:**
- Create: `lib/features/attendance/data/datasources/geolocator_location_datasource.dart`

**Implementation:**

```dart
// lib/features/attendance/data/datasources/geolocator_location_datasource.dart
import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/location_access.dart';
import '../../domain/entities/location_fix.dart';

/// Maps raw geolocator permission + accuracy status into our domain
/// [LocationAccess] enum. Kept as a standalone pure function so it's testable
/// without touching the platform channel.
LocationAccess mapToLocationAccess({
  required bool serviceEnabled,
  required LocationPermission permission,
  required LocationAccuracyStatus accuracyStatus,
}) {
  if (!serviceEnabled) return LocationAccess.serviceDisabled;

  switch (permission) {
    case LocationPermission.denied:
      return LocationAccess.denied;
    case LocationPermission.deniedForever:
      return LocationAccess.deniedForever;
    case LocationPermission.whileInUse:
    case LocationPermission.always:
      return accuracyStatus == LocationAccuracyStatus.precise
          ? LocationAccess.preciseGranted
          : LocationAccess.impreciseOnly;
    case LocationPermission.unableToDetermine:
      return LocationAccess.denied;
  }
}

abstract class LocationDataSource {
  Future<LocationAccess> checkAccess();
  Future<LocationAccess> requestAccess();
  Stream<LocationFix> watchPosition();
  Future<void> openAppSettings();
}

@Injectable(as: LocationDataSource)
class GeolocatorLocationDataSource implements LocationDataSource {
  @override
  Future<LocationAccess> checkAccess() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    final permission = await Geolocator.checkPermission();
    final accuracyStatus = await Geolocator.getLocationAccuracy();
    return mapToLocationAccess(
      serviceEnabled: serviceEnabled,
      permission: permission,
      accuracyStatus: accuracyStatus,
    );
  }

  @override
  Future<LocationAccess> requestAccess() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return LocationAccess.serviceDisabled;

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    final accuracyStatus = await Geolocator.getLocationAccuracy();
    return mapToLocationAccess(
      serviceEnabled: serviceEnabled,
      permission: permission,
      accuracyStatus: accuracyStatus,
    );
  }

  @override
  Stream<LocationFix> watchPosition() {
    const settings = LocationSettings(accuracy: LocationAccuracy.best, distanceFilter: 1);
    return Geolocator.getPositionStream(locationSettings: settings).map(
      (position) => LocationFix(
        latitude: position.latitude,
        longitude: position.longitude,
        accuracyMeters: position.accuracy,
        timestamp: position.timestamp,
      ),
    );
  }

  @override
  Future<void> openAppSettings() => Geolocator.openAppSettings();
}
```

**Verification:**

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze lib/features/attendance/
# Expected: No issues found! If Position.timestamp or getLocationAccuracy()
# signatures differ from what's used here, that's a geolocator API-version
# drift — fix the call site to match what pub resolved, same as any other dep.
```

**Commit:**

```bash
git add lib/features/attendance/data/datasources/geolocator_location_datasource.dart
git commit -m "feat(attendance): add GeolocatorLocationDataSource with testable permission mapping"
```

---

### Task 10: Local datasources (office location + attendance)

**Layer:** Data

**Addendum (from Task 6 code review):** `MarkAttendance` (domain layer) checks
"not already marked today" and then writes the record as two separate steps — a caller
that invokes it twice concurrently (e.g. a UI double-tap racing ahead of the bloc's
`isMarking` guard) could pass the check twice before either write lands, producing two
`AttendanceRecord` rows for one day. The bloc layer (Task 14) mitigates this in the common
case since flutter_bloc processes events sequentially by default, but that's incidental,
not a guarantee this layer provides. When implementing `markAttendance()` below, wrap the
"check for an existing today record, then insert" sequence in a single Drift
`_db.transaction(() async { ... })` block so the check-and-write is atomic at the data
layer — the one place that can actually close this race regardless of what any future
caller does.

**Files:**
- Create: `lib/features/attendance/data/datasources/office_location_local_datasource.dart`
- Create: `lib/features/attendance/data/datasources/attendance_local_datasource.dart`

**Implementation:**

```dart
// lib/features/attendance/data/datasources/office_location_local_datasource.dart
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/database/app_database.dart';
import '../models/office_location_model.dart';

abstract class OfficeLocationLocalDataSource {
  Future<OfficeLocationModel?> getOfficeLocation();
  Future<OfficeLocationModel> saveOfficeLocation(OfficeLocationModel location);
}

@Injectable(as: OfficeLocationLocalDataSource)
class OfficeLocationLocalDataSourceImpl implements OfficeLocationLocalDataSource {
  static const _singletonId = 1;
  final AppDatabase _db;

  OfficeLocationLocalDataSourceImpl(this._db);

  @override
  Future<OfficeLocationModel?> getOfficeLocation() async {
    final row = await (_db.select(_db.officeLocations)..where((t) => t.id.equals(_singletonId)))
        .getSingleOrNull();
    if (row == null) return null;
    return OfficeLocationModel(latitude: row.latitude, longitude: row.longitude, setAt: row.setAt);
  }

  @override
  Future<OfficeLocationModel> saveOfficeLocation(OfficeLocationModel location) async {
    await _db.into(_db.officeLocations).insertOnConflictUpdate(
      OfficeLocationsCompanion.insert(
        id: const Value(_singletonId),
        latitude: location.latitude,
        longitude: location.longitude,
        setAt: location.setAt,
      ),
    );
    return location;
  }
}
```

```dart
// lib/features/attendance/data/datasources/attendance_local_datasource.dart
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/database/app_database.dart';
import '../models/attendance_record_model.dart';

abstract class AttendanceLocalDataSource {
  Future<AttendanceRecordModel?> getTodayRecord();
  Future<AttendanceRecordModel> markAttendance(AttendanceRecordModel record);
}

@Injectable(as: AttendanceLocalDataSource)
class AttendanceLocalDataSourceImpl implements AttendanceLocalDataSource {
  final AppDatabase _db;
  AttendanceLocalDataSourceImpl(this._db);

  @override
  Future<AttendanceRecordModel?> getTodayRecord() async {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final startOfNextDay = startOfDay.add(const Duration(days: 1));

    final row = await (_db.select(_db.attendanceRecords)
          ..where((t) =>
              t.checkedInAt.isBiggerOrEqualValue(startOfDay) &
              t.checkedInAt.isSmallerThanValue(startOfNextDay))
          ..orderBy([(t) => OrderingTerm.desc(t.checkedInAt)])
          ..limit(1))
        .getSingleOrNull();
    if (row == null) return null;
    return _rowToModel(row);
  }

  @override
  Future<AttendanceRecordModel> markAttendance(AttendanceRecordModel record) async {
    await _db.into(_db.attendanceRecords).insert(AttendanceRecordsCompanion.insert(
      id: record.id,
      checkedInAt: record.checkedInAt,
      latitude: record.latitude,
      longitude: record.longitude,
      distanceMeters: record.distanceMeters,
    ));
    return record;
  }

  AttendanceRecordModel _rowToModel(AttendanceRecordRow row) => AttendanceRecordModel(
    id: row.id,
    checkedInAt: row.checkedInAt,
    latitude: row.latitude,
    longitude: row.longitude,
    distanceMeters: row.distanceMeters,
  );
}
```

**Verification:**

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze lib/features/attendance/
# Expected: No issues found!
```

**Commit:**

```bash
git add lib/features/attendance/data/datasources/office_location_local_datasource.dart lib/features/attendance/data/datasources/attendance_local_datasource.dart
git commit -m "feat(attendance): add Drift-backed local datasources"
```

---

### Task 11: Repository implementations

**Layer:** Data

**Addendum (from Task 10 code review):** Task 10's `AttendanceLocalDataSourceImpl
.markAttendance()` throws a bare `StateError('Attendance already marked today.')` (not a
`CacheException`) when its transaction's internal check finds a same-day record already
exists — this is the TOCTOU-race guard added in Task 10, and it's a real, reachable path
(a UI double-tap racing ahead of the bloc's `isMarking` guard). `AttendanceRepositoryImpl
.markAttendance()` below MUST catch `StateError` in addition to `CacheException` and map
it to `Failure.validation(...)` (not `Failure.cache`, since this is a business-rule
rejection, not a storage failure — consistent with how `MarkAttendance`'s own domain-layer
pre-check already reports the common case via `Failure.validation`). Without this, a
same-day double-write attempt throws uncaught past the `Either` boundary and crashes
instead of surfacing as a normal error. See the corrected code block below (it already
includes the extra `on StateError catch` clause — implement it as shown, don't use only
the `on CacheException catch` form).

**Files:**
- Create: `lib/features/attendance/data/repositories/location_repository_impl.dart`
- Create: `lib/features/attendance/data/repositories/office_location_repository_impl.dart`
- Create: `lib/features/attendance/data/repositories/attendance_repository_impl.dart`

**Implementation:**

```dart
// lib/features/attendance/data/repositories/location_repository_impl.dart
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/location_access.dart';
import '../../domain/entities/location_fix.dart';
import '../../domain/repositories/location_repository.dart';
import '../datasources/geolocator_location_datasource.dart';

@Injectable(as: LocationRepository)
class LocationRepositoryImpl implements LocationRepository {
  final LocationDataSource _dataSource;
  LocationRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, LocationAccess>> checkAccess() async {
    try {
      return Right(await _dataSource.checkAccess());
    } catch (e) {
      return Left(Failure.location(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, LocationAccess>> requestAccess() async {
    try {
      return Right(await _dataSource.requestAccess());
    } catch (e) {
      return Left(Failure.location(message: e.toString()));
    }
  }

  @override
  Stream<Either<Failure, LocationFix>> watchPosition() {
    return _dataSource.watchPosition().transform(
      StreamTransformer<LocationFix, Either<Failure, LocationFix>>.fromHandlers(
        handleData: (fix, sink) => sink.add(Right(fix)),
        handleError: (error, stackTrace, sink) =>
            sink.add(Left(Failure.location(message: error.toString()))),
      ),
    );
  }

  @override
  Future<void> openAppSettings() => _dataSource.openAppSettings();
}
```

```dart
// lib/features/attendance/data/repositories/office_location_repository_impl.dart
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/office_location.dart';
import '../../domain/repositories/office_location_repository.dart';
import '../datasources/office_location_local_datasource.dart';
import '../models/office_location_model.dart';

@Injectable(as: OfficeLocationRepository)
class OfficeLocationRepositoryImpl implements OfficeLocationRepository {
  final OfficeLocationLocalDataSource _localDataSource;
  OfficeLocationRepositoryImpl(this._localDataSource);

  @override
  Future<Either<Failure, OfficeLocation?>> getOfficeLocation() async {
    try {
      final model = await _localDataSource.getOfficeLocation();
      return Right(model?.toEntity());
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message));
    }
  }

  @override
  Future<Either<Failure, OfficeLocation>> saveOfficeLocation(OfficeLocation location) async {
    try {
      final model = await _localDataSource.saveOfficeLocation(OfficeLocationModel.fromEntity(location));
      return Right(model.toEntity());
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message));
    }
  }
}
```

```dart
// lib/features/attendance/data/repositories/attendance_repository_impl.dart
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/attendance_record.dart';
import '../../domain/repositories/attendance_repository.dart';
import '../datasources/attendance_local_datasource.dart';
import '../models/attendance_record_model.dart';

@Injectable(as: AttendanceRepository)
class AttendanceRepositoryImpl implements AttendanceRepository {
  final AttendanceLocalDataSource _localDataSource;
  AttendanceRepositoryImpl(this._localDataSource);

  @override
  Future<Either<Failure, AttendanceRecord?>> getTodayRecord() async {
    try {
      final model = await _localDataSource.getTodayRecord();
      return Right(model?.toEntity());
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message));
    }
  }

  @override
  Future<Either<Failure, AttendanceRecord>> markAttendance(AttendanceRecord record) async {
    try {
      final model = await _localDataSource.markAttendance(AttendanceRecordModel.fromEntity(record));
      return Right(model.toEntity());
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message));
    } on StateError catch (e) {
      // Thrown by AttendanceLocalDataSourceImpl's transaction when it finds a
      // same-day record already exists — a real race (double-tap racing ahead
      // of the bloc's isMarking guard), not a storage failure.
      return Left(Failure.validation(message: e.message));
    }
  }
}
```

**Verification:**

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze lib/features/attendance/
# Expected: No issues found!
```

**Commit:**

```bash
git add lib/features/attendance/data/repositories/
git commit -m "feat(attendance): add repository implementations"
```

---

## Phase 3: Presentation Layer

### Task 12: LocationAccessState + LocationAccessCubit

**Layer:** Presentation

**Files:**
- Create: `lib/features/attendance/presentation/cubit/location_access_state.dart`
- Create: `lib/features/attendance/presentation/cubit/location_access_cubit.dart`

**Implementation:**

```dart
// lib/features/attendance/presentation/cubit/location_access_state.dart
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
  }) = _LocationAccessState;
}
```

```dart
// lib/features/attendance/presentation/cubit/location_access_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/repositories/location_repository.dart';
import '../../domain/usecases/check_location_access.dart';
import '../../domain/usecases/request_location_access.dart';
import 'location_access_state.dart';

@lazySingleton
class LocationAccessCubit extends Cubit<LocationAccessState> {
  final CheckLocationAccess _checkLocationAccess;
  final RequestLocationAccess _requestLocationAccess;
  final LocationRepository _locationRepository;

  LocationAccessCubit(
    this._checkLocationAccess,
    this._requestLocationAccess,
    this._locationRepository,
  ) : super(const LocationAccessState()) {
    check();
  }

  Future<void> check() async {
    emit(state.copyWith(isChecking: true));
    final result = await _checkLocationAccess(const NoParams());
    result.fold(
      (failure) => emit(state.copyWith(isChecking: false, attempt: state.attempt + 1)),
      (access) => emit(state.copyWith(isChecking: false, access: access, attempt: state.attempt + 1)),
    );
  }

  Future<void> request() async {
    emit(state.copyWith(isChecking: true));
    final result = await _requestLocationAccess(const NoParams());
    result.fold(
      (failure) => emit(state.copyWith(isChecking: false, attempt: state.attempt + 1)),
      (access) => emit(state.copyWith(isChecking: false, access: access, attempt: state.attempt + 1)),
    );
  }

  Future<void> openSettings() => _locationRepository.openAppSettings();
}
```

**Verification:**

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze lib/features/attendance/
# Expected: No issues found!
```

**Commit:**

```bash
git add lib/features/attendance/presentation/cubit/
git commit -m "feat(attendance): add LocationAccessCubit for the app-wide permission gate"
```

---

### Task 13: AttendanceBlockReason, AttendanceEvent, AttendanceState

**Layer:** Presentation

**Files:**
- Create: `lib/features/attendance/presentation/bloc/attendance_block_reason.dart`
- Create: `lib/features/attendance/presentation/bloc/attendance_event.dart`
- Create: `lib/features/attendance/presentation/bloc/attendance_state.dart`

**Implementation:**

```dart
// lib/features/attendance/presentation/bloc/attendance_block_reason.dart
enum AttendanceBlockReason {
  none,
  officeLocationNotSet,
  positionUnavailable,
  outOfRange,
  outsideWindow,
  alreadyMarked,
}
```

```dart
// lib/features/attendance/presentation/bloc/attendance_event.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/location_fix.dart';

part 'attendance_event.freezed.dart';

@freezed
sealed class AttendanceEvent with _$AttendanceEvent {
  const factory AttendanceEvent.started() = AttendanceEventStarted;
  const factory AttendanceEvent.positionUpdated(LocationFix fix) = AttendanceEventPositionUpdated;
  const factory AttendanceEvent.positionUnavailable(String message) = AttendanceEventPositionUnavailable;
  const factory AttendanceEvent.setOfficeLocationRequested() = AttendanceEventSetOfficeLocationRequested;
  const factory AttendanceEvent.editOfficeLocationRequested(String password) =
      AttendanceEventEditOfficeLocationRequested;
  const factory AttendanceEvent.markAttendanceRequested() = AttendanceEventMarkAttendanceRequested;
}
```

```dart
// lib/features/attendance/presentation/bloc/attendance_state.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/attendance_record.dart';
import '../../domain/entities/location_fix.dart';
import '../../domain/entities/office_location.dart';
import 'attendance_block_reason.dart';

part 'attendance_state.freezed.dart';

@freezed
sealed class AttendanceState with _$AttendanceState {
  const AttendanceState._();

  const factory AttendanceState({
    @Default(true) bool isLoading,
    OfficeLocation? officeLocation,
    LocationFix? currentFix,
    double? distanceMeters,
    AttendanceRecord? todayRecord,
    @Default(AttendanceBlockReason.officeLocationNotSet) AttendanceBlockReason blockReason,
    @Default(false) bool isMarking,
    @Default(false) bool isSavingOfficeLocation,
    String? officeLocationError,
    String? markAttendanceError,
  }) = _AttendanceState;

  bool get canMarkAttendance => blockReason == AttendanceBlockReason.none && !isMarking;
}
```

**Verification:**

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze lib/features/attendance/
# Expected: No issues found!
```

**Commit:**

```bash
git add lib/features/attendance/presentation/bloc/attendance_block_reason.dart lib/features/attendance/presentation/bloc/attendance_event.dart lib/features/attendance/presentation/bloc/attendance_state.dart
git commit -m "feat(attendance): add AttendanceBloc event and state types"
```

---

### Task 14: AttendanceBloc

**Layer:** Presentation

**Addendum (from Task 13 code review):** `AttendanceState` gained a general `error` field
(for ambient issues not tied to a specific user action — the initial `started()` load
failing, or the position stream reporting `positionUnavailable`). Wire it up below:
`_onStarted` sets it if either the office-location or today-record fetch fails;
`_onPositionUnavailable` sets it to the event's message; `_onPositionUpdated` clears it
back to `null` (a fresh fix means position is available again).

**Files:**
- Create: `lib/features/attendance/presentation/bloc/attendance_bloc.dart`

**Implementation:**

```dart
// lib/features/attendance/presentation/bloc/attendance_bloc.dart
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

    final loadError = officeResult.fold((f) => f.message, (_) => null) ??
        todayResult.fold((f) => f.message, (_) => null);

    emit(state.copyWith(
      isLoading: false,
      officeLocation: officeResult.fold((_) => null, (o) => o),
      todayRecord: todayResult.fold((_) => null, (r) => r),
      error: loadError,
    ));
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
  ) async {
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

  Future<void> _onEditOfficeLocationRequested(
    AttendanceEventEditOfficeLocationRequested event,
    Emitter<AttendanceState> emit,
  ) async {
    if (!_verifyOfficePassword(event.password)) {
      emit(state.copyWith(officeLocationError: 'Incorrect password.'));
      return;
    }
    await _onSetOfficeLocationRequested(const AttendanceEvent.setOfficeLocationRequested(), emit);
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
      distance = (latitude: s.currentFix!.latitude, longitude: s.currentFix!.longitude).distanceTo(
        (latitude: s.officeLocation!.latitude, longitude: s.officeLocation!.longitude),
      );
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
```

**Verification:**

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze lib/features/attendance/
# Expected: No issues found!
```

**Commit:**

```bash
git add lib/features/attendance/presentation/bloc/attendance_bloc.dart
git commit -m "feat(attendance): add AttendanceBloc — office location, live distance, mark-attendance flow"
```

---

### Task 15: GoRouterRefreshStream, real AppRouter, main.dart wiring

**Layer:** Presentation / Integration

**Files:**
- Create: `lib/core/router/go_router_refresh_stream.dart`
- Modify: `lib/core/router/app_router.dart` (replaces the Task 1 stub)
- Modify: `lib/main.dart`

**Note:** This task references `AttendancePage` and `OnboardingLocationPage`, created
in Tasks 21–22 below. Apply Tasks 16–22 (widgets + pages) before this one, or apply
this one last within Phase 3 — either order is fine since nothing before it depends on
the router.

**Addendum (from Task 12 code review):** nothing in this plan re-checks location access
after the app launches — if the user revokes precise location from OS Settings while the
app is backgrounded, `LocationAccessCubit`'s state goes stale indefinitely and the router
never redirects back to onboarding. `GeoAttendanceApp` below must be a `StatefulWidget`
using `WidgetsBindingObserver` to call `locationAccessCubit.check()` on
`AppLifecycleState.resumed` — this is also what makes the "Go to Settings" flow from the
onboarding page actually work end-to-end (the user backgrounds the app to change the OS
setting, then returns).

**Implementation:**

```dart
// lib/core/router/go_router_refresh_stream.dart
import 'dart:async';
import 'package:flutter/foundation.dart';

/// Standard go_router community pattern: turns a Stream into a Listenable so
/// GoRouter's `redirect` re-evaluates whenever the stream emits.
class GoRouterRefreshStream extends ChangeNotifier {
  late final StreamSubscription<dynamic> _subscription;

  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
```

```dart
// lib/core/router/app_router.dart (full replacement of the Task 1 stub)
import 'package:go_router/go_router.dart';
import '../../features/attendance/domain/entities/location_access.dart';
import '../../features/attendance/presentation/cubit/location_access_cubit.dart';
import '../../features/attendance/presentation/pages/attendance_page.dart';
import '../../features/attendance/presentation/pages/onboarding_location_page.dart';
import 'go_router_refresh_stream.dart';

class AppRouter {
  AppRouter._();

  static const String onboarding = '/onboarding';
  static const String attendance = '/attendance';

  static GoRouter create(LocationAccessCubit cubit) {
    return GoRouter(
      initialLocation: onboarding,
      refreshListenable: GoRouterRefreshStream(cubit.stream),
      redirect: (context, state) {
        final hasPreciseAccess = cubit.state.access == LocationAccess.preciseGranted;
        final isOnboarding = state.matchedLocation == onboarding;

        if (!hasPreciseAccess && !isOnboarding) return onboarding;
        if (hasPreciseAccess && isOnboarding) return attendance;
        return null;
      },
      routes: [
        GoRoute(path: onboarding, builder: (context, state) => const OnboardingLocationPage()),
        GoRoute(path: attendance, builder: (context, state) => const AttendancePage()),
      ],
    );
  }
}
```

```dart
// lib/main.dart (full replacement)
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'core/constants/app_constants.dart';
import 'core/di/injection.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/attendance/presentation/cubit/location_access_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(GeoAttendanceApp(locationAccessCubit: getIt<LocationAccessCubit>()));
}

class GeoAttendanceApp extends StatefulWidget {
  final LocationAccessCubit locationAccessCubit;

  const GeoAttendanceApp({super.key, required this.locationAccessCubit});

  @override
  State<GeoAttendanceApp> createState() => _GeoAttendanceAppState();
}

class _GeoAttendanceAppState extends State<GeoAttendanceApp> with WidgetsBindingObserver {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _router = AppRouter.create(widget.locationAccessCubit);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Precise location can be revoked from OS Settings while backgrounded —
    // re-check on resume so the router redirect and onboarding UI reflect
    // reality instead of staying on stale state indefinitely.
    if (state == AppLifecycleState.resumed) {
      widget.locationAccessCubit.check();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: widget.locationAccessCubit,
      child: MaterialApp.router(
        title: AppConstants.appName,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        routerConfig: _router,
      ),
    );
  }
}
```

**Verification:**

```bash
flutter analyze
# Expected: No issues found! (only once Tasks 16-22 exist too)
```

**Commit:**

```bash
git add lib/core/router/ lib/main.dart
git commit -m "feat(attendance): wire GoRouter permission-gate redirect and app entrypoint"
```

---

### Task 16: MapPreview widget

**Layer:** Presentation

**Files:**
- Create: `lib/features/attendance/presentation/widgets/map_preview.dart`

**Implementation:**

```dart
// lib/features/attendance/presentation/widgets/map_preview.dart
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as latlong;

class MapPreview extends StatelessWidget {
  final double? latitude;
  final double? longitude;

  const MapPreview({super.key, this.latitude, this.longitude});

  @override
  Widget build(BuildContext context) {
    if (latitude == null || longitude == null) {
      return Container(
        height: 160,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: const Text('Office location not set'),
      );
    }

    final center = latlong.LatLng(latitude!, longitude!);
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        height: 160,
        child: Stack(
          children: [
            FlutterMap(
              options: MapOptions(
                initialCenter: center,
                initialZoom: 16,
                interactionOptions: const InteractionOptions(flags: InteractiveFlag.none),
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.rokon.uddin.geo_attendance',
                ),
                MarkerLayer(markers: [
                  Marker(
                    point: center,
                    width: 32,
                    height: 32,
                    child: const Icon(Icons.location_pin, color: Colors.red, size: 32),
                  ),
                ]),
              ],
            ),
            Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.location_on, size: 14, color: Colors.blue),
                    const SizedBox(width: 4),
                    Text(
                      'Lat: ${latitude!.toStringAsFixed(4)}, Lon: ${longitude!.toStringAsFixed(4)}',
                      style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

**Verification:**

```bash
flutter analyze lib/features/attendance/
# Expected: No issues found! If flutter_map's Marker/MapOptions API differs
# from what pub resolved (breaking changes happen across flutter_map majors),
# adjust to match — same as any other dependency API drift.
```

**Commit:**

```bash
git add lib/features/attendance/presentation/widgets/map_preview.dart
git commit -m "feat(attendance): add MapPreview widget (OSM via flutter_map)"
```

---

### Task 17: DistanceRing widget

**Layer:** Presentation

**Files:**
- Create: `lib/features/attendance/presentation/widgets/distance_ring.dart`

**Implementation:**

```dart
// lib/features/attendance/presentation/widgets/distance_ring.dart
import 'dart:math' as math;
import 'package:flutter/material.dart';

class DistanceRing extends StatelessWidget {
  final double? distanceMeters;
  final bool inRange;

  const DistanceRing({super.key, required this.distanceMeters, required this.inRange});

  @override
  Widget build(BuildContext context) {
    final color = inRange ? Colors.green : Colors.red;
    final progress = distanceMeters == null ? 0.0 : (distanceMeters! / 200).clamp(0.0, 1.0);

    return SizedBox(
      width: 220,
      height: 220,
      child: CustomPaint(
        painter: _RingPainter(progress: progress, color: color),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                distanceMeters == null ? '--' : '${distanceMeters!.toStringAsFixed(0)}m',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(inRange ? 'HERE' : 'AWAY', style: Theme.of(context).textTheme.labelMedium),
            ],
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  final Color color;

  _RingPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 8;

    final backgroundPaint = Paint()
      ..color = Colors.grey.shade300
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, backgroundPaint);

    final foregroundPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;
    final sweep = 2 * math.pi * progress;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), -math.pi / 2, sweep, false, foregroundPaint);
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}
```

**Verification:**

```bash
flutter analyze lib/features/attendance/
# Expected: No issues found!
```

**Commit:**

```bash
git add lib/features/attendance/presentation/widgets/distance_ring.dart
git commit -m "feat(attendance): add DistanceRing custom-painted arc"
```

---

### Task 18: RangeStatusBadge widget

**Layer:** Presentation

**Files:**
- Create: `lib/features/attendance/presentation/widgets/range_status_badge.dart`

**Implementation:**

```dart
// lib/features/attendance/presentation/widgets/range_status_badge.dart
import 'package:flutter/material.dart';
import '../bloc/attendance_block_reason.dart';

class RangeStatusBadge extends StatelessWidget {
  final AttendanceBlockReason reason;

  const RangeStatusBadge({super.key, required this.reason});

  @override
  Widget build(BuildContext context) {
    final inRange = reason == AttendanceBlockReason.none || reason == AttendanceBlockReason.alreadyMarked;
    final color = inRange ? Colors.green : Colors.red;
    final label = inRange ? 'IN RANGE' : 'OUT OF RANGE';
    final message = switch (reason) {
      AttendanceBlockReason.officeLocationNotSet =>
        'Set the office location to start tracking your distance.',
      AttendanceBlockReason.positionUnavailable => 'Unable to determine your current location.',
      AttendanceBlockReason.outsideWindow =>
        'Attendance can only be marked between 09:00 AM and 10:30 AM.',
      AttendanceBlockReason.outOfRange =>
        'Move within 50 meters of the designated office location to enable check-in.',
      AttendanceBlockReason.alreadyMarked => 'You have already marked attendance today.',
      AttendanceBlockReason.none => 'You are within range. You can mark attendance now.',
    };

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.circle, size: 8, color: color),
              const SizedBox(width: 6),
              Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(message, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
```

**Verification:**

```bash
flutter analyze lib/features/attendance/
# Expected: No issues found!
```

**Commit:**

```bash
git add lib/features/attendance/presentation/widgets/range_status_badge.dart
git commit -m "feat(attendance): add RangeStatusBadge with per-reason guidance text"
```

---

### Task 19: MarkAttendanceCard widget

**Layer:** Presentation

**Files:**
- Create: `lib/features/attendance/presentation/widgets/mark_attendance_card.dart`

**Implementation:**

```dart
// lib/features/attendance/presentation/widgets/mark_attendance_card.dart
import 'package:flutter/material.dart';

class MarkAttendanceCard extends StatelessWidget {
  final bool canMark;
  final bool isMarking;
  final bool alreadyMarked;
  final String? errorMessage;
  final VoidCallback onPressed;

  const MarkAttendanceCard({
    super.key,
    required this.canMark,
    required this.isMarking,
    required this.alreadyMarked,
    required this.errorMessage,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400, width: 1.5),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(
            alreadyMarked ? Icons.check_circle : Icons.lock_outline,
            size: 40,
            color: alreadyMarked ? Colors.green : Colors.grey,
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: canMark && !isMarking ? onPressed : null,
              child: isMarking
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                    )
                  : Text(alreadyMarked ? 'Checked In' : 'Mark Attendance'),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'AVAILABLE 09:00 AM - 10:30 AM',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.grey),
          ),
          if (errorMessage != null) ...[
            const SizedBox(height: 8),
            Text(errorMessage!, style: const TextStyle(color: Colors.red, fontSize: 12)),
          ],
        ],
      ),
    );
  }
}
```

**Verification:**

```bash
flutter analyze lib/features/attendance/
# Expected: No issues found!
```

**Commit:**

```bash
git add lib/features/attendance/presentation/widgets/mark_attendance_card.dart
git commit -m "feat(attendance): add MarkAttendanceCard widget"
```

---

### Task 20: EditOfficeLocationDialog widget

**Layer:** Presentation

**Files:**
- Create: `lib/features/attendance/presentation/widgets/edit_office_location_dialog.dart`

**Implementation:**

```dart
// lib/features/attendance/presentation/widgets/edit_office_location_dialog.dart
import 'package:flutter/material.dart';

/// Returns the entered password via `Navigator.pop(password)`; the caller
/// (AttendancePage) is responsible for sending it to the bloc and showing
/// the "incorrect password" error, since verification is async.
class EditOfficeLocationDialog extends StatefulWidget {
  const EditOfficeLocationDialog({super.key});

  @override
  State<EditOfficeLocationDialog> createState() => _EditOfficeLocationDialogState();
}

class _EditOfficeLocationDialogState extends State<EditOfficeLocationDialog> {
  final _controller = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Confirm Authorization'),
      content: TextField(
        controller: _controller,
        obscureText: true,
        autofocus: true,
        decoration: InputDecoration(labelText: 'Password', errorText: _error),
        onSubmitted: (_) => _submit(),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
        FilledButton(onPressed: _submit, child: const Text('Confirm')),
      ],
    );
  }

  void _submit() {
    if (_controller.text.isEmpty) {
      setState(() => _error = 'Enter the authorization password.');
      return;
    }
    Navigator.of(context).pop(_controller.text);
  }
}
```

**Verification:**

```bash
flutter analyze lib/features/attendance/
# Expected: No issues found!
```

**Commit:**

```bash
git add lib/features/attendance/presentation/widgets/edit_office_location_dialog.dart
git commit -m "feat(attendance): add EditOfficeLocationDialog"
```

---

### Task 21: OnboardingLocationPage

**Layer:** Presentation

**Files:**
- Create: `lib/features/attendance/presentation/pages/onboarding_location_page.dart`

**Implementation:**

```dart
// lib/features/attendance/presentation/pages/onboarding_location_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/location_access.dart';
import '../cubit/location_access_cubit.dart';
import '../cubit/location_access_state.dart';

class OnboardingLocationPage extends StatelessWidget {
  const OnboardingLocationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<LocationAccessCubit, LocationAccessState>(
          listener: (context, state) {
            if (state.isChecking) return;
            final access = state.access;
            if (access != null && access != LocationAccess.preciseGranted) {
              _showAccessProblemDialog(context, access);
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.location_on, size: 72, color: Colors.blue),
                  const SizedBox(height: 24),
                  Text(
                    'Precise Location Required',
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Geo Attendance uses your precise location to confirm you are physically at '
                    'the office when you set the office location or mark attendance.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: state.isChecking ? null : () => context.read<LocationAccessCubit>().request(),
                      child: state.isChecking
                          ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                          : const Text('Enable Precise Location'),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void _showAccessProblemDialog(BuildContext context, LocationAccess access) {
    final message = switch (access) {
      LocationAccess.serviceDisabled => 'Location services are turned off on this device. Enable them to continue.',
      LocationAccess.denied => 'Location permission was denied. Grant permission to continue.',
      LocationAccess.deniedForever =>
        'Location permission is permanently denied. Enable it from Settings to continue.',
      LocationAccess.impreciseOnly =>
        'Precise location is disabled. Enable "Precise Location" for this app in Settings.',
      LocationAccess.preciseGranted => '',
    };
    if (message.isEmpty) return;

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Precise Location Needed'),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Navigator.of(dialogContext).pop(), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              context.read<LocationAccessCubit>().openSettings();
            },
            child: const Text('Go to Settings'),
          ),
        ],
      ),
    );
  }
}
```

**Verification:**

```bash
flutter analyze lib/features/attendance/
# Expected: No issues found!
```

**Commit:**

```bash
git add lib/features/attendance/presentation/pages/onboarding_location_page.dart
git commit -m "feat(attendance): add OnboardingLocationPage with Settings/Cancel alert"
```

---

### Task 22: AttendancePage

**Layer:** Presentation

**Files:**
- Create: `lib/features/attendance/presentation/pages/attendance_page.dart`

**Implementation:**

```dart
// lib/features/attendance/presentation/pages/attendance_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/injection.dart';
import '../bloc/attendance_block_reason.dart';
import '../bloc/attendance_bloc.dart';
import '../bloc/attendance_event.dart';
import '../bloc/attendance_state.dart';
import '../widgets/distance_ring.dart';
import '../widgets/edit_office_location_dialog.dart';
import '../widgets/map_preview.dart';
import '../widgets/mark_attendance_card.dart';
import '../widgets/range_status_badge.dart';

class AttendancePage extends StatelessWidget {
  const AttendancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<AttendanceBloc>(),
      child: const _AttendanceView(),
    );
  }
}

class _AttendanceView extends StatelessWidget {
  const _AttendanceView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Attendance')),
      body: BlocConsumer<AttendanceBloc, AttendanceState>(
        listener: (context, state) {
          if (state.officeLocationError != null) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(content: Text(state.officeLocationError!)));
          }
        },
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          final bloc = context.read<AttendanceBloc>();

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'STEP 1: OFFICE CONTEXT',
                            style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.5),
                          ),
                          Icon(Icons.circle, size: 10, color: state.officeLocation != null ? Colors.green : Colors.blue),
                        ],
                      ),
                      const SizedBox(height: 12),
                      MapPreview(latitude: state.officeLocation?.latitude, longitude: state.officeLocation?.longitude),
                      const SizedBox(height: 12),
                      const Text(
                        'To mark your attendance, ensure your current office location is correctly identified.',
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: state.isSavingOfficeLocation
                              ? null
                              : () => _handleOfficeLocationTap(context, bloc, state),
                          icon: Icon(state.officeLocation == null ? Icons.add : Icons.edit),
                          label: Text(state.officeLocation == null ? 'Set Office Location' : 'Edit Office Location'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: DistanceRing(
                  distanceMeters: state.distanceMeters,
                  inRange: state.blockReason == AttendanceBlockReason.none ||
                      state.blockReason == AttendanceBlockReason.alreadyMarked,
                ),
              ),
              const SizedBox(height: 16),
              RangeStatusBadge(reason: state.blockReason),
              const SizedBox(height: 24),
              MarkAttendanceCard(
                canMark: state.canMarkAttendance,
                isMarking: state.isMarking,
                alreadyMarked: state.todayRecord != null,
                errorMessage: state.markAttendanceError,
                onPressed: () => bloc.add(const AttendanceEvent.markAttendanceRequested()),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _handleOfficeLocationTap(BuildContext context, AttendanceBloc bloc, AttendanceState state) async {
    if (state.officeLocation == null) {
      bloc.add(const AttendanceEvent.setOfficeLocationRequested());
      return;
    }
    final password = await showDialog<String>(context: context, builder: (_) => const EditOfficeLocationDialog());
    if (password != null) {
      bloc.add(AttendanceEvent.editOfficeLocationRequested(password));
    }
  }
}
```

**Verification:**

```bash
flutter analyze
# Expected: No issues found! (whole project, since router/main.dart from
# Task 15 now resolve real imports)
```

**Commit:**

```bash
git add lib/features/attendance/presentation/pages/attendance_page.dart
git commit -m "feat(attendance): add AttendancePage matching the reference screenshot"
```

---

## Phase 4: Platform Configuration

### Task 23: Android/iOS location permission config

**Layer:** Integration

**Files:**
- Modify: `android/app/src/main/AndroidManifest.xml`
- Modify: `ios/Runner/Info.plist`

**Implementation:**

Add inside the `<manifest>` element in `android/app/src/main/AndroidManifest.xml`, above
the `<application>` tag:

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
```

Add inside the top-level `<dict>` in `ios/Runner/Info.plist`:

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Geo Attendance uses your precise location to verify you are at the office when setting the office location or marking attendance.</string>
```

Background/always-location isn't requested — the app only reads location while the
Attendance screen is open (when-in-use), matching the brainstorm's decision to drop
background geofence monitoring from scope.

**Verification:**

```bash
grep -q "ACCESS_FINE_LOCATION" android/app/src/main/AndroidManifest.xml && echo "Android OK"
grep -q "NSLocationWhenInUseUsageDescription" ios/Runner/Info.plist && echo "iOS OK"
```

**Commit:**

```bash
git add android/app/src/main/AndroidManifest.xml ios/Runner/Info.plist
git commit -m "chore(attendance): add location permission declarations for Android and iOS"
```

---

## Phase 5: Testing

### Task 24: Repository/DataSource tests (Priority 1)

**Layer:** Test (Priority 1)

**Addendum (from Task 11 code review):** `CacheException` (`core/errors/exceptions.dart`)
is never actually thrown anywhere — Task 10's datasources let raw Drift/SQLite exceptions
propagate unwrapped, so the `on CacheException catch` clauses in
`OfficeLocationRepositoryImpl`/`AttendanceRepositoryImpl` are currently dead code, and a
real cache failure (disk full, I/O error) would propagate uncaught past the `Either`
boundary instead of surfacing as `Failure.cache`. Before or while writing this task's
tests, close the gap: have `OfficeLocationLocalDataSourceImpl`/`AttendanceLocalDataSourceImpl`
(Task 10, already committed) catch Drift/SQLite exceptions and rethrow as `CacheException`,
then add a test case that forces a storage failure (e.g. closing the in-memory DB before
calling a method, or a similar induced-failure technique) and asserts the repository
returns `Left(CacheFailure)` rather than throwing. Without this, the `Failure.cache` path
stays unreachable and untested.

**Files:**
- Create: `test/features/attendance/data/repositories/office_location_repository_impl_test.dart`
- Create: `test/features/attendance/data/repositories/attendance_repository_impl_test.dart`

**Implementation:**

```dart
// test/features/attendance/data/repositories/office_location_repository_impl_test.dart
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geo_attendance/core/database/app_database.dart';
import 'package:geo_attendance/features/attendance/data/datasources/office_location_local_datasource.dart';
import 'package:geo_attendance/features/attendance/data/repositories/office_location_repository_impl.dart';
import 'package:geo_attendance/features/attendance/domain/entities/office_location.dart';

void main() {
  late AppDatabase db;
  late OfficeLocationRepositoryImpl repository;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repository = OfficeLocationRepositoryImpl(OfficeLocationLocalDataSourceImpl(db));
  });

  tearDown(() => db.close());

  test('getOfficeLocation returns null when nothing has been saved', () async {
    final result = await repository.getOfficeLocation();
    expect(result.getRight().toNullable(), isNull);
  });

  test('saveOfficeLocation persists and getOfficeLocation returns it', () async {
    final location = OfficeLocation(latitude: 40.7128, longitude: -74.0060, setAt: DateTime(2026, 1, 1));

    await repository.saveOfficeLocation(location);
    final result = await repository.getOfficeLocation();

    final saved = result.getRight().toNullable();
    expect(saved?.latitude, 40.7128);
    expect(saved?.longitude, -74.0060);
  });

  test('saveOfficeLocation overwrites the existing single row on edit', () async {
    await repository.saveOfficeLocation(OfficeLocation(latitude: 1, longitude: 1, setAt: DateTime(2026, 1, 1)));
    await repository.saveOfficeLocation(OfficeLocation(latitude: 2, longitude: 2, setAt: DateTime(2026, 1, 2)));

    final result = await repository.getOfficeLocation();
    final saved = result.getRight().toNullable();
    expect(saved?.latitude, 2);
    expect(saved?.longitude, 2);
  });
}
```

```dart
// test/features/attendance/data/repositories/attendance_repository_impl_test.dart
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geo_attendance/core/database/app_database.dart';
import 'package:geo_attendance/features/attendance/data/datasources/attendance_local_datasource.dart';
import 'package:geo_attendance/features/attendance/data/repositories/attendance_repository_impl.dart';
import 'package:geo_attendance/features/attendance/domain/entities/attendance_record.dart';

void main() {
  late AppDatabase db;
  late AttendanceRepositoryImpl repository;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repository = AttendanceRepositoryImpl(AttendanceLocalDataSourceImpl(db));
  });

  tearDown(() => db.close());

  test('getTodayRecord returns null when nothing has been marked', () async {
    final result = await repository.getTodayRecord();
    expect(result.getRight().toNullable(), isNull);
  });

  test('markAttendance persists a record retrievable via getTodayRecord', () async {
    final record = AttendanceRecord(
      id: 'test-1',
      checkedInAt: DateTime.now(),
      latitude: 1,
      longitude: 1,
      distanceMeters: 10,
    );

    await repository.markAttendance(record);
    final result = await repository.getTodayRecord();

    expect(result.getRight().toNullable()?.id, 'test-1');
  });

  test('getTodayRecord ignores records from a previous day', () async {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    await repository.markAttendance(AttendanceRecord(
      id: 'yesterday',
      checkedInAt: yesterday,
      latitude: 1,
      longitude: 1,
      distanceMeters: 10,
    ));

    final result = await repository.getTodayRecord();
    expect(result.getRight().toNullable(), isNull);
  });
}
```

**Verification:**

```bash
flutter test test/features/attendance/data/
# Expected: All tests passed!
```

**Commit:**

```bash
git add test/features/attendance/data/
git commit -m "test(attendance): add repository tests against an in-memory Drift database"
```

---

### Task 25: Permission-mapping pure function test

**Layer:** Test (Priority 1)

**Files:**
- Create: `test/features/attendance/data/datasources/geolocator_location_datasource_test.dart`

**Implementation:**

```dart
// test/features/attendance/data/datasources/geolocator_location_datasource_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geo_attendance/features/attendance/data/datasources/geolocator_location_datasource.dart';
import 'package:geo_attendance/features/attendance/domain/entities/location_access.dart';

void main() {
  test('maps service disabled to serviceDisabled regardless of permission', () {
    final result = mapToLocationAccess(
      serviceEnabled: false,
      permission: LocationPermission.always,
      accuracyStatus: LocationAccuracyStatus.precise,
    );
    expect(result, LocationAccess.serviceDisabled);
  });

  test('maps denied permission to denied', () {
    final result = mapToLocationAccess(
      serviceEnabled: true,
      permission: LocationPermission.denied,
      accuracyStatus: LocationAccuracyStatus.precise,
    );
    expect(result, LocationAccess.denied);
  });

  test('maps deniedForever permission to deniedForever', () {
    final result = mapToLocationAccess(
      serviceEnabled: true,
      permission: LocationPermission.deniedForever,
      accuracyStatus: LocationAccuracyStatus.precise,
    );
    expect(result, LocationAccess.deniedForever);
  });

  test('maps granted permission with precise accuracy to preciseGranted', () {
    final result = mapToLocationAccess(
      serviceEnabled: true,
      permission: LocationPermission.whileInUse,
      accuracyStatus: LocationAccuracyStatus.precise,
    );
    expect(result, LocationAccess.preciseGranted);
  });

  test('maps granted permission with reduced accuracy to impreciseOnly', () {
    final result = mapToLocationAccess(
      serviceEnabled: true,
      permission: LocationPermission.always,
      accuracyStatus: LocationAccuracyStatus.reduced,
    );
    expect(result, LocationAccess.impreciseOnly);
  });
}
```

**Verification:**

```bash
flutter test test/features/attendance/data/datasources/
# Expected: All tests passed!
```

**Commit:**

```bash
git add test/features/attendance/data/datasources/
git commit -m "test(attendance): add permission-mapping pure function tests"
```

---

### Task 26: LocationAccessCubit tests (Priority 2)

**Layer:** Test (Priority 2)

**Files:**
- Create: `test/features/attendance/presentation/cubit/location_access_cubit_test.dart`

**Implementation:**

```dart
// test/features/attendance/presentation/cubit/location_access_cubit_test.dart
import 'package:bloc_test/bloc_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:geo_attendance/features/attendance/domain/entities/location_access.dart';
import 'package:geo_attendance/features/attendance/domain/repositories/location_repository.dart';
import 'package:geo_attendance/features/attendance/domain/usecases/check_location_access.dart';
import 'package:geo_attendance/features/attendance/domain/usecases/request_location_access.dart';
import 'package:geo_attendance/features/attendance/presentation/cubit/location_access_cubit.dart';
import 'package:geo_attendance/features/attendance/presentation/cubit/location_access_state.dart';

class MockLocationRepository extends Mock implements LocationRepository {}

void main() {
  late MockLocationRepository repository;
  late CheckLocationAccess checkLocationAccess;
  late RequestLocationAccess requestLocationAccess;

  setUp(() {
    repository = MockLocationRepository();
    checkLocationAccess = CheckLocationAccess(repository);
    requestLocationAccess = RequestLocationAccess(repository);
  });

  blocTest<LocationAccessCubit, LocationAccessState>(
    'emits preciseGranted after a successful check',
    setUp: () {
      when(() => repository.checkAccess()).thenAnswer((_) async => const Right(LocationAccess.preciseGranted));
    },
    build: () => LocationAccessCubit(checkLocationAccess, requestLocationAccess, repository),
    wait: const Duration(milliseconds: 10),
    verify: (cubit) {
      expect(cubit.state.access, LocationAccess.preciseGranted);
      expect(cubit.state.isChecking, isFalse);
    },
  );

  blocTest<LocationAccessCubit, LocationAccessState>(
    'request() bumps attempt even when the outcome is unchanged, so the UI re-reacts',
    setUp: () {
      when(() => repository.checkAccess()).thenAnswer((_) async => const Right(LocationAccess.denied));
      when(() => repository.requestAccess()).thenAnswer((_) async => const Right(LocationAccess.denied));
    },
    build: () => LocationAccessCubit(checkLocationAccess, requestLocationAccess, repository),
    wait: const Duration(milliseconds: 10),
    act: (cubit) => cubit.request(),
    wait: const Duration(milliseconds: 20),
    verify: (cubit) {
      expect(cubit.state.access, LocationAccess.denied);
      expect(cubit.state.attempt, 2);
    },
  );
}
```

Note: `blocTest`'s `wait` parameter is used twice above for readability — if the test
runner rejects duplicate named parameters, merge them into a single `wait:` at the end
(the constructor-call check phase and the post-`act` settle both need time, so combine
into one sufficiently long duration, e.g. `const Duration(milliseconds: 30)`, if needed).
Run and adjust timing if the emitted sequence doesn't line up exactly.

**Verification:**

```bash
flutter test test/features/attendance/presentation/cubit/
# Expected: All tests passed! (adjust wait/skip timing if needed — see note above)
```

**Commit:**

```bash
git add test/features/attendance/presentation/cubit/
git commit -m "test(attendance): add LocationAccessCubit tests"
```

---

### Task 27: AttendanceBloc tests (Priority 2 — highest value)

**Layer:** Test (Priority 2)

**Files:**
- Create: `test/features/attendance/presentation/bloc/attendance_bloc_test.dart`

**Implementation:**

```dart
// test/features/attendance/presentation/bloc/attendance_bloc_test.dart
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
      AttendanceEvent.positionUpdated(LocationFix(latitude: 1, longitude: 1, accuracyMeters: 5, timestamp: DateTime(2026, 1, 1))),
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
      AttendanceEvent.positionUpdated(LocationFix(latitude: 0.0001, longitude: 0.0001, accuracyMeters: 5, timestamp: DateTime(2026, 1, 1))),
    ),
    verify: (bloc) => expect(bloc.state.blockReason, AttendanceBlockReason.outsideWindow),
  );

  blocTest<AttendanceBloc, AttendanceState>(
    'allows marking attendance when in range, within window, and not already marked',
    build: buildBloc,
    wait: const Duration(milliseconds: 10),
    act: (bloc) => bloc.add(
      AttendanceEvent.positionUpdated(LocationFix(latitude: 0.0001, longitude: 0.0001, accuracyMeters: 5, timestamp: DateTime(2026, 1, 1))),
    ),
    verify: (bloc) {
      expect(bloc.state.blockReason, AttendanceBlockReason.none);
      expect(bloc.state.canMarkAttendance, isTrue);
    },
  );

  blocTest<AttendanceBloc, AttendanceState>(
    'blocks with alreadyMarked once a today record exists',
    setUp: () => when(() => getTodayAttendance(const NoParams())).thenAnswer(
      (_) async => Right(AttendanceRecord(id: 'x', checkedInAt: DateTime(2026, 1, 1, 9, 5), latitude: 0, longitude: 0, distanceMeters: 5)),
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
    wait: const Duration(milliseconds: 10),
    act: (bloc) async {
      bloc.add(AttendanceEvent.positionUpdated(LocationFix(latitude: 9, longitude: 9, accuracyMeters: 5, timestamp: DateTime(2026, 1, 2))));
      await Future<void>.delayed(const Duration(milliseconds: 10));
      bloc.add(const AttendanceEvent.editOfficeLocationRequested('right'));
    },
    wait: const Duration(milliseconds: 20),
    verify: (bloc) => expect(bloc.state.officeLocation?.latitude, 9),
  );
}
```

Timing values (`wait`) may need minor adjustment once actually run — this exercises real
async sequencing that's hard to guarantee exactly without executing it. Verification will
catch any mismatch; tighten/loosen `wait` durations rather than changing the assertions.

**Verification:**

```bash
flutter test test/features/attendance/presentation/bloc/
# Expected: All tests passed! (adjust wait timing if a test flakes)
```

**Commit:**

```bash
git add test/features/attendance/presentation/bloc/
git commit -m "test(attendance): add AttendanceBloc tests covering all block reasons and the edit-password flow"
```

---

### Task 28: MarkAttendanceCard widget test + real widget_test.dart

**Layer:** Test (Priority 3)

**Files:**
- Create: `test/features/attendance/presentation/widgets/mark_attendance_card_test.dart`
- Modify: `test/widget_test.dart` (replaces the Task 1 placeholder)

**Implementation:**

```dart
// test/features/attendance/presentation/widgets/mark_attendance_card_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geo_attendance/features/attendance/presentation/widgets/mark_attendance_card.dart';

void main() {
  testWidgets('shows Mark Attendance and is disabled when canMark is false', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: MarkAttendanceCard(
          canMark: false,
          isMarking: false,
          alreadyMarked: false,
          errorMessage: null,
          onPressed: () {},
        ),
      ),
    ));

    expect(find.text('Mark Attendance'), findsOneWidget);
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
  });

  testWidgets('is enabled and tappable when canMark is true', (tester) async {
    var tapped = false;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: MarkAttendanceCard(
          canMark: true,
          isMarking: false,
          alreadyMarked: false,
          errorMessage: null,
          onPressed: () => tapped = true,
        ),
      ),
    ));

    await tester.tap(find.byType(FilledButton));
    expect(tapped, isTrue);
  });

  testWidgets('shows Checked In state once already marked', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: MarkAttendanceCard(
          canMark: false,
          isMarking: false,
          alreadyMarked: true,
          errorMessage: null,
          onPressed: () {},
        ),
      ),
    ));

    expect(find.text('Checked In'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
  });
}
```

```dart
// test/widget_test.dart (full replacement of the Task 1 placeholder)
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geo_attendance/features/attendance/presentation/widgets/range_status_badge.dart';
import 'package:geo_attendance/features/attendance/presentation/bloc/attendance_block_reason.dart';

void main() {
  testWidgets('RangeStatusBadge shows OUT OF RANGE copy for outOfRange', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: RangeStatusBadge(reason: AttendanceBlockReason.outOfRange)),
    ));

    expect(find.text('OUT OF RANGE'), findsOneWidget);
    expect(
      find.text('Move within 50 meters of the designated office location to enable check-in.'),
      findsOneWidget,
    );
  });

  testWidgets('RangeStatusBadge shows IN RANGE copy when none', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: RangeStatusBadge(reason: AttendanceBlockReason.none)),
    ));

    expect(find.text('IN RANGE'), findsOneWidget);
  });
}
```

**Verification:**

```bash
flutter test
# Expected: All tests passed!
```

**Commit:**

```bash
git add test/features/attendance/presentation/widgets/ test/widget_test.dart
git commit -m "test(attendance): add MarkAttendanceCard and RangeStatusBadge widget tests"
```

---

## Phase 6: Integration

### Task 29: Final full verification

**Layer:** Integration

**Files:** None (verification-only checkpoint)

**Implementation:**

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```

Manually smoke-test on a device/simulator per the design doc's acceptance criteria:
first-launch onboarding gate, denying then granting precise location, Set Office
Location, backgrounding/foregrounding to re-check permission, Edit Office Location with
wrong then correct password, walking (or mocking location) in/out of the 50m radius, and
Mark Attendance inside vs. outside the 09:00–10:30 window.

**Verification:**

```bash
flutter analyze
# Expected: No issues found!
flutter test
# Expected: All tests passed!
```

**Commit:**

```bash
git add -A
git commit -m "chore(attendance): final verification pass"
```

