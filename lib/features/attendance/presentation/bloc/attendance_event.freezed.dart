// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AttendanceEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AttendanceEvent()';
}


}

/// @nodoc
class $AttendanceEventCopyWith<$Res>  {
$AttendanceEventCopyWith(AttendanceEvent _, $Res Function(AttendanceEvent) __);
}


/// Adds pattern-matching-related methods to [AttendanceEvent].
extension AttendanceEventPatterns on AttendanceEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AttendanceEventStarted value)?  started,TResult Function( AttendanceEventPositionUpdated value)?  positionUpdated,TResult Function( AttendanceEventPositionUnavailable value)?  positionUnavailable,TResult Function( AttendanceEventSetOfficeLocationRequested value)?  setOfficeLocationRequested,TResult Function( AttendanceEventEditOfficeLocationRequested value)?  editOfficeLocationRequested,TResult Function( AttendanceEventMarkAttendanceRequested value)?  markAttendanceRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AttendanceEventStarted() when started != null:
return started(_that);case AttendanceEventPositionUpdated() when positionUpdated != null:
return positionUpdated(_that);case AttendanceEventPositionUnavailable() when positionUnavailable != null:
return positionUnavailable(_that);case AttendanceEventSetOfficeLocationRequested() when setOfficeLocationRequested != null:
return setOfficeLocationRequested(_that);case AttendanceEventEditOfficeLocationRequested() when editOfficeLocationRequested != null:
return editOfficeLocationRequested(_that);case AttendanceEventMarkAttendanceRequested() when markAttendanceRequested != null:
return markAttendanceRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AttendanceEventStarted value)  started,required TResult Function( AttendanceEventPositionUpdated value)  positionUpdated,required TResult Function( AttendanceEventPositionUnavailable value)  positionUnavailable,required TResult Function( AttendanceEventSetOfficeLocationRequested value)  setOfficeLocationRequested,required TResult Function( AttendanceEventEditOfficeLocationRequested value)  editOfficeLocationRequested,required TResult Function( AttendanceEventMarkAttendanceRequested value)  markAttendanceRequested,}){
final _that = this;
switch (_that) {
case AttendanceEventStarted():
return started(_that);case AttendanceEventPositionUpdated():
return positionUpdated(_that);case AttendanceEventPositionUnavailable():
return positionUnavailable(_that);case AttendanceEventSetOfficeLocationRequested():
return setOfficeLocationRequested(_that);case AttendanceEventEditOfficeLocationRequested():
return editOfficeLocationRequested(_that);case AttendanceEventMarkAttendanceRequested():
return markAttendanceRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AttendanceEventStarted value)?  started,TResult? Function( AttendanceEventPositionUpdated value)?  positionUpdated,TResult? Function( AttendanceEventPositionUnavailable value)?  positionUnavailable,TResult? Function( AttendanceEventSetOfficeLocationRequested value)?  setOfficeLocationRequested,TResult? Function( AttendanceEventEditOfficeLocationRequested value)?  editOfficeLocationRequested,TResult? Function( AttendanceEventMarkAttendanceRequested value)?  markAttendanceRequested,}){
final _that = this;
switch (_that) {
case AttendanceEventStarted() when started != null:
return started(_that);case AttendanceEventPositionUpdated() when positionUpdated != null:
return positionUpdated(_that);case AttendanceEventPositionUnavailable() when positionUnavailable != null:
return positionUnavailable(_that);case AttendanceEventSetOfficeLocationRequested() when setOfficeLocationRequested != null:
return setOfficeLocationRequested(_that);case AttendanceEventEditOfficeLocationRequested() when editOfficeLocationRequested != null:
return editOfficeLocationRequested(_that);case AttendanceEventMarkAttendanceRequested() when markAttendanceRequested != null:
return markAttendanceRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( LocationFix fix)?  positionUpdated,TResult Function( String message)?  positionUnavailable,TResult Function()?  setOfficeLocationRequested,TResult Function( String password)?  editOfficeLocationRequested,TResult Function()?  markAttendanceRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AttendanceEventStarted() when started != null:
return started();case AttendanceEventPositionUpdated() when positionUpdated != null:
return positionUpdated(_that.fix);case AttendanceEventPositionUnavailable() when positionUnavailable != null:
return positionUnavailable(_that.message);case AttendanceEventSetOfficeLocationRequested() when setOfficeLocationRequested != null:
return setOfficeLocationRequested();case AttendanceEventEditOfficeLocationRequested() when editOfficeLocationRequested != null:
return editOfficeLocationRequested(_that.password);case AttendanceEventMarkAttendanceRequested() when markAttendanceRequested != null:
return markAttendanceRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( LocationFix fix)  positionUpdated,required TResult Function( String message)  positionUnavailable,required TResult Function()  setOfficeLocationRequested,required TResult Function( String password)  editOfficeLocationRequested,required TResult Function()  markAttendanceRequested,}) {final _that = this;
switch (_that) {
case AttendanceEventStarted():
return started();case AttendanceEventPositionUpdated():
return positionUpdated(_that.fix);case AttendanceEventPositionUnavailable():
return positionUnavailable(_that.message);case AttendanceEventSetOfficeLocationRequested():
return setOfficeLocationRequested();case AttendanceEventEditOfficeLocationRequested():
return editOfficeLocationRequested(_that.password);case AttendanceEventMarkAttendanceRequested():
return markAttendanceRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( LocationFix fix)?  positionUpdated,TResult? Function( String message)?  positionUnavailable,TResult? Function()?  setOfficeLocationRequested,TResult? Function( String password)?  editOfficeLocationRequested,TResult? Function()?  markAttendanceRequested,}) {final _that = this;
switch (_that) {
case AttendanceEventStarted() when started != null:
return started();case AttendanceEventPositionUpdated() when positionUpdated != null:
return positionUpdated(_that.fix);case AttendanceEventPositionUnavailable() when positionUnavailable != null:
return positionUnavailable(_that.message);case AttendanceEventSetOfficeLocationRequested() when setOfficeLocationRequested != null:
return setOfficeLocationRequested();case AttendanceEventEditOfficeLocationRequested() when editOfficeLocationRequested != null:
return editOfficeLocationRequested(_that.password);case AttendanceEventMarkAttendanceRequested() when markAttendanceRequested != null:
return markAttendanceRequested();case _:
  return null;

}
}

}

