// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cover.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Cover {

@JsonKey(name: CoverKey.coverId) CoverId get coverId;@JsonKey(name: CoverKey.userId) String get userId;@ServerTimestampConverter()@JsonKey(name: CoverKey.createdAt) DateTime? get createdAt;@JsonKey(name: CoverKey.thumbnailUrl) String get thumbnailUrl;@JsonKey(name: CoverKey.fileUrl) String get fileUrl;@JsonKey(name: CoverKey.fileType) FileType get fileType;@JsonKey(name: CoverKey.fileName) String get fileName;@JsonKey(name: CoverKey.aspectRatio) double get aspectRatio;@JsonKey(name: CoverKey.thumbnailStorageId) String get thumbnailStorageId;@JsonKey(name: CoverKey.originalFileStorageId) String get originalFileStorageId;@JsonKey(name: CoverKey.isDefault) bool get isDefault;@JsonKey(name: CoverKey.coverType) CoverType get coverType;
/// Create a copy of Cover
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoverCopyWith<Cover> get copyWith => _$CoverCopyWithImpl<Cover>(this as Cover, _$identity);

  /// Serializes this Cover to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Cover&&(identical(other.coverId, coverId) || other.coverId == coverId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl)&&(identical(other.fileType, fileType) || other.fileType == fileType)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.aspectRatio, aspectRatio) || other.aspectRatio == aspectRatio)&&(identical(other.thumbnailStorageId, thumbnailStorageId) || other.thumbnailStorageId == thumbnailStorageId)&&(identical(other.originalFileStorageId, originalFileStorageId) || other.originalFileStorageId == originalFileStorageId)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault)&&(identical(other.coverType, coverType) || other.coverType == coverType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,coverId,userId,createdAt,thumbnailUrl,fileUrl,fileType,fileName,aspectRatio,thumbnailStorageId,originalFileStorageId,isDefault,coverType);

@override
String toString() {
  return 'Cover(coverId: $coverId, userId: $userId, createdAt: $createdAt, thumbnailUrl: $thumbnailUrl, fileUrl: $fileUrl, fileType: $fileType, fileName: $fileName, aspectRatio: $aspectRatio, thumbnailStorageId: $thumbnailStorageId, originalFileStorageId: $originalFileStorageId, isDefault: $isDefault, coverType: $coverType)';
}


}

/// @nodoc
abstract mixin class $CoverCopyWith<$Res>  {
  factory $CoverCopyWith(Cover value, $Res Function(Cover) _then) = _$CoverCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: CoverKey.coverId) CoverId coverId,@JsonKey(name: CoverKey.userId) String userId,@ServerTimestampConverter()@JsonKey(name: CoverKey.createdAt) DateTime? createdAt,@JsonKey(name: CoverKey.thumbnailUrl) String thumbnailUrl,@JsonKey(name: CoverKey.fileUrl) String fileUrl,@JsonKey(name: CoverKey.fileType) FileType fileType,@JsonKey(name: CoverKey.fileName) String fileName,@JsonKey(name: CoverKey.aspectRatio) double aspectRatio,@JsonKey(name: CoverKey.thumbnailStorageId) String thumbnailStorageId,@JsonKey(name: CoverKey.originalFileStorageId) String originalFileStorageId,@JsonKey(name: CoverKey.isDefault) bool isDefault,@JsonKey(name: CoverKey.coverType) CoverType coverType
});




}
/// @nodoc
class _$CoverCopyWithImpl<$Res>
    implements $CoverCopyWith<$Res> {
  _$CoverCopyWithImpl(this._self, this._then);

  final Cover _self;
  final $Res Function(Cover) _then;

/// Create a copy of Cover
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? coverId = null,Object? userId = null,Object? createdAt = freezed,Object? thumbnailUrl = null,Object? fileUrl = null,Object? fileType = null,Object? fileName = null,Object? aspectRatio = null,Object? thumbnailStorageId = null,Object? originalFileStorageId = null,Object? isDefault = null,Object? coverType = null,}) {
  return _then(_self.copyWith(
coverId: null == coverId ? _self.coverId : coverId // ignore: cast_nullable_to_non_nullable
as CoverId,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,thumbnailUrl: null == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String,fileUrl: null == fileUrl ? _self.fileUrl : fileUrl // ignore: cast_nullable_to_non_nullable
as String,fileType: null == fileType ? _self.fileType : fileType // ignore: cast_nullable_to_non_nullable
as FileType,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,aspectRatio: null == aspectRatio ? _self.aspectRatio : aspectRatio // ignore: cast_nullable_to_non_nullable
as double,thumbnailStorageId: null == thumbnailStorageId ? _self.thumbnailStorageId : thumbnailStorageId // ignore: cast_nullable_to_non_nullable
as String,originalFileStorageId: null == originalFileStorageId ? _self.originalFileStorageId : originalFileStorageId // ignore: cast_nullable_to_non_nullable
as String,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,coverType: null == coverType ? _self.coverType : coverType // ignore: cast_nullable_to_non_nullable
as CoverType,
  ));
}

}


