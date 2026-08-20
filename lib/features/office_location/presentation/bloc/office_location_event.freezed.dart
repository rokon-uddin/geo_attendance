// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'office_location_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OfficeLocationEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfficeLocationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OfficeLocationEvent()';
}


}

/// @nodoc
class $OfficeLocationEventCopyWith<$Res>  {
$OfficeLocationEventCopyWith(OfficeLocationEvent _, $Res Function(OfficeLocationEvent) __);
}


/// Adds pattern-matching-related methods to [OfficeLocationEvent].
extension OfficeLocationEventPatterns on OfficeLocationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OfficeLocationEventLoadOfficeLocations value)?  loadOfficeLocations,TResult Function( OfficeLocationEventLoadByDepartment value)?  loadByDepartment,TResult Function( OfficeLocationEventCreateOfficeLocation value)?  createOfficeLocation,TResult Function( OfficeLocationEventUpdateOfficeLocation value)?  updateOfficeLocation,TResult Function( OfficeLocationEventDeleteOfficeLocation value)?  deleteOfficeLocation,TResult Function( OfficeLocationEventLoadDepartments value)?  loadDepartments,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OfficeLocationEventLoadOfficeLocations() when loadOfficeLocations != null:
return loadOfficeLocations(_that);case OfficeLocationEventLoadByDepartment() when loadByDepartment != null:
return loadByDepartment(_that);case OfficeLocationEventCreateOfficeLocation() when createOfficeLocation != null:
return createOfficeLocation(_that);case OfficeLocationEventUpdateOfficeLocation() when updateOfficeLocation != null:
return updateOfficeLocation(_that);case OfficeLocationEventDeleteOfficeLocation() when deleteOfficeLocation != null:
return deleteOfficeLocation(_that);case OfficeLocationEventLoadDepartments() when loadDepartments != null:
return loadDepartments(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OfficeLocationEventLoadOfficeLocations value)  loadOfficeLocations,required TResult Function( OfficeLocationEventLoadByDepartment value)  loadByDepartment,required TResult Function( OfficeLocationEventCreateOfficeLocation value)  createOfficeLocation,required TResult Function( OfficeLocationEventUpdateOfficeLocation value)  updateOfficeLocation,required TResult Function( OfficeLocationEventDeleteOfficeLocation value)  deleteOfficeLocation,required TResult Function( OfficeLocationEventLoadDepartments value)  loadDepartments,}){
final _that = this;
switch (_that) {
case OfficeLocationEventLoadOfficeLocations():
return loadOfficeLocations(_that);case OfficeLocationEventLoadByDepartment():
return loadByDepartment(_that);case OfficeLocationEventCreateOfficeLocation():
return createOfficeLocation(_that);case OfficeLocationEventUpdateOfficeLocation():
return updateOfficeLocation(_that);case OfficeLocationEventDeleteOfficeLocation():
return deleteOfficeLocation(_that);case OfficeLocationEventLoadDepartments():
return loadDepartments(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OfficeLocationEventLoadOfficeLocations value)?  loadOfficeLocations,TResult? Function( OfficeLocationEventLoadByDepartment value)?  loadByDepartment,TResult? Function( OfficeLocationEventCreateOfficeLocation value)?  createOfficeLocation,TResult? Function( OfficeLocationEventUpdateOfficeLocation value)?  updateOfficeLocation,TResult? Function( OfficeLocationEventDeleteOfficeLocation value)?  deleteOfficeLocation,TResult? Function( OfficeLocationEventLoadDepartments value)?  loadDepartments,}){
final _that = this;
switch (_that) {
case OfficeLocationEventLoadOfficeLocations() when loadOfficeLocations != null:
return loadOfficeLocations(_that);case OfficeLocationEventLoadByDepartment() when loadByDepartment != null:
return loadByDepartment(_that);case OfficeLocationEventCreateOfficeLocation() when createOfficeLocation != null:
return createOfficeLocation(_that);case OfficeLocationEventUpdateOfficeLocation() when updateOfficeLocation != null:
return updateOfficeLocation(_that);case OfficeLocationEventDeleteOfficeLocation() when deleteOfficeLocation != null:
return deleteOfficeLocation(_that);case OfficeLocationEventLoadDepartments() when loadDepartments != null:
return loadDepartments(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadOfficeLocations,TResult Function( String departmentId)?  loadByDepartment,TResult Function( OfficeLocation officeLocation)?  createOfficeLocation,TResult Function( OfficeLocation officeLocation)?  updateOfficeLocation,TResult Function( String id)?  deleteOfficeLocation,TResult Function()?  loadDepartments,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OfficeLocationEventLoadOfficeLocations() when loadOfficeLocations != null:
return loadOfficeLocations();case OfficeLocationEventLoadByDepartment() when loadByDepartment != null:
return loadByDepartment(_that.departmentId);case OfficeLocationEventCreateOfficeLocation() when createOfficeLocation != null:
return createOfficeLocation(_that.officeLocation);case OfficeLocationEventUpdateOfficeLocation() when updateOfficeLocation != null:
return updateOfficeLocation(_that.officeLocation);case OfficeLocationEventDeleteOfficeLocation() when deleteOfficeLocation != null:
return deleteOfficeLocation(_that.id);case OfficeLocationEventLoadDepartments() when loadDepartments != null:
return loadDepartments();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadOfficeLocations,required TResult Function( String departmentId)  loadByDepartment,required TResult Function( OfficeLocation officeLocation)  createOfficeLocation,required TResult Function( OfficeLocation officeLocation)  updateOfficeLocation,required TResult Function( String id)  deleteOfficeLocation,required TResult Function()  loadDepartments,}) {final _that = this;
switch (_that) {
case OfficeLocationEventLoadOfficeLocations():
return loadOfficeLocations();case OfficeLocationEventLoadByDepartment():
return loadByDepartment(_that.departmentId);case OfficeLocationEventCreateOfficeLocation():
return createOfficeLocation(_that.officeLocation);case OfficeLocationEventUpdateOfficeLocation():
return updateOfficeLocation(_that.officeLocation);case OfficeLocationEventDeleteOfficeLocation():
return deleteOfficeLocation(_that.id);case OfficeLocationEventLoadDepartments():
return loadDepartments();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadOfficeLocations,TResult? Function( String departmentId)?  loadByDepartment,TResult? Function( OfficeLocation officeLocation)?  createOfficeLocation,TResult? Function( OfficeLocation officeLocation)?  updateOfficeLocation,TResult? Function( String id)?  deleteOfficeLocation,TResult? Function()?  loadDepartments,}) {final _that = this;
switch (_that) {
case OfficeLocationEventLoadOfficeLocations() when loadOfficeLocations != null:
return loadOfficeLocations();case OfficeLocationEventLoadByDepartment() when loadByDepartment != null:
return loadByDepartment(_that.departmentId);case OfficeLocationEventCreateOfficeLocation() when createOfficeLocation != null:
return createOfficeLocation(_that.officeLocation);case OfficeLocationEventUpdateOfficeLocation() when updateOfficeLocation != null:
return updateOfficeLocation(_that.officeLocation);case OfficeLocationEventDeleteOfficeLocation() when deleteOfficeLocation != null:
return deleteOfficeLocation(_that.id);case OfficeLocationEventLoadDepartments() when loadDepartments != null:
return loadDepartments();case _:
  return null;

}
}

}