/// @nodoc


class AttendanceEventStarted implements AttendanceEvent {
  const AttendanceEventStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceEventStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AttendanceEvent.started()';
}


}




/// @nodoc


class AttendanceEventPositionUpdated implements AttendanceEvent {
  const AttendanceEventPositionUpdated(this.fix);
  

 final  LocationFix fix;

/// Create a copy of AttendanceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceEventPositionUpdatedCopyWith<AttendanceEventPositionUpdated> get copyWith => _$AttendanceEventPositionUpdatedCopyWithImpl<AttendanceEventPositionUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceEventPositionUpdated&&(identical(other.fix, fix) || other.fix == fix));
}


@override
int get hashCode => Object.hash(runtimeType,fix);

@override
String toString() {
  return 'AttendanceEvent.positionUpdated(fix: $fix)';
}


}

/// @nodoc
abstract mixin class $AttendanceEventPositionUpdatedCopyWith<$Res> implements $AttendanceEventCopyWith<$Res> {
  factory $AttendanceEventPositionUpdatedCopyWith(AttendanceEventPositionUpdated value, $Res Function(AttendanceEventPositionUpdated) _then) = _$AttendanceEventPositionUpdatedCopyWithImpl;
@useResult
$Res call({
 LocationFix fix
});


$LocationFixCopyWith<$Res> get fix;

}
/// @nodoc
class _$AttendanceEventPositionUpdatedCopyWithImpl<$Res>
    implements $AttendanceEventPositionUpdatedCopyWith<$Res> {
  _$AttendanceEventPositionUpdatedCopyWithImpl(this._self, this._then);

  final AttendanceEventPositionUpdated _self;
  final $Res Function(AttendanceEventPositionUpdated) _then;

/// Create a copy of AttendanceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? fix = null,}) {
  return _then(AttendanceEventPositionUpdated(
null == fix ? _self.fix : fix // ignore: cast_nullable_to_non_nullable
as LocationFix,
  ));
}

