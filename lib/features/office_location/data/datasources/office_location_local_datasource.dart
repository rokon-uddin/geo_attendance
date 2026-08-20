import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/database/app_database.dart';
import '../models/department_model.dart';
import '../models/office_location_model.dart';

abstract class OfficeLocationLocalDataSource {
  Future<List<OfficeLocationModel>> getOfficeLocations();
  Future<List<(OfficeLocationModel, DepartmentModel)>> getOfficeLocationsWithDepartment();
  Future<List<OfficeLocationModel>> getOfficeLocationsByDepartment(String departmentId);
  Future<OfficeLocationModel> createOfficeLocation(OfficeLocationModel officeLocation);
  Future<OfficeLocationModel> updateOfficeLocation(OfficeLocationModel officeLocation);
  Future<void> deleteOfficeLocation(String id);
}

@Injectable(as: OfficeLocationLocalDataSource)
class OfficeLocationLocalDataSourceImpl implements OfficeLocationLocalDataSource {
  final AppDatabase _db;

  OfficeLocationLocalDataSourceImpl(this._db);

  @override
  Future<List<OfficeLocationModel>> getOfficeLocations() async {
    final results = await (_db.select(_db.officeLocations)
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .get();
    return results.map(_rowToModel).toList();
  }

  @override
  Future<List<(OfficeLocationModel, DepartmentModel)>> getOfficeLocationsWithDepartment() async {
    final query = _db.select(_db.officeLocations).join([
      innerJoin(_db.departments, _db.departments.id.equalsExp(_db.officeLocations.departmentId)),
    ]);
    query.orderBy([OrderingTerm.asc(_db.officeLocations.name)]);

    final results = await query.get();
    return results.map((row) {
      final location = row.readTable(_db.officeLocations);
      final department = row.readTable(_db.departments);
      return (
        _rowToModel(location),
        DepartmentModel(id: department.id, name: department.name, code: department.code),
      );
    }).toList();
  }

  @override
  Future<List<OfficeLocationModel>> getOfficeLocationsByDepartment(String departmentId) async {
    final results = await (_db.select(_db.officeLocations)
          ..where((t) => t.departmentId.equals(departmentId))
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .get();
    return results.map(_rowToModel).toList();
  }

  @override
  Future<OfficeLocationModel> createOfficeLocation(OfficeLocationModel officeLocation) async {
    await _db.into(_db.officeLocations).insert(OfficeLocationsCompanion.insert(
      id: officeLocation.id,
      name: officeLocation.name,
      departmentId: officeLocation.departmentId,
      latitude: officeLocation.latitude,
      longitude: officeLocation.longitude,
      radiusMeters: officeLocation.radiusMeters,
      address: Value(officeLocation.address),
      isActive: Value(officeLocation.isActive),
      createdAt: officeLocation.createdAt,
    ));
    return officeLocation;
  }

  @override
  Future<OfficeLocationModel> updateOfficeLocation(OfficeLocationModel officeLocation) async {
    await (_db.update(_db.officeLocations)..where((t) => t.id.equals(officeLocation.id))).write(
      OfficeLocationsCompanion(
        name: Value(officeLocation.name),
        departmentId: Value(officeLocation.departmentId),
        latitude: Value(officeLocation.latitude),
        longitude: Value(officeLocation.longitude),
        radiusMeters: Value(officeLocation.radiusMeters),
        address: Value(officeLocation.address),
        isActive: Value(officeLocation.isActive),
      ),
    );
    return officeLocation;
  }

  @override
  Future<void> deleteOfficeLocation(String id) async {
    await (_db.delete(_db.officeLocations)..where((t) => t.id.equals(id))).go();
  }

  OfficeLocationModel _rowToModel(OfficeLocationRow row) => OfficeLocationModel(
    id: row.id,
    name: row.name,
    departmentId: row.departmentId,
    latitude: row.latitude,
    longitude: row.longitude,
    radiusMeters: row.radiusMeters,
    address: row.address,
    isActive: row.isActive,
    createdAt: row.createdAt,
  );
}
