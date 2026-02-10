// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'track_playing_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrackPlayingState {

 PlayButtonState get playButtonState; RepeatButtonState get repeatButtonState; ProgressBarState get progress; List<Track> get playlist; TrackId? get currentTrack; AlbumId? get albumId; PlaylistId? get playlistId; bool get isShuffleEnabled; bool get isFirst; bool get isLast;
/// Create a copy of TrackPlayingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackPlayingStateCopyWith<TrackPlayingState> get copyWith => _$TrackPlayingStateCopyWithImpl<TrackPlayingState>(this as TrackPlayingState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackPlayingState&&(identical(other.playButtonState, playButtonState) || other.playButtonState == playButtonState)&&(identical(other.repeatButtonState, repeatButtonState) || other.repeatButtonState == repeatButtonState)&&(identical(other.progress, progress) || other.progress == progress)&&const DeepCollectionEquality().equals(other.playlist, playlist)&&(identical(other.currentTrack, currentTrack) || other.currentTrack == currentTrack)&&(identical(other.albumId, albumId) || other.albumId == albumId)&&(identical(other.playlistId, playlistId) || other.playlistId == playlistId)&&(identical(other.isShuffleEnabled, isShuffleEnabled) || other.isShuffleEnabled == isShuffleEnabled)&&(identical(other.isFirst, isFirst) || other.isFirst == isFirst)&&(identical(other.isLast, isLast) || other.isLast == isLast));
}


@override
int get hashCode => Object.hash(runtimeType,playButtonState,repeatButtonState,progress,const DeepCollectionEquality().hash(playlist),currentTrack,albumId,playlistId,isShuffleEnabled,isFirst,isLast);

@override
String toString() {
  return 'TrackPlayingState(playButtonState: $playButtonState, repeatButtonState: $repeatButtonState, progress: $progress, playlist: $playlist, currentTrack: $currentTrack, albumId: $albumId, playlistId: $playlistId, isShuffleEnabled: $isShuffleEnabled, isFirst: $isFirst, isLast: $isLast)';
}


}

