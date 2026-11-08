// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lost_found_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LostFoundNotifier)
final lostFoundProvider = LostFoundNotifierProvider._();

final class LostFoundNotifierProvider
    extends $NotifierProvider<LostFoundNotifier, LostFoundState> {
  LostFoundNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'lostFoundProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$lostFoundNotifierHash();

  @$internal
  @override
  LostFoundNotifier create() => LostFoundNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LostFoundState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LostFoundState>(value),
    );
  }
}

String _$lostFoundNotifierHash() => r'f1810c88d415af4a80e101b94f0fe38788bab720';

abstract class _$LostFoundNotifier extends $Notifier<LostFoundState> {
  LostFoundState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LostFoundState, LostFoundState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LostFoundState, LostFoundState>,
              LostFoundState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
