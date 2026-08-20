import 'dart:async';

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
