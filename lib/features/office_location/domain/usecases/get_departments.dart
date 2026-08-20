import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/department.dart';
import '../repositories/department_repository.dart';

@injectable
class GetDepartments implements UseCase<List<Department>, NoParams> {
  final DepartmentRepository _repository;
  GetDepartments(this._repository);

  @override
  Future<Either<Failure, List<Department>>> call(NoParams params) {
    return _repository.getDepartments();
  }
}
