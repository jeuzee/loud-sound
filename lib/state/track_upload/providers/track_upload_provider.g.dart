// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'track_upload_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(TrackUpload)
const trackUploadProvider = TrackUploadProvider._();

final class TrackUploadProvider
    extends $NotifierProvider<TrackUpload, IsLoading> {
  const TrackUploadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'trackUploadProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$trackUploadHash();

  @$internal
  @override
  TrackUpload create() => TrackUpload();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoading>(value),
    );
  }
}

String _$trackUploadHash() => r'bdb7148fe31b583af93175720684e8a63310a041';

abstract class _$TrackUpload extends $Notifier<IsLoading> {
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
