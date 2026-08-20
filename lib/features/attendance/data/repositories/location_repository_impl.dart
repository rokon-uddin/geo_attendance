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
    } on Exception catch (e) {
      return Left(Failure.location(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, LocationAccess>> requestAccess() async {
    try {
      return Right(await _dataSource.requestAccess());
    } on Exception catch (e) {
      return Left(Failure.location(message: e.toString()));
    }
  }

  @override
  Stream<Either<Failure, LocationFix>> watchPosition() {
    return _dataSource.watchPosition().transform(
      StreamTransformer<LocationFix, Either<Failure, LocationFix>>.fromHandlers(
        handleData: (fix, sink) => sink.add(Right(fix)),
        handleError: (error, stackTrace, sink) {
          // Only route Exceptions (e.g. LocationServiceDisabledException mid-stream)
          // through the Either boundary — a genuine Error (bug) should still
          // propagate as a stream error rather than being silently reported as
          // a location failure.
          if (error is Exception) {
            sink.add(Left(Failure.location(message: error.toString())));
          } else {
            sink.addError(error, stackTrace);
          }
        },
      ),
    );
  }

  @override
  Future<void> openAppSettings() => _dataSource.openAppSettings();
}
