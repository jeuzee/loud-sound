// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'album_with_tracks.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AlbumWithTracks {

 Album get album; Iterable<Track> get tracks;
/// Create a copy of AlbumWithTracks
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlbumWithTracksCopyWith<AlbumWithTracks> get copyWith => _$AlbumWithTracksCopyWithImpl<AlbumWithTracks>(this as AlbumWithTracks, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlbumWithTracks&&(identical(other.album, album) || other.album == album)&&const DeepCollectionEquality().equals(other.tracks, tracks));
}


@override
int get hashCode => Object.hash(runtimeType,album,const DeepCollectionEquality().hash(tracks));

@override
String toString() {
  return 'AlbumWithTracks(album: $album, tracks: $tracks)';
}


}

/// @nodoc
abstract mixin class $AlbumWithTracksCopyWith<$Res>  {
  factory $AlbumWithTracksCopyWith(AlbumWithTracks value, $Res Function(AlbumWithTracks) _then) = _$AlbumWithTracksCopyWithImpl;
@useResult
$Res call({
 Album album, Iterable<Track> tracks
});


$AlbumCopyWith<$Res> get album;

}
/// @nodoc
class _$AlbumWithTracksCopyWithImpl<$Res>
    implements $AlbumWithTracksCopyWith<$Res> {
  _$AlbumWithTracksCopyWithImpl(this._self, this._then);

  final AlbumWithTracks _self;
  final $Res Function(AlbumWithTracks) _then;

/// Create a copy of AlbumWithTracks
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? album = null,Object? tracks = null,}) {
  return _then(_self.copyWith(
album: null == album ? _self.album : album // ignore: cast_nullable_to_non_nullable
as Album,tracks: null == tracks ? _self.tracks : tracks // ignore: cast_nullable_to_non_nullable
as Iterable<Track>,
  ));
}
/// Create a copy of AlbumWithTracks
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AlbumCopyWith<$Res> get album {
  
  return $AlbumCopyWith<$Res>(_self.album, (value) {
    return _then(_self.copyWith(album: value));
  });
}
}


/// Adds pattern-matching-related methods to [AlbumWithTracks].
extension AlbumWithTracksPatterns on AlbumWithTracks {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlbumWithTracks value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlbumWithTracks() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlbumWithTracks value)  $default,){
final _that = this;
switch (_that) {
case _AlbumWithTracks():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlbumWithTracks value)?  $default,){
final _that = this;
switch (_that) {
case _AlbumWithTracks() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Album album,  Iterable<Track> tracks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlbumWithTracks() when $default != null:
return $default(_that.album,_that.tracks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Album album,  Iterable<Track> tracks)  $default,) {final _that = this;
switch (_that) {
case _AlbumWithTracks():
return $default(_that.album,_that.tracks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Album album,  Iterable<Track> tracks)?  $default,) {final _that = this;
switch (_that) {
case _AlbumWithTracks() when $default != null:
return $default(_that.album,_that.tracks);case _:
  return null;

}
}

}

/// @nodoc


class _AlbumWithTracks implements AlbumWithTracks {
  const _AlbumWithTracks({required this.album, required this.tracks});
  

@override final  Album album;
@override final  Iterable<Track> tracks;

/// Create a copy of AlbumWithTracks
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlbumWithTracksCopyWith<_AlbumWithTracks> get copyWith => __$AlbumWithTracksCopyWithImpl<_AlbumWithTracks>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlbumWithTracks&&(identical(other.album, album) || other.album == album)&&const DeepCollectionEquality().equals(other.tracks, tracks));
}


@override
int get hashCode => Object.hash(runtimeType,album,const DeepCollectionEquality().hash(tracks));

@override
String toString() {
  return 'AlbumWithTracks(album: $album, tracks: $tracks)';
}


}

/// @nodoc
abstract mixin class _$AlbumWithTracksCopyWith<$Res> implements $AlbumWithTracksCopyWith<$Res> {
  factory _$AlbumWithTracksCopyWith(_AlbumWithTracks value, $Res Function(_AlbumWithTracks) _then) = __$AlbumWithTracksCopyWithImpl;
@override @useResult
$Res call({
 Album album, Iterable<Track> tracks
});


@override $AlbumCopyWith<$Res> get album;

}
/// @nodoc
class __$AlbumWithTracksCopyWithImpl<$Res>
    implements _$AlbumWithTracksCopyWith<$Res> {
  __$AlbumWithTracksCopyWithImpl(this._self, this._then);

  final _AlbumWithTracks _self;
  final $Res Function(_AlbumWithTracks) _then;

/// Create a copy of AlbumWithTracks
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? album = null,Object? tracks = null,}) {
  return _then(_AlbumWithTracks(
album: null == album ? _self.album : album // ignore: cast_nullable_to_non_nullable
as Album,tracks: null == tracks ? _self.tracks : tracks // ignore: cast_nullable_to_non_nullable
as Iterable<Track>,
  ));
}

/// Create a copy of AlbumWithTracks
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AlbumCopyWith<$Res> get album {
  
  return $AlbumCopyWith<$Res>(_self.album, (value) {
    return _then(_self.copyWith(album: value));
  });
}
}

// dart format on
