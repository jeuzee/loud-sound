// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'send_comment_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SendComment)
const sendCommentProvider = SendCommentProvider._();

final class SendCommentProvider
    extends $NotifierProvider<SendComment, IsLoading> {
  const SendCommentProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sendCommentProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sendCommentHash();

  @$internal
  @override
  SendComment create() => SendComment();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoading>(value),
    );
  }
}

String _$sendCommentHash() => r'92da3fb2be258aeec9bd79f1b38cdd6b02f5d3ba';

abstract class _$SendComment extends $Notifier<IsLoading> {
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
