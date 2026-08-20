// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'office_location_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OfficeLocationModel {

 String get id; String get name; String get departmentId; double get latitude; double get longitude; double get radiusMeters; String? get address; bool get isActive; DateTime get createdAt;
/// Create a copy of OfficeLocationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfficeLocationModelCopyWith<OfficeLocationModel> get copyWith => _$OfficeLocationModelCopyWithImpl<OfficeLocationModel>(this as OfficeLocationModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfficeLocationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.departmentId, departmentId) || other.departmentId == departmentId)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.radiusMeters, radiusMeters) || other.radiusMeters == radiusMeters)&&(identical(other.address, address) || other.address == address)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,departmentId,latitude,longitude,radiusMeters,address,isActive,createdAt);

@override
String toString() {
  return 'OfficeLocationModel(id: $id, name: $name, departmentId: $departmentId, latitude: $latitude, longitude: $longitude, radiusMeters: $radiusMeters, address: $address, isActive: $isActive, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $OfficeLocationModelCopyWith<$Res>  {
  factory $OfficeLocationModelCopyWith(OfficeLocationModel value, $Res Function(OfficeLocationModel) _then) = _$OfficeLocationModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String departmentId, double latitude, double longitude, double radiusMeters, String? address, bool isActive, DateTime createdAt
});




}
/// @nodoc
class _$OfficeLocationModelCopyWithImpl<$Res>
    implements $OfficeLocationModelCopyWith<$Res> {
  _$OfficeLocationModelCopyWithImpl(this._self, this._then);

  final OfficeLocationModel _self;
  final $Res Function(OfficeLocationModel) _then;

/// Create a copy of OfficeLocationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? departmentId = null,Object? latitude = null,Object? longitude = null,Object? radiusMeters = null,Object? address = freezed,Object? isActive = null,Object? createdAt = null,}) {
  return _then(OfficeLocationModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,departmentId: null == departmentId ? _self.departmentId : departmentId // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,radiusMeters: null == radiusMeters ? _self.radiusMeters : radiusMeters // ignore: cast_nullable_to_non_nullable
as double,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [OfficeLocationModel].
extension OfficeLocationModelPatterns on OfficeLocationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfficeLocationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfficeLocationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfficeLocationModel value)  $default,){
final _that = this;
switch (_that) {
case _OfficeLocationModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfficeLocationModel value)?  $default,){
final _that = this;
switch (_that) {
case _OfficeLocationModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String departmentId,  double latitude,  double longitude,  double radiusMeters,  String? address,  bool isActive,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfficeLocationModel() when $default != null:
return $default(_that.id,_that.name,_that.departmentId,_that.latitude,_that.longitude,_that.radiusMeters,_that.address,_that.isActive,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String departmentId,  double latitude,  double longitude,  double radiusMeters,  String? address,  bool isActive,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _OfficeLocationModel():
return $default(_that.id,_that.name,_that.departmentId,_that.latitude,_that.longitude,_that.radiusMeters,_that.address,_that.isActive,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String departmentId,  double latitude,  double longitude,  double radiusMeters,  String? address,  bool isActive,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _OfficeLocationModel() when $default != null:
return $default(_that.id,_that.name,_that.departmentId,_that.latitude,_that.longitude,_that.radiusMeters,_that.address,_that.isActive,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _OfficeLocationModel extends OfficeLocationModel {
  const _OfficeLocationModel({required this.id, required this.name, required this.departmentId, required this.latitude, required this.longitude, required this.radiusMeters, this.address, required this.isActive, required this.createdAt}): super._();
  

@override final  String id;
@override final  String name;
@override final  String departmentId;
@override final  double latitude;
@override final  double longitude;
@override final  double radiusMeters;
@override final  String? address;
@override final  bool isActive;
@override final  DateTime createdAt;

/// Create a copy of OfficeLocationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfficeLocationModelCopyWith<_OfficeLocationModel> get copyWith => __$OfficeLocationModelCopyWithImpl<_OfficeLocationModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfficeLocationModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.departmentId, departmentId) || other.departmentId == departmentId)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.radiusMeters, radiusMeters) || other.radiusMeters == radiusMeters)&&(identical(other.address, address) || other.address == address)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,departmentId,latitude,longitude,radiusMeters,address,isActive,createdAt);

@override
String toString() {
  return 'OfficeLocationModel(id: $id, name: $name, departmentId: $departmentId, latitude: $latitude, longitude: $longitude, radiusMeters: $radiusMeters, address: $address, isActive: $isActive, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$OfficeLocationModelCopyWith<$Res> implements $OfficeLocationModelCopyWith<$Res> {
  factory _$OfficeLocationModelCopyWith(_OfficeLocationModel value, $Res Function(_OfficeLocationModel) _then) = __$OfficeLocationModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String departmentId, double latitude, double longitude, double radiusMeters, String? address, bool isActive, DateTime createdAt
});




}
/// @nodoc
class __$OfficeLocationModelCopyWithImpl<$Res>
    implements _$OfficeLocationModelCopyWith<$Res> {
  __$OfficeLocationModelCopyWithImpl(this._self, this._then);

  final _OfficeLocationModel _self;
  final $Res Function(_OfficeLocationModel) _then;

/// Create a copy of OfficeLocationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? departmentId = null,Object? latitude = null,Object? longitude = null,Object? radiusMeters = null,Object? address = freezed,Object? isActive = null,Object? createdAt = null,}) {
  return _then(_OfficeLocationModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,departmentId: null == departmentId ? _self.departmentId : departmentId // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,radiusMeters: null == radiusMeters ? _self.radiusMeters : radiusMeters // ignore: cast_nullable_to_non_nullable
as double,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
