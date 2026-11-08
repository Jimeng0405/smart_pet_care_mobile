// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_segment_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CommunitySegmentNotifier)
final communitySegmentProvider = CommunitySegmentNotifierProvider._();

final class CommunitySegmentNotifierProvider
    extends $NotifierProvider<CommunitySegmentNotifier, CommunitySegment> {
  CommunitySegmentNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'communitySegmentProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$communitySegmentNotifierHash();

  @$internal
  @override
  CommunitySegmentNotifier create() => CommunitySegmentNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CommunitySegment value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CommunitySegment>(value),
    );
  }
}

String _$communitySegmentNotifierHash() =>
    r'4113fd5633f5f3e67e4f58ebfa7b4177e1bfa1b7';

abstract class _$CommunitySegmentNotifier extends $Notifier<CommunitySegment> {
  CommunitySegment build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CommunitySegment, CommunitySegment>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CommunitySegment, CommunitySegment>,
              CommunitySegment,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