/// @nodoc


class OfficeLocationEventLoadOfficeLocations implements OfficeLocationEvent {
  const OfficeLocationEventLoadOfficeLocations();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfficeLocationEventLoadOfficeLocations);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OfficeLocationEvent.loadOfficeLocations()';
}


}




/// @nodoc


class OfficeLocationEventLoadByDepartment implements OfficeLocationEvent {
  const OfficeLocationEventLoadByDepartment(this.departmentId);
  

 final  String departmentId;

/// Create a copy of OfficeLocationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfficeLocationEventLoadByDepartmentCopyWith<OfficeLocationEventLoadByDepartment> get copyWith => _$OfficeLocationEventLoadByDepartmentCopyWithImpl<OfficeLocationEventLoadByDepartment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfficeLocationEventLoadByDepartment&&(identical(other.departmentId, departmentId) || other.departmentId == departmentId));
}


@override
int get hashCode => Object.hash(runtimeType,departmentId);

@override
String toString() {
  return 'OfficeLocationEvent.loadByDepartment(departmentId: $departmentId)';
}


}

/// @nodoc
abstract mixin class $OfficeLocationEventLoadByDepartmentCopyWith<$Res> implements $OfficeLocationEventCopyWith<$Res> {
  factory $OfficeLocationEventLoadByDepartmentCopyWith(OfficeLocationEventLoadByDepartment value, $Res Function(OfficeLocationEventLoadByDepartment) _then) = _$OfficeLocationEventLoadByDepartmentCopyWithImpl;
@useResult
$Res call({
 String departmentId
});




}
/// @nodoc
class _$OfficeLocationEventLoadByDepartmentCopyWithImpl<$Res>
    implements $OfficeLocationEventLoadByDepartmentCopyWith<$Res> {
  _$OfficeLocationEventLoadByDepartmentCopyWithImpl(this._self, this._then);

  final OfficeLocationEventLoadByDepartment _self;
  final $Res Function(OfficeLocationEventLoadByDepartment) _then;

/// Create a copy of OfficeLocationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? departmentId = null,}) {
  return _then(OfficeLocationEventLoadByDepartment(
null == departmentId ? _self.departmentId : departmentId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class OfficeLocationEventCreateOfficeLocation implements OfficeLocationEvent {
  const OfficeLocationEventCreateOfficeLocation(this.officeLocation);
  

 final  OfficeLocation officeLocation;

/// Create a copy of OfficeLocationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfficeLocationEventCreateOfficeLocationCopyWith<OfficeLocationEventCreateOfficeLocation> get copyWith => _$OfficeLocationEventCreateOfficeLocationCopyWithImpl<OfficeLocationEventCreateOfficeLocation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfficeLocationEventCreateOfficeLocation&&(identical(other.officeLocation, officeLocation) || other.officeLocation == officeLocation));
}


@override
int get hashCode => Object.hash(runtimeType,officeLocation);

@override
String toString() {
  return 'OfficeLocationEvent.createOfficeLocation(officeLocation: $officeLocation)';
}


}

/// @nodoc
abstract mixin class $OfficeLocationEventCreateOfficeLocationCopyWith<$Res> implements $OfficeLocationEventCopyWith<$Res> {
  factory $OfficeLocationEventCreateOfficeLocationCopyWith(OfficeLocationEventCreateOfficeLocation value, $Res Function(OfficeLocationEventCreateOfficeLocation) _then) = _$OfficeLocationEventCreateOfficeLocationCopyWithImpl;
@useResult
$Res call({
 OfficeLocation officeLocation
});


$OfficeLocationCopyWith<$Res> get officeLocation;

}
/// @nodoc
class _$OfficeLocationEventCreateOfficeLocationCopyWithImpl<$Res>
    implements $OfficeLocationEventCreateOfficeLocationCopyWith<$Res> {
  _$OfficeLocationEventCreateOfficeLocationCopyWithImpl(this._self, this._then);

  final OfficeLocationEventCreateOfficeLocation _self;
  final $Res Function(OfficeLocationEventCreateOfficeLocation) _then;

/// Create a copy of OfficeLocationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? officeLocation = null,}) {
  return _then(OfficeLocationEventCreateOfficeLocation(
null == officeLocation ? _self.officeLocation : officeLocation // ignore: cast_nullable_to_non_nullable
as OfficeLocation,
  ));
}

/// Create a copy of OfficeLocationEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfficeLocationCopyWith<$Res> get officeLocation {
  
  return $OfficeLocationCopyWith<$Res>(_self.officeLocation, (value) {
    return _then(_self.copyWith(officeLocation: value));
  });
}
}

