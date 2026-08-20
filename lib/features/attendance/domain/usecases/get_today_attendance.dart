import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/attendance_record.dart';
import '../repositories/attendance_repository.dart';

@injectable
class GetTodayAttendance implements UseCase<AttendanceRecord?, NoParams> {
  final AttendanceRepository _repository;
  GetTodayAttendance(this._repository);

  @override
  Future<Either<Failure, AttendanceRecord?>> call(NoParams params) => _repository.getTodayRecord();
}