/// @nodoc
abstract mixin class $TrackPlayingStateCopyWith<$Res>  {
  factory $TrackPlayingStateCopyWith(TrackPlayingState value, $Res Function(TrackPlayingState) _then) = _$TrackPlayingStateCopyWithImpl;
@useResult
$Res call({
 PlayButtonState playButtonState, RepeatButtonState repeatButtonState, ProgressBarState progress, List<Track> playlist, TrackId? currentTrack, AlbumId? albumId, PlaylistId? playlistId, bool isShuffleEnabled, bool isFirst, bool isLast
});


$ProgressBarStateCopyWith<$Res> get progress;

}
/// @nodoc
class _$TrackPlayingStateCopyWithImpl<$Res>
    implements $TrackPlayingStateCopyWith<$Res> {
  _$TrackPlayingStateCopyWithImpl(this._self, this._then);

  final TrackPlayingState _self;
  final $Res Function(TrackPlayingState) _then;

/// Create a copy of TrackPlayingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? playButtonState = null,Object? repeatButtonState = null,Object? progress = null,Object? playlist = null,Object? currentTrack = freezed,Object? albumId = freezed,Object? playlistId = freezed,Object? isShuffleEnabled = null,Object? isFirst = null,Object? isLast = null,}) {
  return _then(_self.copyWith(
playButtonState: null == playButtonState ? _self.playButtonState : playButtonState // ignore: cast_nullable_to_non_nullable
as PlayButtonState,repeatButtonState: null == repeatButtonState ? _self.repeatButtonState : repeatButtonState // ignore: cast_nullable_to_non_nullable
as RepeatButtonState,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ProgressBarState,playlist: null == playlist ? _self.playlist : playlist // ignore: cast_nullable_to_non_nullable
as List<Track>,currentTrack: freezed == currentTrack ? _self.currentTrack : currentTrack // ignore: cast_nullable_to_non_nullable
as TrackId?,albumId: freezed == albumId ? _self.albumId : albumId // ignore: cast_nullable_to_non_nullable
as AlbumId?,playlistId: freezed == playlistId ? _self.playlistId : playlistId // ignore: cast_nullable_to_non_nullable
as PlaylistId?,isShuffleEnabled: null == isShuffleEnabled ? _self.isShuffleEnabled : isShuffleEnabled // ignore: cast_nullable_to_non_nullable
as bool,isFirst: null == isFirst ? _self.isFirst : isFirst // ignore: cast_nullable_to_non_nullable
as bool,isLast: null == isLast ? _self.isLast : isLast // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of TrackPlayingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProgressBarStateCopyWith<$Res> get progress {
  
  return $ProgressBarStateCopyWith<$Res>(_self.progress, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}


/// Adds pattern-matching-related methods to [TrackPlayingState].
extension TrackPlayingStatePatterns on TrackPlayingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackPlayingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackPlayingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackPlayingState value)  $default,){
final _that = this;
switch (_that) {
case _TrackPlayingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackPlayingState value)?  $default,){
final _that = this;
switch (_that) {
case _TrackPlayingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PlayButtonState playButtonState,  RepeatButtonState repeatButtonState,  ProgressBarState progress,  List<Track> playlist,  TrackId? currentTrack,  AlbumId? albumId,  PlaylistId? playlistId,  bool isShuffleEnabled,  bool isFirst,  bool isLast)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackPlayingState() when $default != null:
return $default(_that.playButtonState,_that.repeatButtonState,_that.progress,_that.playlist,_that.currentTrack,_that.albumId,_that.playlistId,_that.isShuffleEnabled,_that.isFirst,_that.isLast);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PlayButtonState playButtonState,  RepeatButtonState repeatButtonState,  ProgressBarState progress,  List<Track> playlist,  TrackId? currentTrack,  AlbumId? albumId,  PlaylistId? playlistId,  bool isShuffleEnabled,  bool isFirst,  bool isLast)  $default,) {final _that = this;
switch (_that) {
case _TrackPlayingState():
return $default(_that.playButtonState,_that.repeatButtonState,_that.progress,_that.playlist,_that.currentTrack,_that.albumId,_that.playlistId,_that.isShuffleEnabled,_that.isFirst,_that.isLast);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PlayButtonState playButtonState,  RepeatButtonState repeatButtonState,  ProgressBarState progress,  List<Track> playlist,  TrackId? currentTrack,  AlbumId? albumId,  PlaylistId? playlistId,  bool isShuffleEnabled,  bool isFirst,  bool isLast)?  $default,) {final _that = this;
switch (_that) {
case _TrackPlayingState() when $default != null:
return $default(_that.playButtonState,_that.repeatButtonState,_that.progress,_that.playlist,_that.currentTrack,_that.albumId,_that.playlistId,_that.isShuffleEnabled,_that.isFirst,_that.isLast);case _:
  return null;

}
}

}

/// @nodoc


class _TrackPlayingState implements TrackPlayingState {
  const _TrackPlayingState({required this.playButtonState, required this.repeatButtonState, required this.progress, required final  List<Track> playlist, this.currentTrack, this.albumId, this.playlistId, required this.isShuffleEnabled, required this.isFirst, required this.isLast}): _playlist = playlist;
  

@override final  PlayButtonState playButtonState;
@override final  RepeatButtonState repeatButtonState;
@override final  ProgressBarState progress;
 final  List<Track> _playlist;
@override List<Track> get playlist {
  if (_playlist is EqualUnmodifiableListView) return _playlist;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_playlist);
}

@override final  TrackId? currentTrack;
@override final  AlbumId? albumId;
@override final  PlaylistId? playlistId;
@override final  bool isShuffleEnabled;
@override final  bool isFirst;
@override final  bool isLast;

