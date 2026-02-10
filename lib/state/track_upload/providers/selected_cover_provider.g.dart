// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selected_cover_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SelectedCover)
const selectedCoverProvider = SelectedCoverProvider._();

final class SelectedCoverProvider
    extends $NotifierProvider<SelectedCover, File?> {
  const SelectedCoverProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedCoverProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedCoverHash();

  @$internal
  @override
  SelectedCover create() => SelectedCover();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(File? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<File?>(value),
    );
  }
}

String _$selectedCoverHash() => r'50fad97ff2bdefafd7855603969841c11c404a8d';

abstract class _$SelectedCover extends $Notifier<File?> {
  File? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<File?, File?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<File?, File?>,
              File?,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
