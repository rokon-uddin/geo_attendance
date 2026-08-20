import 'package:drift/drift.dart';

/// Singleton config table — always exactly one row (id fixed at 1 by the
/// datasource), enforced via upsert rather than a DB-level constraint.
@DataClassName('OfficeLocationRow')
class OfficeLocations extends Table {
  IntColumn get id => integer()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  DateTimeColumn get setAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
