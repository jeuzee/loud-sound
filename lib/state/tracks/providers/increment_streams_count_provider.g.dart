// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'increment_streams_count_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(IncrementStreamsCount)
const incrementStreamsCountProvider = IncrementStreamsCountProvider._();

final class IncrementStreamsCountProvider
    extends $NotifierProvider<IncrementStreamsCount, void> {
  const IncrementStreamsCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'incrementStreamsCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$incrementStreamsCountHash();

  @$internal
  @override
  IncrementStreamsCount create() => IncrementStreamsCount();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$incrementStreamsCountHash() =>
    r'03ba4d8ea242c84341de60951871baea2171c3fe';

abstract class _$IncrementStreamsCount extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  void runBuild() {
    build();
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    element.handleValue(ref, null);
  }
}
