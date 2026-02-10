// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'track_playing_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TrackPlaying)
const trackPlayingProvider = TrackPlayingProvider._();

final class TrackPlayingProvider
    extends $NotifierProvider<TrackPlaying, TrackPlayingState> {
  const TrackPlayingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trackPlayingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trackPlayingHash();

  @$internal
  @override
  TrackPlaying create() => TrackPlaying();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TrackPlayingState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TrackPlayingState>(value),
    );
  }
}

String _$trackPlayingHash() => r'fd410eace808e4fd43edf41d5900122c94bf64a1';

abstract class _$TrackPlaying extends $Notifier<TrackPlayingState> {
  TrackPlayingState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<TrackPlayingState, TrackPlayingState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TrackPlayingState, TrackPlayingState>,
              TrackPlayingState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
