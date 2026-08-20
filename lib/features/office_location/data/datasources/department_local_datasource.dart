import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/database/app_database.dart';
import '../models/department_model.dart';

abstract class DepartmentLocalDataSource {
  Future<List<DepartmentModel>> getDepartments();
  Future<DepartmentModel> getDepartmentById(String id);
  Future<DepartmentModel> createDepartment(DepartmentModel department);
  Future<DepartmentModel> updateDepartment(DepartmentModel department);
  Future<void> deleteDepartment(String id);
}

@Injectable(as: DepartmentLocalDataSource)
class DepartmentLocalDataSourceImpl implements DepartmentLocalDataSource {
  final AppDatabase _db;

  DepartmentLocalDataSourceImpl(this._db);

  @override
  Future<List<DepartmentModel>> getDepartments() async {
    final rows = await _db.select(_db.departments).get();
    return rows.map(_rowToModel).toList();
  }

  @override
  Future<DepartmentModel> getDepartmentById(String id) async {
    final row = await (_db.select(_db.departments)..where((t) => t.id.equals(id))).getSingle();
    return _rowToModel(row);
  }

  @override
  Future<DepartmentModel> createDepartment(DepartmentModel department) async {
    await _db.into(_db.departments).insert(DepartmentsCompanion.insert(
      id: department.id,
      name: department.name,
      code: Value(department.code),
    ));
    return department;
  }

  @override
  Future<DepartmentModel> updateDepartment(DepartmentModel department) async {
    await (_db.update(_db.departments)..where((t) => t.id.equals(department.id))).write(
      DepartmentsCompanion(
        name: Value(department.name),
        code: Value(department.code),
      ),
    );
    return department;
  }

  @override
  Future<void> deleteDepartment(String id) async {
    await (_db.delete(_db.departments)..where((t) => t.id.equals(id))).go();
  }

  DepartmentModel _rowToModel(DepartmentRow row) =>
      DepartmentModel(id: row.id, name: row.name, code: row.code);
}
