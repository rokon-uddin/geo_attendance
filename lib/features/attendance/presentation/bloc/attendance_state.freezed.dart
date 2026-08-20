// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AttendanceState {

 bool get isLoading; OfficeLocation? get officeLocation; LocationFix? get currentFix; double? get distanceMeters; AttendanceRecord? get todayRecord; AttendanceBlockReason get blockReason; bool get isMarking; bool get isSavingOfficeLocation; String? get officeLocationError; String? get markAttendanceError; String? get error;
/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceStateCopyWith<AttendanceState> get copyWith => _$AttendanceStateCopyWithImpl<AttendanceState>(this as AttendanceState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.officeLocation, officeLocation) || other.officeLocation == officeLocation)&&(identical(other.currentFix, currentFix) || other.currentFix == currentFix)&&(identical(other.distanceMeters, distanceMeters) || other.distanceMeters == distanceMeters)&&(identical(other.todayRecord, todayRecord) || other.todayRecord == todayRecord)&&(identical(other.blockReason, blockReason) || other.blockReason == blockReason)&&(identical(other.isMarking, isMarking) || other.isMarking == isMarking)&&(identical(other.isSavingOfficeLocation, isSavingOfficeLocation) || other.isSavingOfficeLocation == isSavingOfficeLocation)&&(identical(other.officeLocationError, officeLocationError) || other.officeLocationError == officeLocationError)&&(identical(other.markAttendanceError, markAttendanceError) || other.markAttendanceError == markAttendanceError)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,officeLocation,currentFix,distanceMeters,todayRecord,blockReason,isMarking,isSavingOfficeLocation,officeLocationError,markAttendanceError,error);

@override
String toString() {
  return 'AttendanceState(isLoading: $isLoading, officeLocation: $officeLocation, currentFix: $currentFix, distanceMeters: $distanceMeters, todayRecord: $todayRecord, blockReason: $blockReason, isMarking: $isMarking, isSavingOfficeLocation: $isSavingOfficeLocation, officeLocationError: $officeLocationError, markAttendanceError: $markAttendanceError, error: $error)';
}


}

/// @nodoc
abstract mixin class $AttendanceStateCopyWith<$Res>  {
  factory $AttendanceStateCopyWith(AttendanceState value, $Res Function(AttendanceState) _then) = _$AttendanceStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, OfficeLocation? officeLocation, LocationFix? currentFix, double? distanceMeters, AttendanceRecord? todayRecord, AttendanceBlockReason blockReason, bool isMarking, bool isSavingOfficeLocation, String? officeLocationError, String? markAttendanceError, String? error
});


$OfficeLocationCopyWith<$Res>? get officeLocation;$LocationFixCopyWith<$Res>? get currentFix;$AttendanceRecordCopyWith<$Res>? get todayRecord;

}
/// @nodoc
class _$AttendanceStateCopyWithImpl<$Res>
    implements $AttendanceStateCopyWith<$Res> {
  _$AttendanceStateCopyWithImpl(this._self, this._then);

  final AttendanceState _self;
  final $Res Function(AttendanceState) _then;

/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? officeLocation = freezed,Object? currentFix = freezed,Object? distanceMeters = freezed,Object? todayRecord = freezed,Object? blockReason = null,Object? isMarking = null,Object? isSavingOfficeLocation = null,Object? officeLocationError = freezed,Object? markAttendanceError = freezed,Object? error = freezed,}) {
  return _then(AttendanceState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,officeLocation: freezed == officeLocation ? _self.officeLocation : officeLocation // ignore: cast_nullable_to_non_nullable
as OfficeLocation?,currentFix: freezed == currentFix ? _self.currentFix : currentFix // ignore: cast_nullable_to_non_nullable
as LocationFix?,distanceMeters: freezed == distanceMeters ? _self.distanceMeters : distanceMeters // ignore: cast_nullable_to_non_nullable
as double?,todayRecord: freezed == todayRecord ? _self.todayRecord : todayRecord // ignore: cast_nullable_to_non_nullable
as AttendanceRecord?,blockReason: null == blockReason ? _self.blockReason : blockReason // ignore: cast_nullable_to_non_nullable
as AttendanceBlockReason,isMarking: null == isMarking ? _self.isMarking : isMarking // ignore: cast_nullable_to_non_nullable
as bool,isSavingOfficeLocation: null == isSavingOfficeLocation ? _self.isSavingOfficeLocation : isSavingOfficeLocation // ignore: cast_nullable_to_non_nullable
as bool,officeLocationError: freezed == officeLocationError ? _self.officeLocationError : officeLocationError // ignore: cast_nullable_to_non_nullable
as String?,markAttendanceError: freezed == markAttendanceError ? _self.markAttendanceError : markAttendanceError // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfficeLocationCopyWith<$Res>? get officeLocation {
    if (_self.officeLocation == null) {
    return null;
  }

  return $OfficeLocationCopyWith<$Res>(_self.officeLocation!, (value) {
    return _then(_self.copyWith(officeLocation: value));
  });
}/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationFixCopyWith<$Res>? get currentFix {
    if (_self.currentFix == null) {
    return null;
  }

  return $LocationFixCopyWith<$Res>(_self.currentFix!, (value) {
    return _then(_self.copyWith(currentFix: value));
  });
}/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttendanceRecordCopyWith<$Res>? get todayRecord {
    if (_self.todayRecord == null) {
    return null;
  }

  return $AttendanceRecordCopyWith<$Res>(_self.todayRecord!, (value) {
    return _then(_self.copyWith(todayRecord: value));
  });
}
}


