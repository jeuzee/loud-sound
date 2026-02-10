// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'like_dislike_track_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LikeDislikeTrack)
const likeDislikeTrackProvider = LikeDislikeTrackProvider._();

final class LikeDislikeTrackProvider
    extends $NotifierProvider<LikeDislikeTrack, IsLoading> {
  const LikeDislikeTrackProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'likeDislikeTrackProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$likeDislikeTrackHash();

  @$internal
  @override
  LikeDislikeTrack create() => LikeDislikeTrack();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoading>(value),
    );
  }
}

String _$likeDislikeTrackHash() => r'3da6b31af8d05e3a15b94ff0aef13775135c2dd7';

abstract class _$LikeDislikeTrack extends $Notifier<IsLoading> {
  IsLoading build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<IsLoading, IsLoading>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<IsLoading, IsLoading>,
              IsLoading,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
