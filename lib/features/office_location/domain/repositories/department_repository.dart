import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../entities/department.dart';

abstract class DepartmentRepository {
  Future<Either<Failure, List<Department>>> getDepartments();
  Future<Either<Failure, Department>> getDepartmentById(String id);
  Future<Either<Failure, Department>> createDepartment(Department department);
  Future<Either<Failure, Department>> updateDepartment(Department department);
  Future<Either<Failure, Unit>> deleteDepartment(String id);
}
