import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/location_access.dart';
import '../repositories/location_repository.dart';

@injectable
class CheckLocationAccess implements UseCase<LocationAccess, NoParams> {
  final LocationRepository _repository;
  CheckLocationAccess(this._repository);

  @override
  Future<Either<Failure, LocationAccess>> call(NoParams params) => _repository.checkAccess();
}
