// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_track_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DeleteTrack)
const deleteTrackProvider = DeleteTrackProvider._();

final class DeleteTrackProvider
    extends $NotifierProvider<DeleteTrack, IsLoading> {
  const DeleteTrackProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteTrackProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteTrackHash();

  @$internal
  @override
  DeleteTrack create() => DeleteTrack();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoading>(value),
    );
  }
}

String _$deleteTrackHash() => r'c16be017e607b7c8a8be5132ec2a5f847251d1e2';

abstract class _$DeleteTrack extends $Notifier<IsLoading> {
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
