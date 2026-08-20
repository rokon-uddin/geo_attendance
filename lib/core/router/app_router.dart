import 'package:go_router/go_router.dart';
import '../../features/office_location/domain/entities/office_location_with_department.dart';
import '../../features/office_location/presentation/pages/office_location_detail_page.dart';
import '../../features/office_location/presentation/pages/office_location_list_page.dart';

class AppRouter {
  AppRouter._();

  static const String officeLocations = '/';
  static const String officeLocationDetail = '/office-locations/detail';

  static final GoRouter router = GoRouter(
    initialLocation: officeLocations,
    routes: [
      GoRoute(
        path: officeLocations,
        builder: (context, state) => const OfficeLocationListPage(),
      ),
      GoRoute(
        path: officeLocationDetail,
        builder: (context, state) =>
            OfficeLocationDetailPage(item: state.extra as OfficeLocationWithDepartment),
      ),
    ],
  );
}
