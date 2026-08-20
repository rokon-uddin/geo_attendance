import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/extensions.dart';
import '../../domain/entities/office_location.dart';
import '../../domain/entities/office_location_with_department.dart';
import '../../domain/repositories/office_location_repository.dart';
import '../datasources/office_location_local_datasource.dart';
import '../models/office_location_model.dart';

@Injectable(as: OfficeLocationRepository)
class OfficeLocationRepositoryImpl implements OfficeLocationRepository {
  final OfficeLocationLocalDataSource _localDataSource;

  OfficeLocationRepositoryImpl(this._localDataSource);

  @override
  Future<Either<Failure, List<OfficeLocation>>> getOfficeLocations() async {
    try {
      final models = await _localDataSource.getOfficeLocations();
      return Right(models.map((m) => m.toEntity()).toList());
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message));
    }
  }

  @override
  Future<Either<Failure, List<OfficeLocationWithDepartment>>> getOfficeLocationsWithDepartment() async {
    try {
      final pairs = await _localDataSource.getOfficeLocationsWithDepartment();
      return Right(pairs
          .map((p) => OfficeLocationWithDepartment(
                officeLocation: p.$1.toEntity(),
                department: p.$2.toEntity(),
              ))
          .toList());
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message));
    }
  }

  @override
  Future<Either<Failure, List<OfficeLocation>>> getOfficeLocationsByDepartment(
      String departmentId) async {
    try {
      final models = await _localDataSource.getOfficeLocationsByDepartment(departmentId);
      return Right(models.map((m) => m.toEntity()).toList());
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message));
    }
  }

  @override
  Future<Either<Failure, OfficeLocation>> createOfficeLocation(OfficeLocation officeLocation) async {
    try {
      final model =
          await _localDataSource.createOfficeLocation(OfficeLocationModel.fromEntity(officeLocation));
      return Right(model.toEntity());
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message));
    }
  }

  @override
  Future<Either<Failure, OfficeLocation>> updateOfficeLocation(OfficeLocation officeLocation) async {
    try {
      final model =
          await _localDataSource.updateOfficeLocation(OfficeLocationModel.fromEntity(officeLocation));
      return Right(model.toEntity());
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteOfficeLocation(String id) async {
    try {
      await _localDataSource.deleteOfficeLocation(id);
      return const Right(unit);
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message));
    }
  }

  @override
  Future<Either<Failure, OfficeLocation?>> findContainingLocation({
    required double latitude,
    required double longitude,
  }) async {
    try {
      final models = await _localDataSource.getOfficeLocations();
      final point = (latitude: latitude, longitude: longitude);

      OfficeLocation? closestMatch;
      double closestDistance = double.infinity;

      for (final model in models) {
        if (!model.isActive) continue;
        final center = (latitude: model.latitude, longitude: model.longitude);
        final distance = point.distanceTo(center);
        if (distance <= model.radiusMeters && distance < closestDistance) {
          closestDistance = distance;
          closestMatch = model.toEntity();
        }
      }

      return Right(closestMatch);
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message));
    }
  }
}
