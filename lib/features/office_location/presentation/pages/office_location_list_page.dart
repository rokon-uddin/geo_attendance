import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/router/app_router.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../bloc/office_location_bloc.dart';
import '../bloc/office_location_event.dart';
import '../bloc/office_location_state.dart';
import '../widgets/office_location_card.dart';

class OfficeLocationListPage extends StatelessWidget {
  const OfficeLocationListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<OfficeLocationBloc>()
        ..add(const OfficeLocationEvent.loadOfficeLocations())
        ..add(const OfficeLocationEvent.loadDepartments()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Office Locations')),
        body: BlocBuilder<OfficeLocationBloc, OfficeLocationState>(
          builder: (context, state) {
            if (state.isLoading && state.officeLocations.isEmpty) {
              return const LoadingWidget();
            }
            if (state.error != null && state.officeLocations.isEmpty) {
              return Center(child: Text(state.error!));
            }
            if (state.officeLocations.isEmpty) {
              return const Center(child: Text('No office locations yet.'));
            }
            return ListView.builder(
              itemCount: state.officeLocations.length,
              itemBuilder: (context, index) {
                final item = state.officeLocations[index];
                return OfficeLocationCard(
                  item: item,
                  onTap: () => context.push(AppRouter.officeLocationDetail, extra: item),
                  onDelete: () => context
                      .read<OfficeLocationBloc>()
                      .add(OfficeLocationEvent.deleteOfficeLocation(item.officeLocation.id)),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
