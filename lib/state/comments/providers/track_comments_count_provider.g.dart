// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'track_comments_count_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(trackCommentsCount)
const trackCommentsCountProvider = TrackCommentsCountFamily._();

final class TrackCommentsCountProvider
    extends $FunctionalProvider<AsyncValue<int>, int, Stream<int>>
    with $FutureModifier<int>, $StreamProvider<int> {
  const TrackCommentsCountProvider._({
    required TrackCommentsCountFamily super.from,
    required TrackId super.argument,
  }) : super(
         retry: null,
         name: r'trackCommentsCountProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$trackCommentsCountHash();

  @override
  String toString() {
    return r'trackCommentsCountProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<int> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<int> create(Ref ref) {
    final argument = this.argument as TrackId;
    return trackCommentsCount(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TrackCommentsCountProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$trackCommentsCountHash() =>
    r'42d050c6856b7a7b14abf885038856311fd289c7';

final class TrackCommentsCountFamily extends $Family
    with $FunctionalFamilyOverride<Stream<int>, TrackId> {
  const TrackCommentsCountFamily._()
    : super(
        retry: null,
        name: r'trackCommentsCountProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TrackCommentsCountProvider call(TrackId trackId) =>
      TrackCommentsCountProvider._(argument: trackId, from: this);

  @override
  String toString() => r'trackCommentsCountProvider';
}
