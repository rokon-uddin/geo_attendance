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
