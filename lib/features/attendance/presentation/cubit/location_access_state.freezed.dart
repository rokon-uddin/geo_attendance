// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_access_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocationAccessState {

 bool get isChecking; int get attempt; LocationAccess? get access; String? get error;
/// Create a copy of LocationAccessState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationAccessStateCopyWith<LocationAccessState> get copyWith => _$LocationAccessStateCopyWithImpl<LocationAccessState>(this as LocationAccessState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationAccessState&&(identical(other.isChecking, isChecking) || other.isChecking == isChecking)&&(identical(other.attempt, attempt) || other.attempt == attempt)&&(identical(other.access, access) || other.access == access)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,isChecking,attempt,access,error);

@override
String toString() {
  return 'LocationAccessState(isChecking: $isChecking, attempt: $attempt, access: $access, error: $error)';
}


}

/// @nodoc
abstract mixin class $LocationAccessStateCopyWith<$Res>  {
  factory $LocationAccessStateCopyWith(LocationAccessState value, $Res Function(LocationAccessState) _then) = _$LocationAccessStateCopyWithImpl;
@useResult
$Res call({
 bool isChecking, int attempt, LocationAccess? access, String? error
});




}
/// @nodoc
class _$LocationAccessStateCopyWithImpl<$Res>
    implements $LocationAccessStateCopyWith<$Res> {
  _$LocationAccessStateCopyWithImpl(this._self, this._then);

  final LocationAccessState _self;
  final $Res Function(LocationAccessState) _then;

/// Create a copy of LocationAccessState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isChecking = null,Object? attempt = null,Object? access = freezed,Object? error = freezed,}) {
  return _then(LocationAccessState(
isChecking: null == isChecking ? _self.isChecking : isChecking // ignore: cast_nullable_to_non_nullable
as bool,attempt: null == attempt ? _self.attempt : attempt // ignore: cast_nullable_to_non_nullable
as int,access: freezed == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as LocationAccess?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationAccessState].
extension LocationAccessStatePatterns on LocationAccessState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationAccessState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationAccessState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationAccessState value)  $default,){
final _that = this;
switch (_that) {
case _LocationAccessState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationAccessState value)?  $default,){
final _that = this;
switch (_that) {
case _LocationAccessState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isChecking,  int attempt,  LocationAccess? access,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationAccessState() when $default != null:
return $default(_that.isChecking,_that.attempt,_that.access,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isChecking,  int attempt,  LocationAccess? access,  String? error)  $default,) {final _that = this;
switch (_that) {
case _LocationAccessState():
return $default(_that.isChecking,_that.attempt,_that.access,_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isChecking,  int attempt,  LocationAccess? access,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _LocationAccessState() when $default != null:
return $default(_that.isChecking,_that.attempt,_that.access,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _LocationAccessState implements LocationAccessState {
  const _LocationAccessState({this.isChecking = true, this.attempt = 0, this.access, this.error});
  

@override@JsonKey() final  bool isChecking;
@override@JsonKey() final  int attempt;
@override final  LocationAccess? access;
@override final  String? error;

/// Create a copy of LocationAccessState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationAccessStateCopyWith<_LocationAccessState> get copyWith => __$LocationAccessStateCopyWithImpl<_LocationAccessState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationAccessState&&(identical(other.isChecking, isChecking) || other.isChecking == isChecking)&&(identical(other.attempt, attempt) || other.attempt == attempt)&&(identical(other.access, access) || other.access == access)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,isChecking,attempt,access,error);

@override
String toString() {
  return 'LocationAccessState(isChecking: $isChecking, attempt: $attempt, access: $access, error: $error)';
}


}

/// @nodoc
abstract mixin class _$LocationAccessStateCopyWith<$Res> implements $LocationAccessStateCopyWith<$Res> {
  factory _$LocationAccessStateCopyWith(_LocationAccessState value, $Res Function(_LocationAccessState) _then) = __$LocationAccessStateCopyWithImpl;
@override @useResult
$Res call({
 bool isChecking, int attempt, LocationAccess? access, String? error
});




}
/// @nodoc
class __$LocationAccessStateCopyWithImpl<$Res>
    implements _$LocationAccessStateCopyWith<$Res> {
  __$LocationAccessStateCopyWithImpl(this._self, this._then);

  final _LocationAccessState _self;
  final $Res Function(_LocationAccessState) _then;

/// Create a copy of LocationAccessState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isChecking = null,Object? attempt = null,Object? access = freezed,Object? error = freezed,}) {
  return _then(_LocationAccessState(
isChecking: null == isChecking ? _self.isChecking : isChecking // ignore: cast_nullable_to_non_nullable
as bool,attempt: null == attempt ? _self.attempt : attempt // ignore: cast_nullable_to_non_nullable
as int,access: freezed == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as LocationAccess?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
