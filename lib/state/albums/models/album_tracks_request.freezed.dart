// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'album_tracks_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AlbumTracksRequest {

 AlbumId get albumId; bool get sortByCreatedAt; DateSorting get dateSorting;
/// Create a copy of AlbumTracksRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlbumTracksRequestCopyWith<AlbumTracksRequest> get copyWith => _$AlbumTracksRequestCopyWithImpl<AlbumTracksRequest>(this as AlbumTracksRequest, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumTracksRequest&&(identical(other.albumId, albumId) || other.albumId == albumId)&&(identical(other.sortByCreatedAt, sortByCreatedAt) || other.sortByCreatedAt == sortByCreatedAt)&&(identical(other.dateSorting, dateSorting) || other.dateSorting == dateSorting));
}


@override
int get hashCode => Object.hash(runtimeType,albumId,sortByCreatedAt,dateSorting);

@override
String toString() {
  return 'AlbumTracksRequest(albumId: $albumId, sortByCreatedAt: $sortByCreatedAt, dateSorting: $dateSorting)';
}


}

/// @nodoc
abstract mixin class $AlbumTracksRequestCopyWith<$Res>  {
  factory $AlbumTracksRequestCopyWith(AlbumTracksRequest value, $Res Function(AlbumTracksRequest) _then) = _$AlbumTracksRequestCopyWithImpl;
@useResult
$Res call({
 AlbumId albumId, bool sortByCreatedAt, DateSorting dateSorting
});




}
/// @nodoc
class _$AlbumTracksRequestCopyWithImpl<$Res>
    implements $AlbumTracksRequestCopyWith<$Res> {
  _$AlbumTracksRequestCopyWithImpl(this._self, this._then);

  final AlbumTracksRequest _self;
  final $Res Function(AlbumTracksRequest) _then;

/// Create a copy of AlbumTracksRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? albumId = null,Object? sortByCreatedAt = null,Object? dateSorting = null,}) {
  return _then(_self.copyWith(
albumId: null == albumId ? _self.albumId : albumId // ignore: cast_nullable_to_non_nullable
as AlbumId,sortByCreatedAt: null == sortByCreatedAt ? _self.sortByCreatedAt : sortByCreatedAt // ignore: cast_nullable_to_non_nullable
as bool,dateSorting: null == dateSorting ? _self.dateSorting : dateSorting // ignore: cast_nullable_to_non_nullable
as DateSorting,
  ));
}

}


/// Adds pattern-matching-related methods to [AlbumTracksRequest].
extension AlbumTracksRequestPatterns on AlbumTracksRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlbumTracksRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlbumTracksRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlbumTracksRequest value)  $default,){
final _that = this;
switch (_that) {
case _AlbumTracksRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlbumTracksRequest value)?  $default,){
final _that = this;
switch (_that) {
case _AlbumTracksRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AlbumId albumId,  bool sortByCreatedAt,  DateSorting dateSorting)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlbumTracksRequest() when $default != null:
return $default(_that.albumId,_that.sortByCreatedAt,_that.dateSorting);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AlbumId albumId,  bool sortByCreatedAt,  DateSorting dateSorting)  $default,) {final _that = this;
switch (_that) {
case _AlbumTracksRequest():
return $default(_that.albumId,_that.sortByCreatedAt,_that.dateSorting);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AlbumId albumId,  bool sortByCreatedAt,  DateSorting dateSorting)?  $default,) {final _that = this;
switch (_that) {
case _AlbumTracksRequest() when $default != null:
return $default(_that.albumId,_that.sortByCreatedAt,_that.dateSorting);case _:
  return null;

}
}

}

/// @nodoc


class _AlbumTracksRequest implements AlbumTracksRequest {
  const _AlbumTracksRequest({required this.albumId, this.sortByCreatedAt = true, this.dateSorting = DateSorting.newestOnTop});
  

@override final  AlbumId albumId;
@override@JsonKey() final  bool sortByCreatedAt;
@override@JsonKey() final  DateSorting dateSorting;

/// Create a copy of AlbumTracksRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlbumTracksRequestCopyWith<_AlbumTracksRequest> get copyWith => __$AlbumTracksRequestCopyWithImpl<_AlbumTracksRequest>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlbumTracksRequest&&(identical(other.albumId, albumId) || other.albumId == albumId)&&(identical(other.sortByCreatedAt, sortByCreatedAt) || other.sortByCreatedAt == sortByCreatedAt)&&(identical(other.dateSorting, dateSorting) || other.dateSorting == dateSorting));
}


@override
int get hashCode => Object.hash(runtimeType,albumId,sortByCreatedAt,dateSorting);

@override
String toString() {
  return 'AlbumTracksRequest(albumId: $albumId, sortByCreatedAt: $sortByCreatedAt, dateSorting: $dateSorting)';
}


}

/// @nodoc
abstract mixin class _$AlbumTracksRequestCopyWith<$Res> implements $AlbumTracksRequestCopyWith<$Res> {
  factory _$AlbumTracksRequestCopyWith(_AlbumTracksRequest value, $Res Function(_AlbumTracksRequest) _then) = __$AlbumTracksRequestCopyWithImpl;
@override @useResult
$Res call({
 AlbumId albumId, bool sortByCreatedAt, DateSorting dateSorting
});




}
/// @nodoc
class __$AlbumTracksRequestCopyWithImpl<$Res>
    implements _$AlbumTracksRequestCopyWith<$Res> {
  __$AlbumTracksRequestCopyWithImpl(this._self, this._then);

  final _AlbumTracksRequest _self;
  final $Res Function(_AlbumTracksRequest) _then;

/// Create a copy of AlbumTracksRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? albumId = null,Object? sortByCreatedAt = null,Object? dateSorting = null,}) {
  return _then(_AlbumTracksRequest(
albumId: null == albumId ? _self.albumId : albumId // ignore: cast_nullable_to_non_nullable
as AlbumId,sortByCreatedAt: null == sortByCreatedAt ? _self.sortByCreatedAt : sortByCreatedAt // ignore: cast_nullable_to_non_nullable
as bool,dateSorting: null == dateSorting ? _self.dateSorting : dateSorting // ignore: cast_nullable_to_non_nullable
as DateSorting,
  ));
}


}

// dart format on