/// Adds pattern-matching-related methods to [AttendanceState].
extension AttendanceStatePatterns on AttendanceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendanceState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendanceState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendanceState value)  $default,){
final _that = this;
switch (_that) {
case _AttendanceState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendanceState value)?  $default,){
final _that = this;
switch (_that) {
case _AttendanceState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  OfficeLocation? officeLocation,  LocationFix? currentFix,  double? distanceMeters,  AttendanceRecord? todayRecord,  AttendanceBlockReason blockReason,  bool isMarking,  bool isSavingOfficeLocation,  String? officeLocationError,  String? markAttendanceError,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendanceState() when $default != null:
return $default(_that.isLoading,_that.officeLocation,_that.currentFix,_that.distanceMeters,_that.todayRecord,_that.blockReason,_that.isMarking,_that.isSavingOfficeLocation,_that.officeLocationError,_that.markAttendanceError,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  OfficeLocation? officeLocation,  LocationFix? currentFix,  double? distanceMeters,  AttendanceRecord? todayRecord,  AttendanceBlockReason blockReason,  bool isMarking,  bool isSavingOfficeLocation,  String? officeLocationError,  String? markAttendanceError,  String? error)  $default,) {final _that = this;
switch (_that) {
case _AttendanceState():
return $default(_that.isLoading,_that.officeLocation,_that.currentFix,_that.distanceMeters,_that.todayRecord,_that.blockReason,_that.isMarking,_that.isSavingOfficeLocation,_that.officeLocationError,_that.markAttendanceError,_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  OfficeLocation? officeLocation,  LocationFix? currentFix,  double? distanceMeters,  AttendanceRecord? todayRecord,  AttendanceBlockReason blockReason,  bool isMarking,  bool isSavingOfficeLocation,  String? officeLocationError,  String? markAttendanceError,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _AttendanceState() when $default != null:
return $default(_that.isLoading,_that.officeLocation,_that.currentFix,_that.distanceMeters,_that.todayRecord,_that.blockReason,_that.isMarking,_that.isSavingOfficeLocation,_that.officeLocationError,_that.markAttendanceError,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _AttendanceState extends AttendanceState {
  const _AttendanceState({this.isLoading = true, this.officeLocation, this.currentFix, this.distanceMeters, this.todayRecord, this.blockReason = AttendanceBlockReason.officeLocationNotSet, this.isMarking = false, this.isSavingOfficeLocation = false, this.officeLocationError, this.markAttendanceError, this.error}): super._();
  

@override@JsonKey() final  bool isLoading;
@override final  OfficeLocation? officeLocation;
@override final  LocationFix? currentFix;
@override final  double? distanceMeters;
@override final  AttendanceRecord? todayRecord;
@override@JsonKey() final  AttendanceBlockReason blockReason;
@override@JsonKey() final  bool isMarking;
@override@JsonKey() final  bool isSavingOfficeLocation;
@override final  String? officeLocationError;
@override final  String? markAttendanceError;
@override final  String? error;

/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceStateCopyWith<_AttendanceState> get copyWith => __$AttendanceStateCopyWithImpl<_AttendanceState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendanceState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.officeLocation, officeLocation) || other.officeLocation == officeLocation)&&(identical(other.currentFix, currentFix) || other.currentFix == currentFix)&&(identical(other.distanceMeters, distanceMeters) || other.distanceMeters == distanceMeters)&&(identical(other.todayRecord, todayRecord) || other.todayRecord == todayRecord)&&(identical(other.blockReason, blockReason) || other.blockReason == blockReason)&&(identical(other.isMarking, isMarking) || other.isMarking == isMarking)&&(identical(other.isSavingOfficeLocation, isSavingOfficeLocation) || other.isSavingOfficeLocation == isSavingOfficeLocation)&&(identical(other.officeLocationError, officeLocationError) || other.officeLocationError == officeLocationError)&&(identical(other.markAttendanceError, markAttendanceError) || other.markAttendanceError == markAttendanceError)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,officeLocation,currentFix,distanceMeters,todayRecord,blockReason,isMarking,isSavingOfficeLocation,officeLocationError,markAttendanceError,error);

@override
String toString() {
  return 'AttendanceState(isLoading: $isLoading, officeLocation: $officeLocation, currentFix: $currentFix, distanceMeters: $distanceMeters, todayRecord: $todayRecord, blockReason: $blockReason, isMarking: $isMarking, isSavingOfficeLocation: $isSavingOfficeLocation, officeLocationError: $officeLocationError, markAttendanceError: $markAttendanceError, error: $error)';
}


}

/// @nodoc
abstract mixin class _$AttendanceStateCopyWith<$Res> implements $AttendanceStateCopyWith<$Res> {
  factory _$AttendanceStateCopyWith(_AttendanceState value, $Res Function(_AttendanceState) _then) = __$AttendanceStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, OfficeLocation? officeLocation, LocationFix? currentFix, double? distanceMeters, AttendanceRecord? todayRecord, AttendanceBlockReason blockReason, bool isMarking, bool isSavingOfficeLocation, String? officeLocationError, String? markAttendanceError, String? error
});


@override $OfficeLocationCopyWith<$Res>? get officeLocation;@override $LocationFixCopyWith<$Res>? get currentFix;@override $AttendanceRecordCopyWith<$Res>? get todayRecord;

}
/// @nodoc
class __$AttendanceStateCopyWithImpl<$Res>
    implements _$AttendanceStateCopyWith<$Res> {
  __$AttendanceStateCopyWithImpl(this._self, this._then);

  final _AttendanceState _self;
  final $Res Function(_AttendanceState) _then;

/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? officeLocation = freezed,Object? currentFix = freezed,Object? distanceMeters = freezed,Object? todayRecord = freezed,Object? blockReason = null,Object? isMarking = null,Object? isSavingOfficeLocation = null,Object? officeLocationError = freezed,Object? markAttendanceError = freezed,Object? error = freezed,}) {
  return _then(_AttendanceState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,officeLocation: freezed == officeLocation ? _self.officeLocation : officeLocation // ignore: cast_nullable_to_non_nullable
as OfficeLocation?,currentFix: freezed == currentFix ? _self.currentFix : currentFix // ignore: cast_nullable_to_non_nullable
as LocationFix?,distanceMeters: freezed == distanceMeters ? _self.distanceMeters : distanceMeters // ignore: cast_nullable_to_non_nullable
as double?,todayRecord: freezed == todayRecord ? _self.todayRecord : todayRecord // ignore: cast_nullable_to_non_nullable
as AttendanceRecord?,blockReason: null == blockReason ? _self.blockReason : blockReason // ignore: cast_nullable_to_non_nullable
as AttendanceBlockReason,isMarking: null == isMarking ? _self.isMarking : isMarking // ignore: cast_nullable_to_non_nullable
as bool,isSavingOfficeLocation: null == isSavingOfficeLocation ? _self.isSavingOfficeLocation : isSavingOfficeLocation // ignore: cast_nullable_to_non_nullable
as bool,officeLocationError: freezed == officeLocationError ? _self.officeLocationError : officeLocationError // ignore: cast_nullable_to_non_nullable
as String?,markAttendanceError: freezed == markAttendanceError ? _self.markAttendanceError : markAttendanceError // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OfficeLocationCopyWith<$Res>? get officeLocation {
    if (_self.officeLocation == null) {
    return null;
  }

  return $OfficeLocationCopyWith<$Res>(_self.officeLocation!, (value) {
    return _then(_self.copyWith(officeLocation: value));
  });
}/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationFixCopyWith<$Res>? get currentFix {
    if (_self.currentFix == null) {
    return null;
  }

  return $LocationFixCopyWith<$Res>(_self.currentFix!, (value) {
    return _then(_self.copyWith(currentFix: value));
  });
}/// Create a copy of AttendanceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AttendanceRecordCopyWith<$Res>? get todayRecord {
    if (_self.todayRecord == null) {
    return null;
  }

  return $AttendanceRecordCopyWith<$Res>(_self.todayRecord!, (value) {
    return _then(_self.copyWith(todayRecord: value));
  });
}
}

// dart format on
