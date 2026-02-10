// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'progress_bar_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProgressBarState {

 Duration get current; Duration get buffered; Duration get total;
/// Create a copy of ProgressBarState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressBarStateCopyWith<ProgressBarState> get copyWith => _$ProgressBarStateCopyWithImpl<ProgressBarState>(this as ProgressBarState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgressBarState&&(identical(other.current, current) || other.current == current)&&(identical(other.buffered, buffered) || other.buffered == buffered)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode => Object.hash(runtimeType,current,buffered,total);

@override
String toString() {
  return 'ProgressBarState(current: $current, buffered: $buffered, total: $total)';
}


}

/// @nodoc
abstract mixin class $ProgressBarStateCopyWith<$Res>  {
  factory $ProgressBarStateCopyWith(ProgressBarState value, $Res Function(ProgressBarState) _then) = _$ProgressBarStateCopyWithImpl;
@useResult
$Res call({
 Duration current, Duration buffered, Duration total
});




}
/// @nodoc
class _$ProgressBarStateCopyWithImpl<$Res>
    implements $ProgressBarStateCopyWith<$Res> {
  _$ProgressBarStateCopyWithImpl(this._self, this._then);

  final ProgressBarState _self;
  final $Res Function(ProgressBarState) _then;

/// Create a copy of ProgressBarState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? current = null,Object? buffered = null,Object? total = null,}) {
  return _then(_self.copyWith(
current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as Duration,buffered: null == buffered ? _self.buffered : buffered // ignore: cast_nullable_to_non_nullable
as Duration,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

}


/// Adds pattern-matching-related methods to [ProgressBarState].
extension ProgressBarStatePatterns on ProgressBarState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgressBarState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgressBarState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgressBarState value)  $default,){
final _that = this;
switch (_that) {
case _ProgressBarState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgressBarState value)?  $default,){
final _that = this;
switch (_that) {
case _ProgressBarState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Duration current,  Duration buffered,  Duration total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgressBarState() when $default != null:
return $default(_that.current,_that.buffered,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Duration current,  Duration buffered,  Duration total)  $default,) {final _that = this;
switch (_that) {
case _ProgressBarState():
return $default(_that.current,_that.buffered,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Duration current,  Duration buffered,  Duration total)?  $default,) {final _that = this;
switch (_that) {
case _ProgressBarState() when $default != null:
return $default(_that.current,_that.buffered,_that.total);case _:
  return null;

}
}

}

/// @nodoc


class _ProgressBarState implements ProgressBarState {
  const _ProgressBarState({required this.current, required this.buffered, required this.total});
  

@override final  Duration current;
@override final  Duration buffered;
@override final  Duration total;

/// Create a copy of ProgressBarState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgressBarStateCopyWith<_ProgressBarState> get copyWith => __$ProgressBarStateCopyWithImpl<_ProgressBarState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgressBarState&&(identical(other.current, current) || other.current == current)&&(identical(other.buffered, buffered) || other.buffered == buffered)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode => Object.hash(runtimeType,current,buffered,total);

@override
String toString() {
  return 'ProgressBarState(current: $current, buffered: $buffered, total: $total)';
}


}

/// @nodoc
abstract mixin class _$ProgressBarStateCopyWith<$Res> implements $ProgressBarStateCopyWith<$Res> {
  factory _$ProgressBarStateCopyWith(_ProgressBarState value, $Res Function(_ProgressBarState) _then) = __$ProgressBarStateCopyWithImpl;
@override @useResult
$Res call({
 Duration current, Duration buffered, Duration total
});




}
/// @nodoc
class __$ProgressBarStateCopyWithImpl<$Res>
    implements _$ProgressBarStateCopyWith<$Res> {
  __$ProgressBarStateCopyWithImpl(this._self, this._then);

  final _ProgressBarState _self;
  final $Res Function(_ProgressBarState) _then;

/// Create a copy of ProgressBarState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? current = null,Object? buffered = null,Object? total = null,}) {
  return _then(_ProgressBarState(
current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as Duration,buffered: null == buffered ? _self.buffered : buffered // ignore: cast_nullable_to_non_nullable
as Duration,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

// dart format on
