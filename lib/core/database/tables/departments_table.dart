import 'package:drift/drift.dart';

@DataClassName('DepartmentRow')
class Departments extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get code => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
