import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/create_office_location.dart';
import '../../domain/usecases/delete_office_location.dart';
import '../../domain/usecases/get_departments.dart';
import '../../domain/usecases/get_office_locations.dart';
import '../../domain/usecases/update_office_location.dart';
import 'office_location_event.dart';
import 'office_location_state.dart';

@injectable
class OfficeLocationBloc extends Bloc<OfficeLocationEvent, OfficeLocationState> {
  final GetOfficeLocations _getOfficeLocations;
  final CreateOfficeLocation _createOfficeLocation;
  final UpdateOfficeLocation _updateOfficeLocation;
  final DeleteOfficeLocation _deleteOfficeLocation;
  final GetDepartments _getDepartments;

  OfficeLocationBloc(
    this._getOfficeLocations,
    this._createOfficeLocation,
    this._updateOfficeLocation,
    this._deleteOfficeLocation,
    this._getDepartments,
  ) : super(const OfficeLocationState()) {
    on<OfficeLocationEvent>((event, emit) async {
      switch (event) {
        case OfficeLocationEventLoadOfficeLocations():
          emit(state.copyWith(isLoading: true, error: null, selectedDepartmentId: null));
          final result = await _getOfficeLocations(const NoParams());
          result.fold(
            (failure) => emit(state.copyWith(isLoading: false, error: failure.message)),
            (locations) => emit(state.copyWith(isLoading: false, officeLocations: locations)),
          );
        case OfficeLocationEventLoadByDepartment(:final departmentId):
          emit(state.copyWith(isLoading: true, error: null, selectedDepartmentId: departmentId));
          final result = await _getOfficeLocations(const NoParams());
          result.fold(
            (failure) => emit(state.copyWith(isLoading: false, error: failure.message)),
            (locations) => emit(state.copyWith(
              isLoading: false,
              officeLocations: locations
                  .where((l) => l.officeLocation.departmentId == departmentId)
                  .toList(),
            )),
          );
        case OfficeLocationEventCreateOfficeLocation(:final officeLocation):
          emit(state.copyWith(isLoading: true));
          final result = await _createOfficeLocation(officeLocation);
          result.fold(
            (failure) => emit(state.copyWith(isLoading: false, error: failure.message)),
            (_) => add(const OfficeLocationEvent.loadOfficeLocations()),
          );
        case OfficeLocationEventUpdateOfficeLocation(:final officeLocation):
          emit(state.copyWith(isLoading: true));
          final result = await _updateOfficeLocation(officeLocation);
          result.fold(
            (failure) => emit(state.copyWith(isLoading: false, error: failure.message)),
            (_) => add(const OfficeLocationEvent.loadOfficeLocations()),
          );
        case OfficeLocationEventDeleteOfficeLocation(:final id):
          final result = await _deleteOfficeLocation(id);
          result.fold(
            (failure) => emit(state.copyWith(error: failure.message)),
            (_) => add(const OfficeLocationEvent.loadOfficeLocations()),
          );
        case OfficeLocationEventLoadDepartments():
          final result = await _getDepartments(const NoParams());
          result.fold(
            (failure) => emit(state.copyWith(error: failure.message)),
            (departments) => emit(state.copyWith(departments: departments)),
          );
      }
    });
  }
}
