import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/database/app_database.dart';
import '../models/attendance_record_model.dart';

abstract class AttendanceLocalDataSource {
  Future<AttendanceRecordModel?> getTodayRecord();
  Future<AttendanceRecordModel> markAttendance(AttendanceRecordModel record);
}

@Injectable(as: AttendanceLocalDataSource)
class AttendanceLocalDataSourceImpl implements AttendanceLocalDataSource {
  final AppDatabase _db;
  AttendanceLocalDataSourceImpl(this._db);

  @override
  Future<AttendanceRecordModel?> getTodayRecord() async {
    final now = DateTime.now();
    final startOfDay = DateTime(now.year, now.month, now.day);
    final startOfNextDay = startOfDay.add(const Duration(days: 1));

    final row = await (_db.select(_db.attendanceRecords)
          ..where((t) =>
              t.checkedInAt.isBiggerOrEqualValue(startOfDay) &
              t.checkedInAt.isSmallerThanValue(startOfNextDay))
          ..orderBy([(t) => OrderingTerm.desc(t.checkedInAt)])
          ..limit(1))
        .getSingleOrNull();
    if (row == null) return null;
    return _rowToModel(row);
  }

  /// Wraps the "check for an existing today record, then insert" sequence in
  /// a single Drift transaction so the check-and-write is atomic. Without
  /// this, two concurrent calls could both pass the "no record yet" check
  /// before either write lands, producing two records for the same day (see
  /// Task 6 code review addendum). The date-range check is duplicated here
  /// inline — rather than calling [getTodayRecord] — so it definitely runs
  /// against the transaction's connection rather than a separate one.
  @override
  Future<AttendanceRecordModel> markAttendance(AttendanceRecordModel record) async {
    return _db.transaction(() async {
      final now = DateTime.now();
      final startOfDay = DateTime(now.year, now.month, now.day);
      final startOfNextDay = startOfDay.add(const Duration(days: 1));

      final existing = await (_db.select(_db.attendanceRecords)
            ..where((t) =>
                t.checkedInAt.isBiggerOrEqualValue(startOfDay) &
                t.checkedInAt.isSmallerThanValue(startOfNextDay))
            ..orderBy([(t) => OrderingTerm.desc(t.checkedInAt)])
            ..limit(1))
          .getSingleOrNull();

      if (existing != null) {
        throw StateError('Attendance already marked today.');
      }

      await _db.into(_db.attendanceRecords).insert(AttendanceRecordsCompanion.insert(
        id: record.id,
        checkedInAt: record.checkedInAt,
        latitude: record.latitude,
        longitude: record.longitude,
        distanceMeters: record.distanceMeters,
      ));
      return record;
    });
  }

  AttendanceRecordModel _rowToModel(AttendanceRecordRow row) => AttendanceRecordModel(
    id: row.id,
    checkedInAt: row.checkedInAt,
    latitude: row.latitude,
    longitude: row.longitude,
    distanceMeters: row.distanceMeters,
  );
}
