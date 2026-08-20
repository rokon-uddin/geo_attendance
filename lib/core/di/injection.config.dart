// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/office_location/data/datasources/department_local_datasource.dart'
    as _i1026;
import '../../features/office_location/data/datasources/office_location_local_datasource.dart'
    as _i921;
import '../../features/office_location/data/repositories/department_repository_impl.dart'
    as _i77;
import '../../features/office_location/data/repositories/office_location_repository_impl.dart'
    as _i672;
import '../../features/office_location/domain/repositories/department_repository.dart'
    as _i890;
import '../../features/office_location/domain/repositories/office_location_repository.dart'
    as _i679;
import '../../features/office_location/domain/usecases/create_office_location.dart'
    as _i407;
import '../../features/office_location/domain/usecases/delete_office_location.dart'
    as _i794;
import '../../features/office_location/domain/usecases/find_containing_location.dart'
    as _i773;
import '../../features/office_location/domain/usecases/get_departments.dart'
    as _i662;
import '../../features/office_location/domain/usecases/get_office_locations.dart'
    as _i400;
import '../../features/office_location/domain/usecases/update_office_location.dart'
    as _i147;
import '../../features/office_location/presentation/bloc/office_location_bloc.dart'
    as _i493;
import '../database/app_database.dart' as _i982;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i982.AppDatabase>(() => registerModule.appDatabase);
    gh.factory<_i921.OfficeLocationLocalDataSource>(
      () => _i921.OfficeLocationLocalDataSourceImpl(gh<_i982.AppDatabase>()),
    );
    gh.factory<_i1026.DepartmentLocalDataSource>(
      () => _i1026.DepartmentLocalDataSourceImpl(gh<_i982.AppDatabase>()),
    );
    gh.factory<_i679.OfficeLocationRepository>(
      () => _i672.OfficeLocationRepositoryImpl(
        gh<_i921.OfficeLocationLocalDataSource>(),
      ),
    );
    gh.factory<_i890.DepartmentRepository>(
      () =>
          _i77.DepartmentRepositoryImpl(gh<_i1026.DepartmentLocalDataSource>()),
    );
    gh.factory<_i407.CreateOfficeLocation>(
      () => _i407.CreateOfficeLocation(gh<_i679.OfficeLocationRepository>()),
    );
    gh.factory<_i794.DeleteOfficeLocation>(
      () => _i794.DeleteOfficeLocation(gh<_i679.OfficeLocationRepository>()),
    );
    gh.factory<_i773.FindContainingLocation>(
      () => _i773.FindContainingLocation(gh<_i679.OfficeLocationRepository>()),
    );
    gh.factory<_i400.GetOfficeLocations>(
      () => _i400.GetOfficeLocations(gh<_i679.OfficeLocationRepository>()),
    );
    gh.factory<_i147.UpdateOfficeLocation>(
      () => _i147.UpdateOfficeLocation(gh<_i679.OfficeLocationRepository>()),
    );
    gh.factory<_i662.GetDepartments>(
      () => _i662.GetDepartments(gh<_i890.DepartmentRepository>()),
    );
    gh.factory<_i493.OfficeLocationBloc>(
      () => _i493.OfficeLocationBloc(
        gh<_i400.GetOfficeLocations>(),
        gh<_i407.CreateOfficeLocation>(),
        gh<_i147.UpdateOfficeLocation>(),
        gh<_i794.DeleteOfficeLocation>(),
        gh<_i662.GetDepartments>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
