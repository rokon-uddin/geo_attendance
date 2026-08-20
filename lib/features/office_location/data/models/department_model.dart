import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/department.dart';

part 'department_model.freezed.dart';

@freezed
sealed class DepartmentModel with _$DepartmentModel {
  const DepartmentModel._();

  const factory DepartmentModel({
    required String id,
    required String name,
    String? code,
  }) = _DepartmentModel;

  factory DepartmentModel.fromEntity(Department entity) => DepartmentModel(
    id: entity.id,
    name: entity.name,
    code: entity.code,
  );

  Department toEntity() => Department(id: id, name: name, code: code);
}
