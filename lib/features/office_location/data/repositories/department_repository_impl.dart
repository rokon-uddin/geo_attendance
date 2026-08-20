import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/department.dart';
import '../../domain/repositories/department_repository.dart';
import '../datasources/department_local_datasource.dart';
import '../models/department_model.dart';

@Injectable(as: DepartmentRepository)
class DepartmentRepositoryImpl implements DepartmentRepository {
  final DepartmentLocalDataSource _localDataSource;

  DepartmentRepositoryImpl(this._localDataSource);

  @override
  Future<Either<Failure, List<Department>>> getDepartments() async {
    try {
      final models = await _localDataSource.getDepartments();
      return Right(models.map((m) => m.toEntity()).toList());
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message));
    }
  }

  @override
  Future<Either<Failure, Department>> getDepartmentById(String id) async {
    try {
      final model = await _localDataSource.getDepartmentById(id);
      return Right(model.toEntity());
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message));
    }
  }

  @override
  Future<Either<Failure, Department>> createDepartment(Department department) async {
    try {
      final model = await _localDataSource.createDepartment(DepartmentModel.fromEntity(department));
      return Right(model.toEntity());
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message));
    }
  }

  @override
  Future<Either<Failure, Department>> updateDepartment(Department department) async {
    try {
      final model = await _localDataSource.updateDepartment(DepartmentModel.fromEntity(department));
      return Right(model.toEntity());
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteDepartment(String id) async {
    try {
      await _localDataSource.deleteDepartment(id);
      return const Right(unit);
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message));
    }
  }
}
