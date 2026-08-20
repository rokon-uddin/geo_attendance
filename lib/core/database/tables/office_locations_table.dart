import 'package:drift/drift.dart';
import 'departments_table.dart';

@DataClassName('OfficeLocationRow')
class OfficeLocations extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get departmentId => text().references(Departments, #id)();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  RealColumn get radiusMeters => real()();
  TextColumn get address => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
