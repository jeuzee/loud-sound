// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'image_upload_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ImageUpload)
const imageUploadProvider = ImageUploadProvider._();

final class ImageUploadProvider
    extends $NotifierProvider<ImageUpload, IsLoading> {
  const ImageUploadProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'imageUploadProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$imageUploadHash();

  @$internal
  @override
  ImageUpload create() => ImageUpload();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoading>(value),
    );
  }
}

String _$imageUploadHash() => r'082cdecd4f93ed4b1a27d2bab278999eaca1e1cc';

abstract class _$ImageUpload extends $Notifier<IsLoading> {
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
