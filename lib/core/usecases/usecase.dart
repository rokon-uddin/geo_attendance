import 'package:fpdart/fpdart.dart';
import '../errors/failures.dart';

abstract class UseCase<R, Params> {
  Future<Either<Failure, R>> call(Params params);
}

class NoParams {
  const NoParams();
}
