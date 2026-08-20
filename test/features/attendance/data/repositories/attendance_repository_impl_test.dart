import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geo_attendance/core/database/app_database.dart';
import 'package:geo_attendance/core/errors/failures.dart';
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
    await repository.markAttendance(
      AttendanceRecord(id: 'yesterday', checkedInAt: yesterday, latitude: 1, longitude: 1, distanceMeters: 10),
    );

    final result = await repository.getTodayRecord();
    expect(result.getRight().toNullable(), isNull);
  });

  test('markAttendance rejects a same-day double-write as Left(ValidationFailure)', () async {
    final record = AttendanceRecord(
      id: 'first',
      checkedInAt: DateTime.now(),
      latitude: 1,
      longitude: 1,
      distanceMeters: 10,
    );
    await repository.markAttendance(record);

    final result = await repository.markAttendance(
      record.copyWith(id: 'second'),
    );

    expect(result.isLeft(), isTrue);
    expect(result.getLeft().toNullable(), isA<ValidationFailure>());
  });

  test('getTodayRecord returns Left(CacheFailure) when the underlying table is gone', () async {
    // Forces a genuine SqliteException so the datasource's CacheException-wrapping
    // and this repository's on-CacheException mapping both get exercised — closing
    // an in-memory NativeDatabase doesn't itself make subsequent queries throw.
    await db.customStatement('DROP TABLE attendance_records');

    final result = await repository.getTodayRecord();

    expect(result.isLeft(), isTrue);
    expect(result.getLeft().toNullable(), isA<CacheFailure>());
  });
}
