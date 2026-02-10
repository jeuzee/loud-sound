// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selected_playlists_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SelectedPlaylists)
const selectedPlaylistsProvider = SelectedPlaylistsProvider._();

final class SelectedPlaylistsProvider
    extends $NotifierProvider<SelectedPlaylists, Set<String>> {
  const SelectedPlaylistsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedPlaylistsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedPlaylistsHash();

  @$internal
  @override
  SelectedPlaylists create() => SelectedPlaylists();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<String>>(value),
    );
  }
}

String _$selectedPlaylistsHash() => r'795386c478d14a37d59413bda790c4ee22cdef36';

abstract class _$SelectedPlaylists extends $Notifier<Set<String>> {
  Set<String> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Set<String>, Set<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Set<String>, Set<String>>,
              Set<String>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