/// Create a copy of TrackPlayingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackPlayingStateCopyWith<_TrackPlayingState> get copyWith => __$TrackPlayingStateCopyWithImpl<_TrackPlayingState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackPlayingState&&(identical(other.playButtonState, playButtonState) || other.playButtonState == playButtonState)&&(identical(other.repeatButtonState, repeatButtonState) || other.repeatButtonState == repeatButtonState)&&(identical(other.progress, progress) || other.progress == progress)&&const DeepCollectionEquality().equals(other._playlist, _playlist)&&(identical(other.currentTrack, currentTrack) || other.currentTrack == currentTrack)&&(identical(other.albumId, albumId) || other.albumId == albumId)&&(identical(other.playlistId, playlistId) || other.playlistId == playlistId)&&(identical(other.isShuffleEnabled, isShuffleEnabled) || other.isShuffleEnabled == isShuffleEnabled)&&(identical(other.isFirst, isFirst) || other.isFirst == isFirst)&&(identical(other.isLast, isLast) || other.isLast == isLast));
}


@override
int get hashCode => Object.hash(runtimeType,playButtonState,repeatButtonState,progress,const DeepCollectionEquality().hash(_playlist),currentTrack,albumId,playlistId,isShuffleEnabled,isFirst,isLast);

@override
String toString() {
  return 'TrackPlayingState(playButtonState: $playButtonState, repeatButtonState: $repeatButtonState, progress: $progress, playlist: $playlist, currentTrack: $currentTrack, albumId: $albumId, playlistId: $playlistId, isShuffleEnabled: $isShuffleEnabled, isFirst: $isFirst, isLast: $isLast)';
}


}

/// @nodoc
abstract mixin class _$TrackPlayingStateCopyWith<$Res> implements $TrackPlayingStateCopyWith<$Res> {
  factory _$TrackPlayingStateCopyWith(_TrackPlayingState value, $Res Function(_TrackPlayingState) _then) = __$TrackPlayingStateCopyWithImpl;
@override @useResult
$Res call({
 PlayButtonState playButtonState, RepeatButtonState repeatButtonState, ProgressBarState progress, List<Track> playlist, TrackId? currentTrack, AlbumId? albumId, PlaylistId? playlistId, bool isShuffleEnabled, bool isFirst, bool isLast
});


@override $ProgressBarStateCopyWith<$Res> get progress;

}
/// @nodoc
class __$TrackPlayingStateCopyWithImpl<$Res>
    implements _$TrackPlayingStateCopyWith<$Res> {
  __$TrackPlayingStateCopyWithImpl(this._self, this._then);

  final _TrackPlayingState _self;
  final $Res Function(_TrackPlayingState) _then;

/// Create a copy of TrackPlayingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? playButtonState = null,Object? repeatButtonState = null,Object? progress = null,Object? playlist = null,Object? currentTrack = freezed,Object? albumId = freezed,Object? playlistId = freezed,Object? isShuffleEnabled = null,Object? isFirst = null,Object? isLast = null,}) {
  return _then(_TrackPlayingState(
playButtonState: null == playButtonState ? _self.playButtonState : playButtonState // ignore: cast_nullable_to_non_nullable
as PlayButtonState,repeatButtonState: null == repeatButtonState ? _self.repeatButtonState : repeatButtonState // ignore: cast_nullable_to_non_nullable
as RepeatButtonState,progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ProgressBarState,playlist: null == playlist ? _self._playlist : playlist // ignore: cast_nullable_to_non_nullable
as List<Track>,currentTrack: freezed == currentTrack ? _self.currentTrack : currentTrack // ignore: cast_nullable_to_non_nullable
as TrackId?,albumId: freezed == albumId ? _self.albumId : albumId // ignore: cast_nullable_to_non_nullable
as AlbumId?,playlistId: freezed == playlistId ? _self.playlistId : playlistId // ignore: cast_nullable_to_non_nullable
as PlaylistId?,isShuffleEnabled: null == isShuffleEnabled ? _self.isShuffleEnabled : isShuffleEnabled // ignore: cast_nullable_to_non_nullable
as bool,isFirst: null == isFirst ? _self.isFirst : isFirst // ignore: cast_nullable_to_non_nullable
as bool,isLast: null == isLast ? _self.isLast : isLast // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of TrackPlayingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProgressBarStateCopyWith<$Res> get progress {
  
  return $ProgressBarStateCopyWith<$Res>(_self.progress, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}

// dart format on