/// @nodoc


class OfficeLocationEventUpdateOfficeLocation implements OfficeLocationEvent {
  const OfficeLocationEventUpdateOfficeLocation(this.officeLocation);
  

 final  OfficeLocation officeLocation;

/// Create a copy of OfficeLocationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfficeLocationEventUpdateOfficeLocationCopyWith<OfficeLocationEventUpdateOfficeLocation> get copyWith => _$OfficeLocationEventUpdateOfficeLocationCopyWithImpl<OfficeLocationEventUpdateOfficeLocation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfficeLocationEventUpdateOfficeLocation&&(identical(other.officeLocation, officeLocation) || other.officeLocation == officeLocation));
}


@override
int get hashCode => Object.hash(runtimeType,officeLocation);

@override
String toString() {
  return 'OfficeLocationEvent.updateOfficeLocation(officeLocation: $officeLocation)';
}


}

/// @nodoc
abstract mixin class $OfficeLocationEventUpdateOfficeLocationCopyWith<$Res> implements $OfficeLocationEventCopyWith<$Res> {
  factory $OfficeLocationEventUpdateOfficeLocationCopyWith(OfficeLocationEventUpdateOfficeLocation value, $Res Function(OfficeLocationEventUpdateOfficeLocation) _then) = _$OfficeLocationEventUpdateOfficeLocationCopyWithImpl;
@useResult
$Res call({
 OfficeLocation officeLocation
});


$OfficeLocationCopyWith<$Res> get officeLocation;

}
/// @nodoc
class _$OfficeLocationEventUpdateOfficeLocationCopyWithImpl<$Res>
    implements $OfficeLocationEventUpdateOfficeLocationCopyWith<$Res> {
  _$OfficeLocationEventUpdateOfficeLocationCopyWithImpl(this._self, this._then);

  final OfficeLocationEventUpdateOfficeLocation _self;
  final $Res Function(OfficeLocationEventUpdateOfficeLocation) _then;

/// Create a copy of OfficeLocationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? officeLocation = null,}) {
  return _then(OfficeLocationEventUpdateOfficeLocation(
null == officeLocation ? _self.officeLocation : officeLocation // ignore: cast_nullable_to_non_nullable
as OfficeLocation,
  ));
}

