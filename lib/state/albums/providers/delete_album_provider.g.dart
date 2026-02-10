// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_album_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DeleteAlbum)
const deleteAlbumProvider = DeleteAlbumProvider._();

final class DeleteAlbumProvider
    extends $NotifierProvider<DeleteAlbum, IsLoading> {
  const DeleteAlbumProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteAlbumProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteAlbumHash();

  @$internal
  @override
  DeleteAlbum create() => DeleteAlbum();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoading>(value),
    );
  }
}

String _$deleteAlbumHash() => r'44ca1099a13c0e9a7f7b417675489eedbc3519c1';

abstract class _$DeleteAlbum extends $Notifier<IsLoading> {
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
