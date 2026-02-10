// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'track_comments_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(trackComments)
const trackCommentsProvider = TrackCommentsFamily._();

final class TrackCommentsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Iterable<Comment>>,
          Iterable<Comment>,
          Stream<Iterable<Comment>>
        >
    with
        $FutureModifier<Iterable<Comment>>,
        $StreamProvider<Iterable<Comment>> {
  const TrackCommentsProvider._({
    required TrackCommentsFamily super.from,
    required TrackCommentsRequest super.argument,
  }) : super(
         retry: null,
         name: r'trackCommentsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$trackCommentsHash();

  @override
  String toString() {
    return r'trackCommentsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<Iterable<Comment>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Iterable<Comment>> create(Ref ref) {
    final argument = this.argument as TrackCommentsRequest;
    return trackComments(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TrackCommentsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$trackCommentsHash() => r'8ad2c2b6b907c03cf2df5398a230c2b54c1b2cab';

final class TrackCommentsFamily extends $Family
    with
        $FunctionalFamilyOverride<
          Stream<Iterable<Comment>>,
          TrackCommentsRequest
        > {
  const TrackCommentsFamily._()
    : super(
        retry: null,
        name: r'trackCommentsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TrackCommentsProvider call(TrackCommentsRequest request) =>
      TrackCommentsProvider._(argument: request, from: this);

  @override
  String toString() => r'trackCommentsProvider';
}
