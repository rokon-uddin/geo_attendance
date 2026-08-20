import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/attendance_record.dart';
import '../../domain/repositories/attendance_repository.dart';
import '../datasources/attendance_local_datasource.dart';
import '../models/attendance_record_model.dart';

@Injectable(as: AttendanceRepository)
class AttendanceRepositoryImpl implements AttendanceRepository {
  final AttendanceLocalDataSource _localDataSource;
  AttendanceRepositoryImpl(this._localDataSource);

  @override
  Future<Either<Failure, AttendanceRecord?>> getTodayRecord() async {
    try {
      final model = await _localDataSource.getTodayRecord();
      return Right(model?.toEntity());
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message));
    }
  }

  @override
  Future<Either<Failure, AttendanceRecord>> markAttendance(AttendanceRecord record) async {
    try {
      final model = await _localDataSource.markAttendance(AttendanceRecordModel.fromEntity(record));
      return Right(model.toEntity());
    } on CacheException catch (e) {
      return Left(Failure.cache(message: e.message));
    } on StateError catch (e) {
      // Thrown by AttendanceLocalDataSourceImpl's transaction when it finds a
      // same-day record already exists — a real race (double-tap racing ahead
      // of the bloc's isMarking guard), not a storage failure.
      return Left(Failure.validation(message: e.message));
    }
  }
}
