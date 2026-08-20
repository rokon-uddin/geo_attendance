import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

@freezed
sealed class Failure with _$Failure {
  const factory Failure.server({required String message, int? code}) = ServerFailure;
  const factory Failure.cache({required String message}) = CacheFailure;
  const factory Failure.network({@Default('No internet connection') String message}) = NetworkFailure;
  const factory Failure.validation({required String message}) = ValidationFailure;
  const factory Failure.location({required String message}) = LocationFailure;
}

extension FailureMessage on Failure {
  String get message => switch (this) {
    ServerFailure(:final message) => message,
    CacheFailure(:final message) => message,
    NetworkFailure(:final message) => message,
    ValidationFailure(:final message) => message,
    LocationFailure(:final message) => message,
  };
}
