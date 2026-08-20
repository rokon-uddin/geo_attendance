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

import '../../features/attendance/data/datasources/attendance_local_datasource.dart'
    as _i673;
import '../../features/attendance/data/datasources/geolocator_location_datasource.dart'
    as _i41;
import '../../features/attendance/data/datasources/office_location_local_datasource.dart'
    as _i117;
import '../../features/attendance/data/repositories/attendance_repository_impl.dart'
    as _i719;
import '../../features/attendance/data/repositories/location_repository_impl.dart'
    as _i191;
import '../../features/attendance/data/repositories/office_location_repository_impl.dart'
    as _i493;
import '../../features/attendance/domain/repositories/attendance_repository.dart'
    as _i477;
import '../../features/attendance/domain/repositories/location_repository.dart'
    as _i857;
import '../../features/attendance/domain/repositories/office_location_repository.dart'
    as _i3;
import '../../features/attendance/domain/usecases/check_location_access.dart'
    as _i253;
import '../../features/attendance/domain/usecases/get_office_location.dart'
    as _i90;
import '../../features/attendance/domain/usecases/get_today_attendance.dart'
    as _i285;
import '../../features/attendance/domain/usecases/mark_attendance.dart'
    as _i532;
import '../../features/attendance/domain/usecases/request_location_access.dart'
    as _i838;
import '../../features/attendance/domain/usecases/set_office_location.dart'
    as _i789;
import '../../features/attendance/domain/usecases/verify_office_password.dart'
    as _i1027;
import '../../features/attendance/presentation/bloc/attendance_bloc.dart'
    as _i700;
import '../../features/attendance/presentation/cubit/location_access_cubit.dart'
    as _i649;
import '../database/app_database.dart' as _i982;
import '../utils/clock.dart' as _i76;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.factory<_i1027.VerifyOfficePassword>(
      () => _i1027.VerifyOfficePassword(),
    );
    gh.lazySingleton<_i982.AppDatabase>(() => registerModule.appDatabase);
    gh.lazySingleton<_i76.Clock>(() => _i76.Clock());
    gh.factory<_i41.LocationDataSource>(
      () => _i41.GeolocatorLocationDataSource(),
    );
    gh.factory<_i117.OfficeLocationLocalDataSource>(
      () => _i117.OfficeLocationLocalDataSourceImpl(gh<_i982.AppDatabase>()),
    );
    gh.factory<_i857.LocationRepository>(
      () => _i191.LocationRepositoryImpl(gh<_i41.LocationDataSource>()),
    );
    gh.factory<_i673.AttendanceLocalDataSource>(
      () => _i673.AttendanceLocalDataSourceImpl(gh<_i982.AppDatabase>()),
    );
    gh.factory<_i3.OfficeLocationRepository>(
      () => _i493.OfficeLocationRepositoryImpl(
        gh<_i117.OfficeLocationLocalDataSource>(),
      ),
    );
    gh.factory<_i477.AttendanceRepository>(
      () =>
          _i719.AttendanceRepositoryImpl(gh<_i673.AttendanceLocalDataSource>()),
    );
    gh.factory<_i90.GetOfficeLocation>(
      () => _i90.GetOfficeLocation(gh<_i3.OfficeLocationRepository>()),
    );
    gh.factory<_i253.CheckLocationAccess>(
      () => _i253.CheckLocationAccess(gh<_i857.LocationRepository>()),
    );
    gh.factory<_i838.RequestLocationAccess>(
      () => _i838.RequestLocationAccess(gh<_i857.LocationRepository>()),
    );
    gh.factory<_i285.GetTodayAttendance>(
      () => _i285.GetTodayAttendance(gh<_i477.AttendanceRepository>()),
    );
    gh.factory<_i789.SetOfficeLocation>(
      () => _i789.SetOfficeLocation(
        gh<_i3.OfficeLocationRepository>(),
        gh<_i76.Clock>(),
      ),
    );
    gh.lazySingleton<_i649.LocationAccessCubit>(
      () => _i649.LocationAccessCubit(
        gh<_i253.CheckLocationAccess>(),
        gh<_i838.RequestLocationAccess>(),
        gh<_i857.LocationRepository>(),
      ),
    );
    gh.factory<_i532.MarkAttendance>(
      () => _i532.MarkAttendance(
        gh<_i3.OfficeLocationRepository>(),
        gh<_i857.LocationRepository>(),
        gh<_i477.AttendanceRepository>(),
        gh<_i76.Clock>(),
      ),
    );
    gh.factory<_i700.AttendanceBloc>(
      () => _i700.AttendanceBloc(
        gh<_i857.LocationRepository>(),
        gh<_i90.GetOfficeLocation>(),
        gh<_i789.SetOfficeLocation>(),
        gh<_i1027.VerifyOfficePassword>(),
        gh<_i285.GetTodayAttendance>(),
        gh<_i532.MarkAttendance>(),
        gh<_i76.Clock>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
