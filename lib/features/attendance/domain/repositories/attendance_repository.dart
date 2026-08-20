import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../entities/attendance_record.dart';

abstract class AttendanceRepository {
  Future<Either<Failure, AttendanceRecord?>> getTodayRecord();
  Future<Either<Failure, AttendanceRecord>> markAttendance(AttendanceRecord record);
}