/// Create a copy of OfficeLocationEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfficeLocationCopyWith<$Res> get officeLocation {
  
  return $OfficeLocationCopyWith<$Res>(_self.officeLocation, (value) {
    return _then(_self.copyWith(officeLocation: value));
  });
}
}

/// @nodoc


class OfficeLocationEventDeleteOfficeLocation implements OfficeLocationEvent {
  const OfficeLocationEventDeleteOfficeLocation(this.id);
  

 final  String id;

/// Create a copy of OfficeLocationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfficeLocationEventDeleteOfficeLocationCopyWith<OfficeLocationEventDeleteOfficeLocation> get copyWith => _$OfficeLocationEventDeleteOfficeLocationCopyWithImpl<OfficeLocationEventDeleteOfficeLocation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfficeLocationEventDeleteOfficeLocation&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'OfficeLocationEvent.deleteOfficeLocation(id: $id)';
}


}

/// @nodoc
abstract mixin class $OfficeLocationEventDeleteOfficeLocationCopyWith<$Res> implements $OfficeLocationEventCopyWith<$Res> {
  factory $OfficeLocationEventDeleteOfficeLocationCopyWith(OfficeLocationEventDeleteOfficeLocation value, $Res Function(OfficeLocationEventDeleteOfficeLocation) _then) = _$OfficeLocationEventDeleteOfficeLocationCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$OfficeLocationEventDeleteOfficeLocationCopyWithImpl<$Res>
    implements $OfficeLocationEventDeleteOfficeLocationCopyWith<$Res> {
  _$OfficeLocationEventDeleteOfficeLocationCopyWithImpl(this._self, this._then);

  final OfficeLocationEventDeleteOfficeLocation _self;
  final $Res Function(OfficeLocationEventDeleteOfficeLocation) _then;

/// Create a copy of OfficeLocationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(OfficeLocationEventDeleteOfficeLocation(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class OfficeLocationEventLoadDepartments implements OfficeLocationEvent {
  const OfficeLocationEventLoadDepartments();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfficeLocationEventLoadDepartments);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'OfficeLocationEvent.loadDepartments()';
}


}




// dart format on
