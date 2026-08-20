// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'office_location_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OfficeLocationState {

 List<OfficeLocationWithDepartment> get officeLocations; List<Department> get departments; bool get isLoading; String? get error; String? get selectedDepartmentId;
/// Create a copy of OfficeLocationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfficeLocationStateCopyWith<OfficeLocationState> get copyWith => _$OfficeLocationStateCopyWithImpl<OfficeLocationState>(this as OfficeLocationState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfficeLocationState&&const DeepCollectionEquality().equals(other.officeLocations, officeLocations)&&const DeepCollectionEquality().equals(other.departments, departments)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.error, error) || other.error == error)&&(identical(other.selectedDepartmentId, selectedDepartmentId) || other.selectedDepartmentId == selectedDepartmentId));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(officeLocations),const DeepCollectionEquality().hash(departments),isLoading,error,selectedDepartmentId);

@override
String toString() {
  return 'OfficeLocationState(officeLocations: $officeLocations, departments: $departments, isLoading: $isLoading, error: $error, selectedDepartmentId: $selectedDepartmentId)';
}


}

/// @nodoc
abstract mixin class $OfficeLocationStateCopyWith<$Res>  {
  factory $OfficeLocationStateCopyWith(OfficeLocationState value, $Res Function(OfficeLocationState) _then) = _$OfficeLocationStateCopyWithImpl;
@useResult
$Res call({
 List<OfficeLocationWithDepartment> officeLocations, List<Department> departments, bool isLoading, String? error, String? selectedDepartmentId
});




}
/// @nodoc
class _$OfficeLocationStateCopyWithImpl<$Res>
    implements $OfficeLocationStateCopyWith<$Res> {
  _$OfficeLocationStateCopyWithImpl(this._self, this._then);

  final OfficeLocationState _self;
  final $Res Function(OfficeLocationState) _then;

/// Create a copy of OfficeLocationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? officeLocations = null,Object? departments = null,Object? isLoading = null,Object? error = freezed,Object? selectedDepartmentId = freezed,}) {
  return _then(OfficeLocationState(
officeLocations: null == officeLocations ? _self.officeLocations : officeLocations // ignore: cast_nullable_to_non_nullable
as List<OfficeLocationWithDepartment>,departments: null == departments ? _self.departments : departments // ignore: cast_nullable_to_non_nullable
as List<Department>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,selectedDepartmentId: freezed == selectedDepartmentId ? _self.selectedDepartmentId : selectedDepartmentId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OfficeLocationState].
extension OfficeLocationStatePatterns on OfficeLocationState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfficeLocationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfficeLocationState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfficeLocationState value)  $default,){
final _that = this;
switch (_that) {
case _OfficeLocationState():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfficeLocationState value)?  $default,){
final _that = this;
switch (_that) {
case _OfficeLocationState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<OfficeLocationWithDepartment> officeLocations,  List<Department> departments,  bool isLoading,  String? error,  String? selectedDepartmentId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfficeLocationState() when $default != null:
return $default(_that.officeLocations,_that.departments,_that.isLoading,_that.error,_that.selectedDepartmentId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<OfficeLocationWithDepartment> officeLocations,  List<Department> departments,  bool isLoading,  String? error,  String? selectedDepartmentId)  $default,) {final _that = this;
switch (_that) {
case _OfficeLocationState():
return $default(_that.officeLocations,_that.departments,_that.isLoading,_that.error,_that.selectedDepartmentId);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<OfficeLocationWithDepartment> officeLocations,  List<Department> departments,  bool isLoading,  String? error,  String? selectedDepartmentId)?  $default,) {final _that = this;
switch (_that) {
case _OfficeLocationState() when $default != null:
return $default(_that.officeLocations,_that.departments,_that.isLoading,_that.error,_that.selectedDepartmentId);case _:
  return null;

}
}

}

/// @nodoc


class _OfficeLocationState implements OfficeLocationState {
  const _OfficeLocationState({ List<OfficeLocationWithDepartment> officeLocations = const [],  List<Department> departments = const [], this.isLoading = false, this.error, this.selectedDepartmentId}): _officeLocations = officeLocations,_departments = departments;
  

 final  List<OfficeLocationWithDepartment> _officeLocations;
@override@JsonKey() List<OfficeLocationWithDepartment> get officeLocations {
  if (_officeLocations is EqualUnmodifiableListView) return _officeLocations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_officeLocations);
}

 final  List<Department> _departments;
@override@JsonKey() List<Department> get departments {
  if (_departments is EqualUnmodifiableListView) return _departments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_departments);
}

@override@JsonKey() final  bool isLoading;
@override final  String? error;
@override final  String? selectedDepartmentId;

/// Create a copy of OfficeLocationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfficeLocationStateCopyWith<_OfficeLocationState> get copyWith => __$OfficeLocationStateCopyWithImpl<_OfficeLocationState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfficeLocationState&&const DeepCollectionEquality().equals(other._officeLocations, _officeLocations)&&const DeepCollectionEquality().equals(other._departments, _departments)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.error, error) || other.error == error)&&(identical(other.selectedDepartmentId, selectedDepartmentId) || other.selectedDepartmentId == selectedDepartmentId));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_officeLocations),const DeepCollectionEquality().hash(_departments),isLoading,error,selectedDepartmentId);

@override
String toString() {
  return 'OfficeLocationState(officeLocations: $officeLocations, departments: $departments, isLoading: $isLoading, error: $error, selectedDepartmentId: $selectedDepartmentId)';
}


}

/// @nodoc
abstract mixin class _$OfficeLocationStateCopyWith<$Res> implements $OfficeLocationStateCopyWith<$Res> {
  factory _$OfficeLocationStateCopyWith(_OfficeLocationState value, $Res Function(_OfficeLocationState) _then) = __$OfficeLocationStateCopyWithImpl;
@override @useResult
$Res call({
 List<OfficeLocationWithDepartment> officeLocations, List<Department> departments, bool isLoading, String? error, String? selectedDepartmentId
});




}
/// @nodoc
class __$OfficeLocationStateCopyWithImpl<$Res>
    implements _$OfficeLocationStateCopyWith<$Res> {
  __$OfficeLocationStateCopyWithImpl(this._self, this._then);

  final _OfficeLocationState _self;
  final $Res Function(_OfficeLocationState) _then;

/// Create a copy of OfficeLocationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? officeLocations = null,Object? departments = null,Object? isLoading = null,Object? error = freezed,Object? selectedDepartmentId = freezed,}) {
  return _then(_OfficeLocationState(
officeLocations: null == officeLocations ? _self._officeLocations : officeLocations // ignore: cast_nullable_to_non_nullable
as List<OfficeLocationWithDepartment>,departments: null == departments ? _self._departments : departments // ignore: cast_nullable_to_non_nullable
as List<Department>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,selectedDepartmentId: freezed == selectedDepartmentId ? _self.selectedDepartmentId : selectedDepartmentId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
