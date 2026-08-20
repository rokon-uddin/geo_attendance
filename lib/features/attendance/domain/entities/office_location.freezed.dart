// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'office_location.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OfficeLocation {

 double get latitude; double get longitude; DateTime get setAt;
/// Create a copy of OfficeLocation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfficeLocationCopyWith<OfficeLocation> get copyWith => _$OfficeLocationCopyWithImpl<OfficeLocation>(this as OfficeLocation, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfficeLocation&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.setAt, setAt) || other.setAt == setAt));
}


@override
int get hashCode => Object.hash(runtimeType,latitude,longitude,setAt);

@override
String toString() {
  return 'OfficeLocation(latitude: $latitude, longitude: $longitude, setAt: $setAt)';
}


}

/// @nodoc
abstract mixin class $OfficeLocationCopyWith<$Res>  {
  factory $OfficeLocationCopyWith(OfficeLocation value, $Res Function(OfficeLocation) _then) = _$OfficeLocationCopyWithImpl;
@useResult
$Res call({
 double latitude, double longitude, DateTime setAt
});




}
/// @nodoc
class _$OfficeLocationCopyWithImpl<$Res>
    implements $OfficeLocationCopyWith<$Res> {
  _$OfficeLocationCopyWithImpl(this._self, this._then);

  final OfficeLocation _self;
  final $Res Function(OfficeLocation) _then;

/// Create a copy of OfficeLocation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitude = null,Object? longitude = null,Object? setAt = null,}) {
  return _then(OfficeLocation(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,setAt: null == setAt ? _self.setAt : setAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [OfficeLocation].
extension OfficeLocationPatterns on OfficeLocation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfficeLocation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfficeLocation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfficeLocation value)  $default,){
final _that = this;
switch (_that) {
case _OfficeLocation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfficeLocation value)?  $default,){
final _that = this;
switch (_that) {
case _OfficeLocation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double latitude,  double longitude,  DateTime setAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfficeLocation() when $default != null:
return $default(_that.latitude,_that.longitude,_that.setAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double latitude,  double longitude,  DateTime setAt)  $default,) {final _that = this;
switch (_that) {
case _OfficeLocation():
return $default(_that.latitude,_that.longitude,_that.setAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double latitude,  double longitude,  DateTime setAt)?  $default,) {final _that = this;
switch (_that) {
case _OfficeLocation() when $default != null:
return $default(_that.latitude,_that.longitude,_that.setAt);case _:
  return null;

}
}

}

/// @nodoc


class _OfficeLocation implements OfficeLocation {
  const _OfficeLocation({required this.latitude, required this.longitude, required this.setAt});
  

@override final  double latitude;
@override final  double longitude;
@override final  DateTime setAt;

/// Create a copy of OfficeLocation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfficeLocationCopyWith<_OfficeLocation> get copyWith => __$OfficeLocationCopyWithImpl<_OfficeLocation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfficeLocation&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.setAt, setAt) || other.setAt == setAt));
}


@override
int get hashCode => Object.hash(runtimeType,latitude,longitude,setAt);

@override
String toString() {
  return 'OfficeLocation(latitude: $latitude, longitude: $longitude, setAt: $setAt)';
}


}

/// @nodoc
abstract mixin class _$OfficeLocationCopyWith<$Res> implements $OfficeLocationCopyWith<$Res> {
  factory _$OfficeLocationCopyWith(_OfficeLocation value, $Res Function(_OfficeLocation) _then) = __$OfficeLocationCopyWithImpl;
@override @useResult
$Res call({
 double latitude, double longitude, DateTime setAt
});




}
/// @nodoc
class __$OfficeLocationCopyWithImpl<$Res>
    implements _$OfficeLocationCopyWith<$Res> {
  __$OfficeLocationCopyWithImpl(this._self, this._then);

  final _OfficeLocation _self;
  final $Res Function(_OfficeLocation) _then;

/// Create a copy of OfficeLocation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitude = null,Object? longitude = null,Object? setAt = null,}) {
  return _then(_OfficeLocation(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,setAt: null == setAt ? _self.setAt : setAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
