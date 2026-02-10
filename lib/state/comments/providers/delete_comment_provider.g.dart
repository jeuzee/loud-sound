// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_comment_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DeleteComment)
const deleteCommentProvider = DeleteCommentProvider._();

final class DeleteCommentProvider
    extends $NotifierProvider<DeleteComment, IsLoading> {
  const DeleteCommentProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteCommentProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteCommentHash();

  @$internal
  @override
  DeleteComment create() => DeleteComment();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoading>(value),
    );
  }
}

String _$deleteCommentHash() => r'8fb1b60687f540b815b340a7c8d4f2fc734bcfa3';

abstract class _$DeleteComment extends $Notifier<IsLoading> {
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
