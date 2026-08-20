import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/office_location_model.dart';

abstract class OfficeLocationLocalDataSource {
  Future<OfficeLocationModel?> getOfficeLocation();
  Future<OfficeLocationModel> saveOfficeLocation(OfficeLocationModel location);
}

@Injectable(as: OfficeLocationLocalDataSource)
class OfficeLocationLocalDataSourceImpl implements OfficeLocationLocalDataSource {
  static const _singletonId = 1;
  final AppDatabase _db;

  OfficeLocationLocalDataSourceImpl(this._db);

  @override
  Future<OfficeLocationModel?> getOfficeLocation() async {
    try {
      final row = await (_db.select(_db.officeLocations)..where((t) => t.id.equals(_singletonId)))
          .getSingleOrNull();
      if (row == null) return null;
      return OfficeLocationModel(latitude: row.latitude, longitude: row.longitude, setAt: row.setAt);
    } on Exception catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<OfficeLocationModel> saveOfficeLocation(OfficeLocationModel location) async {
    try {
      await _db.into(_db.officeLocations).insertOnConflictUpdate(
        OfficeLocationsCompanion.insert(
          id: const Value(_singletonId),
          latitude: location.latitude,
          longitude: location.longitude,
          setAt: location.setAt,
        ),
      );
      return location;
    } on Exception catch (e) {
      throw CacheException(e.toString());
    }
  }
}
