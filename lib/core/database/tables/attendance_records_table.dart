import 'package:drift/drift.dart';

@DataClassName('AttendanceRecordRow')
class AttendanceRecords extends Table {
  TextColumn get id => text()();
  DateTimeColumn get checkedInAt => dateTime()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  RealColumn get distanceMeters => real()();

  @override
  Set<Column> get primaryKey => {id};
}