/// Adds pattern-matching-related methods to [Cover].
extension CoverPatterns on Cover {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Cover value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Cover() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Cover value)  $default,){
final _that = this;
switch (_that) {
case _Cover():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Cover value)?  $default,){
final _that = this;
switch (_that) {
case _Cover() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: CoverKey.coverId)  CoverId coverId, @JsonKey(name: CoverKey.userId)  String userId, @ServerTimestampConverter()@JsonKey(name: CoverKey.createdAt)  DateTime? createdAt, @JsonKey(name: CoverKey.thumbnailUrl)  String thumbnailUrl, @JsonKey(name: CoverKey.fileUrl)  String fileUrl, @JsonKey(name: CoverKey.fileType)  FileType fileType, @JsonKey(name: CoverKey.fileName)  String fileName, @JsonKey(name: CoverKey.aspectRatio)  double aspectRatio, @JsonKey(name: CoverKey.thumbnailStorageId)  String thumbnailStorageId, @JsonKey(name: CoverKey.originalFileStorageId)  String originalFileStorageId, @JsonKey(name: CoverKey.isDefault)  bool isDefault, @JsonKey(name: CoverKey.coverType)  CoverType coverType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Cover() when $default != null:
return $default(_that.coverId,_that.userId,_that.createdAt,_that.thumbnailUrl,_that.fileUrl,_that.fileType,_that.fileName,_that.aspectRatio,_that.thumbnailStorageId,_that.originalFileStorageId,_that.isDefault,_that.coverType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: CoverKey.coverId)  CoverId coverId, @JsonKey(name: CoverKey.userId)  String userId, @ServerTimestampConverter()@JsonKey(name: CoverKey.createdAt)  DateTime? createdAt, @JsonKey(name: CoverKey.thumbnailUrl)  String thumbnailUrl, @JsonKey(name: CoverKey.fileUrl)  String fileUrl, @JsonKey(name: CoverKey.fileType)  FileType fileType, @JsonKey(name: CoverKey.fileName)  String fileName, @JsonKey(name: CoverKey.aspectRatio)  double aspectRatio, @JsonKey(name: CoverKey.thumbnailStorageId)  String thumbnailStorageId, @JsonKey(name: CoverKey.originalFileStorageId)  String originalFileStorageId, @JsonKey(name: CoverKey.isDefault)  bool isDefault, @JsonKey(name: CoverKey.coverType)  CoverType coverType)  $default,) {final _that = this;
switch (_that) {
case _Cover():
return $default(_that.coverId,_that.userId,_that.createdAt,_that.thumbnailUrl,_that.fileUrl,_that.fileType,_that.fileName,_that.aspectRatio,_that.thumbnailStorageId,_that.originalFileStorageId,_that.isDefault,_that.coverType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: CoverKey.coverId)  CoverId coverId, @JsonKey(name: CoverKey.userId)  String userId, @ServerTimestampConverter()@JsonKey(name: CoverKey.createdAt)  DateTime? createdAt, @JsonKey(name: CoverKey.thumbnailUrl)  String thumbnailUrl, @JsonKey(name: CoverKey.fileUrl)  String fileUrl, @JsonKey(name: CoverKey.fileType)  FileType fileType, @JsonKey(name: CoverKey.fileName)  String fileName, @JsonKey(name: CoverKey.aspectRatio)  double aspectRatio, @JsonKey(name: CoverKey.thumbnailStorageId)  String thumbnailStorageId, @JsonKey(name: CoverKey.originalFileStorageId)  String originalFileStorageId, @JsonKey(name: CoverKey.isDefault)  bool isDefault, @JsonKey(name: CoverKey.coverType)  CoverType coverType)?  $default,) {final _that = this;
switch (_that) {
case _Cover() when $default != null:
return $default(_that.coverId,_that.userId,_that.createdAt,_that.thumbnailUrl,_that.fileUrl,_that.fileType,_that.fileName,_that.aspectRatio,_that.thumbnailStorageId,_that.originalFileStorageId,_that.isDefault,_that.coverType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Cover extends Cover {
   _Cover({@JsonKey(name: CoverKey.coverId) required this.coverId, @JsonKey(name: CoverKey.userId) required this.userId, @ServerTimestampConverter()@JsonKey(name: CoverKey.createdAt) required this.createdAt, @JsonKey(name: CoverKey.thumbnailUrl) required this.thumbnailUrl, @JsonKey(name: CoverKey.fileUrl) required this.fileUrl, @JsonKey(name: CoverKey.fileType) required this.fileType, @JsonKey(name: CoverKey.fileName) required this.fileName, @JsonKey(name: CoverKey.aspectRatio) required this.aspectRatio, @JsonKey(name: CoverKey.thumbnailStorageId) required this.thumbnailStorageId, @JsonKey(name: CoverKey.originalFileStorageId) required this.originalFileStorageId, @JsonKey(name: CoverKey.isDefault) required this.isDefault, @JsonKey(name: CoverKey.coverType) required this.coverType}): super._();
  factory _Cover.fromJson(Map<String, dynamic> json) => _$CoverFromJson(json);

@override@JsonKey(name: CoverKey.coverId) final  CoverId coverId;
@override@JsonKey(name: CoverKey.userId) final  String userId;
@override@ServerTimestampConverter()@JsonKey(name: CoverKey.createdAt) final  DateTime? createdAt;
@override@JsonKey(name: CoverKey.thumbnailUrl) final  String thumbnailUrl;
@override@JsonKey(name: CoverKey.fileUrl) final  String fileUrl;
@override@JsonKey(name: CoverKey.fileType) final  FileType fileType;
@override@JsonKey(name: CoverKey.fileName) final  String fileName;
@override@JsonKey(name: CoverKey.aspectRatio) final  double aspectRatio;
@override@JsonKey(name: CoverKey.thumbnailStorageId) final  String thumbnailStorageId;
@override@JsonKey(name: CoverKey.originalFileStorageId) final  String originalFileStorageId;
@override@JsonKey(name: CoverKey.isDefault) final  bool isDefault;
@override@JsonKey(name: CoverKey.coverType) final  CoverType coverType;

/// Create a copy of Cover
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoverCopyWith<_Cover> get copyWith => __$CoverCopyWithImpl<_Cover>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CoverToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Cover&&(identical(other.coverId, coverId) || other.coverId == coverId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl)&&(identical(other.fileType, fileType) || other.fileType == fileType)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.aspectRatio, aspectRatio) || other.aspectRatio == aspectRatio)&&(identical(other.thumbnailStorageId, thumbnailStorageId) || other.thumbnailStorageId == thumbnailStorageId)&&(identical(other.originalFileStorageId, originalFileStorageId) || other.originalFileStorageId == originalFileStorageId)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault)&&(identical(other.coverType, coverType) || other.coverType == coverType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,coverId,userId,createdAt,thumbnailUrl,fileUrl,fileType,fileName,aspectRatio,thumbnailStorageId,originalFileStorageId,isDefault,coverType);

@override
String toString() {
  return 'Cover(coverId: $coverId, userId: $userId, createdAt: $createdAt, thumbnailUrl: $thumbnailUrl, fileUrl: $fileUrl, fileType: $fileType, fileName: $fileName, aspectRatio: $aspectRatio, thumbnailStorageId: $thumbnailStorageId, originalFileStorageId: $originalFileStorageId, isDefault: $isDefault, coverType: $coverType)';
}


}

