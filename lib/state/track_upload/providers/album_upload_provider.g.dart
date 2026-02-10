// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'album_upload_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AlbumUpload)
const albumUploadProvider = AlbumUploadProvider._();

final class AlbumUploadProvider
    extends $NotifierProvider<AlbumUpload, IsLoading> {
  const AlbumUploadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'albumUploadProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$albumUploadHash();

  @$internal
  @override
  AlbumUpload create() => AlbumUpload();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoading>(value),
    );
  }
}

String _$albumUploadHash() => r'ad75a950f6ec6a955049e4d0fb010e6b775da4b4';

abstract class _$AlbumUpload extends $Notifier<IsLoading> {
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
