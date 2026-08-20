import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geo_attendance/core/database/app_database.dart';
import 'package:geo_attendance/core/errors/failures.dart';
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

  test('getOfficeLocation returns Left(CacheFailure) when the underlying table is gone', () async {
    // Forces a genuine SqliteException so the datasource's CacheException-wrapping
    // and this repository's on-CacheException mapping both get exercised — closing
    // an in-memory NativeDatabase doesn't itself make subsequent queries throw.
    await db.customStatement('DROP TABLE office_locations');

    final result = await repository.getOfficeLocation();

    expect(result.isLeft(), isTrue);
    expect(result.getLeft().toNullable(), isA<CacheFailure>());
  });
}