/// @nodoc
abstract mixin class _$CoverCopyWith<$Res> implements $CoverCopyWith<$Res> {
  factory _$CoverCopyWith(_Cover value, $Res Function(_Cover) _then) = __$CoverCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: CoverKey.coverId) CoverId coverId,@JsonKey(name: CoverKey.userId) String userId,@ServerTimestampConverter()@JsonKey(name: CoverKey.createdAt) DateTime? createdAt,@JsonKey(name: CoverKey.thumbnailUrl) String thumbnailUrl,@JsonKey(name: CoverKey.fileUrl) String fileUrl,@JsonKey(name: CoverKey.fileType) FileType fileType,@JsonKey(name: CoverKey.fileName) String fileName,@JsonKey(name: CoverKey.aspectRatio) double aspectRatio,@JsonKey(name: CoverKey.thumbnailStorageId) String thumbnailStorageId,@JsonKey(name: CoverKey.originalFileStorageId) String originalFileStorageId,@JsonKey(name: CoverKey.isDefault) bool isDefault,@JsonKey(name: CoverKey.coverType) CoverType coverType
});




}
/// @nodoc
class __$CoverCopyWithImpl<$Res>
    implements _$CoverCopyWith<$Res> {
  __$CoverCopyWithImpl(this._self, this._then);

  final _Cover _self;
  final $Res Function(_Cover) _then;

/// Create a copy of Cover
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? coverId = null,Object? userId = null,Object? createdAt = freezed,Object? thumbnailUrl = null,Object? fileUrl = null,Object? fileType = null,Object? fileName = null,Object? aspectRatio = null,Object? thumbnailStorageId = null,Object? originalFileStorageId = null,Object? isDefault = null,Object? coverType = null,}) {
  return _then(_Cover(
coverId: null == coverId ? _self.coverId : coverId // ignore: cast_nullable_to_non_nullable
as CoverId,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,thumbnailUrl: null == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String,fileUrl: null == fileUrl ? _self.fileUrl : fileUrl // ignore: cast_nullable_to_non_nullable
as String,fileType: null == fileType ? _self.fileType : fileType // ignore: cast_nullable_to_non_nullable
as FileType,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,aspectRatio: null == aspectRatio ? _self.aspectRatio : aspectRatio // ignore: cast_nullable_to_non_nullable
as double,thumbnailStorageId: null == thumbnailStorageId ? _self.thumbnailStorageId : thumbnailStorageId // ignore: cast_nullable_to_non_nullable
as String,originalFileStorageId: null == originalFileStorageId ? _self.originalFileStorageId : originalFileStorageId // ignore: cast_nullable_to_non_nullable
as String,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,coverType: null == coverType ? _self.coverType : coverType // ignore: cast_nullable_to_non_nullable
as CoverType,
  ));
}


}

// dart format on
