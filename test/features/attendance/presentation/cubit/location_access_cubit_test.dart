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
    act: (cubit) async {
      await Future<void>.delayed(const Duration(milliseconds: 10));
      await cubit.request();
    },
    wait: const Duration(milliseconds: 30),
    verify: (cubit) {
      expect(cubit.state.access, LocationAccess.denied);
      expect(cubit.state.attempt, 2);
    },
  );
}