/// Create a copy of AttendanceEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationFixCopyWith<$Res> get fix {
  
  return $LocationFixCopyWith<$Res>(_self.fix, (value) {
    return _then(_self.copyWith(fix: value));
  });
}
}

/// @nodoc


class AttendanceEventPositionUnavailable implements AttendanceEvent {
  const AttendanceEventPositionUnavailable(this.message);
  

 final  String message;

/// Create a copy of AttendanceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceEventPositionUnavailableCopyWith<AttendanceEventPositionUnavailable> get copyWith => _$AttendanceEventPositionUnavailableCopyWithImpl<AttendanceEventPositionUnavailable>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceEventPositionUnavailable&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AttendanceEvent.positionUnavailable(message: $message)';
}


}

/// @nodoc
abstract mixin class $AttendanceEventPositionUnavailableCopyWith<$Res> implements $AttendanceEventCopyWith<$Res> {
  factory $AttendanceEventPositionUnavailableCopyWith(AttendanceEventPositionUnavailable value, $Res Function(AttendanceEventPositionUnavailable) _then) = _$AttendanceEventPositionUnavailableCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$AttendanceEventPositionUnavailableCopyWithImpl<$Res>
    implements $AttendanceEventPositionUnavailableCopyWith<$Res> {
  _$AttendanceEventPositionUnavailableCopyWithImpl(this._self, this._then);

  final AttendanceEventPositionUnavailable _self;
  final $Res Function(AttendanceEventPositionUnavailable) _then;

/// Create a copy of AttendanceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(AttendanceEventPositionUnavailable(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AttendanceEventSetOfficeLocationRequested implements AttendanceEvent {
  const AttendanceEventSetOfficeLocationRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceEventSetOfficeLocationRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AttendanceEvent.setOfficeLocationRequested()';
}


}




/// @nodoc


class AttendanceEventEditOfficeLocationRequested implements AttendanceEvent {
  const AttendanceEventEditOfficeLocationRequested(this.password);
  

 final  String password;

/// Create a copy of AttendanceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceEventEditOfficeLocationRequestedCopyWith<AttendanceEventEditOfficeLocationRequested> get copyWith => _$AttendanceEventEditOfficeLocationRequestedCopyWithImpl<AttendanceEventEditOfficeLocationRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceEventEditOfficeLocationRequested&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,password);

@override
String toString() {
  return 'AttendanceEvent.editOfficeLocationRequested(password: $password)';
}


}

/// @nodoc
abstract mixin class $AttendanceEventEditOfficeLocationRequestedCopyWith<$Res> implements $AttendanceEventCopyWith<$Res> {
  factory $AttendanceEventEditOfficeLocationRequestedCopyWith(AttendanceEventEditOfficeLocationRequested value, $Res Function(AttendanceEventEditOfficeLocationRequested) _then) = _$AttendanceEventEditOfficeLocationRequestedCopyWithImpl;
@useResult
$Res call({
 String password
});




}
/// @nodoc
class _$AttendanceEventEditOfficeLocationRequestedCopyWithImpl<$Res>
    implements $AttendanceEventEditOfficeLocationRequestedCopyWith<$Res> {
  _$AttendanceEventEditOfficeLocationRequestedCopyWithImpl(this._self, this._then);

  final AttendanceEventEditOfficeLocationRequested _self;
  final $Res Function(AttendanceEventEditOfficeLocationRequested) _then;

/// Create a copy of AttendanceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? password = null,}) {
  return _then(AttendanceEventEditOfficeLocationRequested(
null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AttendanceEventMarkAttendanceRequested implements AttendanceEvent {
  const AttendanceEventMarkAttendanceRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceEventMarkAttendanceRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AttendanceEvent.markAttendanceRequested()';
}


}




// dart format on
