// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'track_comments_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrackCommentsRequest {

 TrackId get trackId; bool get sortByCreatedAt; DateSorting get dateSorting; int? get limit;
/// Create a copy of TrackCommentsRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackCommentsRequestCopyWith<TrackCommentsRequest> get copyWith => _$TrackCommentsRequestCopyWithImpl<TrackCommentsRequest>(this as TrackCommentsRequest, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackCommentsRequest&&(identical(other.trackId, trackId) || other.trackId == trackId)&&(identical(other.sortByCreatedAt, sortByCreatedAt) || other.sortByCreatedAt == sortByCreatedAt)&&(identical(other.dateSorting, dateSorting) || other.dateSorting == dateSorting)&&(identical(other.limit, limit) || other.limit == limit));
}


@override
int get hashCode => Object.hash(runtimeType,trackId,sortByCreatedAt,dateSorting,limit);

@override
String toString() {
  return 'TrackCommentsRequest(trackId: $trackId, sortByCreatedAt: $sortByCreatedAt, dateSorting: $dateSorting, limit: $limit)';
}


}

/// @nodoc
abstract mixin class $TrackCommentsRequestCopyWith<$Res>  {
  factory $TrackCommentsRequestCopyWith(TrackCommentsRequest value, $Res Function(TrackCommentsRequest) _then) = _$TrackCommentsRequestCopyWithImpl;
@useResult
$Res call({
 TrackId trackId, bool sortByCreatedAt, DateSorting dateSorting, int? limit
});




}
/// @nodoc
class _$TrackCommentsRequestCopyWithImpl<$Res>
    implements $TrackCommentsRequestCopyWith<$Res> {
  _$TrackCommentsRequestCopyWithImpl(this._self, this._then);

  final TrackCommentsRequest _self;
  final $Res Function(TrackCommentsRequest) _then;

/// Create a copy of TrackCommentsRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? trackId = null,Object? sortByCreatedAt = null,Object? dateSorting = null,Object? limit = freezed,}) {
  return _then(_self.copyWith(
trackId: null == trackId ? _self.trackId : trackId // ignore: cast_nullable_to_non_nullable
as TrackId,sortByCreatedAt: null == sortByCreatedAt ? _self.sortByCreatedAt : sortByCreatedAt // ignore: cast_nullable_to_non_nullable
as bool,dateSorting: null == dateSorting ? _self.dateSorting : dateSorting // ignore: cast_nullable_to_non_nullable
as DateSorting,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackCommentsRequest].
extension TrackCommentsRequestPatterns on TrackCommentsRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackCommentsRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackCommentsRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackCommentsRequest value)  $default,){
final _that = this;
switch (_that) {
case _TrackCommentsRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackCommentsRequest value)?  $default,){
final _that = this;
switch (_that) {
case _TrackCommentsRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TrackId trackId,  bool sortByCreatedAt,  DateSorting dateSorting,  int? limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackCommentsRequest() when $default != null:
return $default(_that.trackId,_that.sortByCreatedAt,_that.dateSorting,_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TrackId trackId,  bool sortByCreatedAt,  DateSorting dateSorting,  int? limit)  $default,) {final _that = this;
switch (_that) {
case _TrackCommentsRequest():
return $default(_that.trackId,_that.sortByCreatedAt,_that.dateSorting,_that.limit);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TrackId trackId,  bool sortByCreatedAt,  DateSorting dateSorting,  int? limit)?  $default,) {final _that = this;
switch (_that) {
case _TrackCommentsRequest() when $default != null:
return $default(_that.trackId,_that.sortByCreatedAt,_that.dateSorting,_that.limit);case _:
  return null;

}
}

}

/// @nodoc


class _TrackCommentsRequest implements TrackCommentsRequest {
  const _TrackCommentsRequest({required this.trackId, this.sortByCreatedAt = true, this.dateSorting = DateSorting.newestOnTop, this.limit});
  

@override final  TrackId trackId;
@override@JsonKey() final  bool sortByCreatedAt;
@override@JsonKey() final  DateSorting dateSorting;
@override final  int? limit;

/// Create a copy of TrackCommentsRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackCommentsRequestCopyWith<_TrackCommentsRequest> get copyWith => __$TrackCommentsRequestCopyWithImpl<_TrackCommentsRequest>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackCommentsRequest&&(identical(other.trackId, trackId) || other.trackId == trackId)&&(identical(other.sortByCreatedAt, sortByCreatedAt) || other.sortByCreatedAt == sortByCreatedAt)&&(identical(other.dateSorting, dateSorting) || other.dateSorting == dateSorting)&&(identical(other.limit, limit) || other.limit == limit));
}


@override
int get hashCode => Object.hash(runtimeType,trackId,sortByCreatedAt,dateSorting,limit);

@override
String toString() {
  return 'TrackCommentsRequest(trackId: $trackId, sortByCreatedAt: $sortByCreatedAt, dateSorting: $dateSorting, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$TrackCommentsRequestCopyWith<$Res> implements $TrackCommentsRequestCopyWith<$Res> {
  factory _$TrackCommentsRequestCopyWith(_TrackCommentsRequest value, $Res Function(_TrackCommentsRequest) _then) = __$TrackCommentsRequestCopyWithImpl;
@override @useResult
$Res call({
 TrackId trackId, bool sortByCreatedAt, DateSorting dateSorting, int? limit
});




}
/// @nodoc
class __$TrackCommentsRequestCopyWithImpl<$Res>
    implements _$TrackCommentsRequestCopyWith<$Res> {
  __$TrackCommentsRequestCopyWithImpl(this._self, this._then);

  final _TrackCommentsRequest _self;
  final $Res Function(_TrackCommentsRequest) _then;

/// Create a copy of TrackCommentsRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? trackId = null,Object? sortByCreatedAt = null,Object? dateSorting = null,Object? limit = freezed,}) {
  return _then(_TrackCommentsRequest(
trackId: null == trackId ? _self.trackId : trackId // ignore: cast_nullable_to_non_nullable
as TrackId,sortByCreatedAt: null == sortByCreatedAt ? _self.sortByCreatedAt : sortByCreatedAt // ignore: cast_nullable_to_non_nullable
as bool,dateSorting: null == dateSorting ? _self.dateSorting : dateSorting // ignore: cast_nullable_to_non_nullable
as DateSorting,limit: freezed == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
