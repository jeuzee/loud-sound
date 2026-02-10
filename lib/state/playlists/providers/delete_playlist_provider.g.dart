// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_playlist_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DeletePlaylist)
const deletePlaylistProvider = DeletePlaylistProvider._();

final class DeletePlaylistProvider
    extends $NotifierProvider<DeletePlaylist, IsLoading> {
  const DeletePlaylistProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deletePlaylistProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deletePlaylistHash();

  @$internal
  @override
  DeletePlaylist create() => DeletePlaylist();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoading>(value),
    );
  }
}

String _$deletePlaylistHash() => r'2162a6601539d045e1f12b19cb32a13b7099f619';

abstract class _$DeletePlaylist extends $Notifier<IsLoading> {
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
