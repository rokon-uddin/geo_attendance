// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'office_location_with_department.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OfficeLocationWithDepartment {

 OfficeLocation get officeLocation; Department get department;
/// Create a copy of OfficeLocationWithDepartment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfficeLocationWithDepartmentCopyWith<OfficeLocationWithDepartment> get copyWith => _$OfficeLocationWithDepartmentCopyWithImpl<OfficeLocationWithDepartment>(this as OfficeLocationWithDepartment, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfficeLocationWithDepartment&&(identical(other.officeLocation, officeLocation) || other.officeLocation == officeLocation)&&(identical(other.department, department) || other.department == department));
}


@override
int get hashCode => Object.hash(runtimeType,officeLocation,department);

@override
String toString() {
  return 'OfficeLocationWithDepartment(officeLocation: $officeLocation, department: $department)';
}


}

/// @nodoc
abstract mixin class $OfficeLocationWithDepartmentCopyWith<$Res>  {
  factory $OfficeLocationWithDepartmentCopyWith(OfficeLocationWithDepartment value, $Res Function(OfficeLocationWithDepartment) _then) = _$OfficeLocationWithDepartmentCopyWithImpl;
@useResult
$Res call({
 OfficeLocation officeLocation, Department department
});


$OfficeLocationCopyWith<$Res> get officeLocation;$DepartmentCopyWith<$Res> get department;

}
/// @nodoc
class _$OfficeLocationWithDepartmentCopyWithImpl<$Res>
    implements $OfficeLocationWithDepartmentCopyWith<$Res> {
  _$OfficeLocationWithDepartmentCopyWithImpl(this._self, this._then);

  final OfficeLocationWithDepartment _self;
  final $Res Function(OfficeLocationWithDepartment) _then;

/// Create a copy of OfficeLocationWithDepartment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? officeLocation = null,Object? department = null,}) {
  return _then(OfficeLocationWithDepartment(
officeLocation: null == officeLocation ? _self.officeLocation : officeLocation // ignore: cast_nullable_to_non_nullable
as OfficeLocation,department: null == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as Department,
  ));
}
/// Create a copy of OfficeLocationWithDepartment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfficeLocationCopyWith<$Res> get officeLocation {
  
  return $OfficeLocationCopyWith<$Res>(_self.officeLocation, (value) {
    return _then(_self.copyWith(officeLocation: value));
  });
}/// Create a copy of OfficeLocationWithDepartment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DepartmentCopyWith<$Res> get department {
  
  return $DepartmentCopyWith<$Res>(_self.department, (value) {
    return _then(_self.copyWith(department: value));
  });
}
}


/// Adds pattern-matching-related methods to [OfficeLocationWithDepartment].
extension OfficeLocationWithDepartmentPatterns on OfficeLocationWithDepartment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfficeLocationWithDepartment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfficeLocationWithDepartment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfficeLocationWithDepartment value)  $default,){
final _that = this;
switch (_that) {
case _OfficeLocationWithDepartment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfficeLocationWithDepartment value)?  $default,){
final _that = this;
switch (_that) {
case _OfficeLocationWithDepartment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OfficeLocation officeLocation,  Department department)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfficeLocationWithDepartment() when $default != null:
return $default(_that.officeLocation,_that.department);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OfficeLocation officeLocation,  Department department)  $default,) {final _that = this;
switch (_that) {
case _OfficeLocationWithDepartment():
return $default(_that.officeLocation,_that.department);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OfficeLocation officeLocation,  Department department)?  $default,) {final _that = this;
switch (_that) {
case _OfficeLocationWithDepartment() when $default != null:
return $default(_that.officeLocation,_that.department);case _:
  return null;

}
}

}

/// @nodoc


class _OfficeLocationWithDepartment implements OfficeLocationWithDepartment {
  const _OfficeLocationWithDepartment({required this.officeLocation, required this.department});
  

@override final  OfficeLocation officeLocation;
@override final  Department department;

/// Create a copy of OfficeLocationWithDepartment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfficeLocationWithDepartmentCopyWith<_OfficeLocationWithDepartment> get copyWith => __$OfficeLocationWithDepartmentCopyWithImpl<_OfficeLocationWithDepartment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfficeLocationWithDepartment&&(identical(other.officeLocation, officeLocation) || other.officeLocation == officeLocation)&&(identical(other.department, department) || other.department == department));
}


@override
int get hashCode => Object.hash(runtimeType,officeLocation,department);

@override
String toString() {
  return 'OfficeLocationWithDepartment(officeLocation: $officeLocation, department: $department)';
}


}

/// @nodoc
abstract mixin class _$OfficeLocationWithDepartmentCopyWith<$Res> implements $OfficeLocationWithDepartmentCopyWith<$Res> {
  factory _$OfficeLocationWithDepartmentCopyWith(_OfficeLocationWithDepartment value, $Res Function(_OfficeLocationWithDepartment) _then) = __$OfficeLocationWithDepartmentCopyWithImpl;
@override @useResult
$Res call({
 OfficeLocation officeLocation, Department department
});


@override $OfficeLocationCopyWith<$Res> get officeLocation;@override $DepartmentCopyWith<$Res> get department;

}
/// @nodoc
class __$OfficeLocationWithDepartmentCopyWithImpl<$Res>
    implements _$OfficeLocationWithDepartmentCopyWith<$Res> {
  __$OfficeLocationWithDepartmentCopyWithImpl(this._self, this._then);

  final _OfficeLocationWithDepartment _self;
  final $Res Function(_OfficeLocationWithDepartment) _then;

/// Create a copy of OfficeLocationWithDepartment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? officeLocation = null,Object? department = null,}) {
  return _then(_OfficeLocationWithDepartment(
officeLocation: null == officeLocation ? _self.officeLocation : officeLocation // ignore: cast_nullable_to_non_nullable
as OfficeLocation,department: null == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as Department,
  ));
}

/// Create a copy of OfficeLocationWithDepartment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfficeLocationCopyWith<$Res> get officeLocation {
  
  return $OfficeLocationCopyWith<$Res>(_self.officeLocation, (value) {
    return _then(_self.copyWith(officeLocation: value));
  });
}/// Create a copy of OfficeLocationWithDepartment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DepartmentCopyWith<$Res> get department {
  
  return $DepartmentCopyWith<$Res>(_self.department, (value) {
    return _then(_self.copyWith(department: value));
  });
}
}

// dart format on
