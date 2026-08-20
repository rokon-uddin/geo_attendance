import 'package:freezed_annotation/freezed_annotation.dart';

part 'department.freezed.dart';

@freezed
sealed class Department with _$Department {
  const factory Department({
    required String id,
    required String name,
    String? code,
  }) = _Department;
}
