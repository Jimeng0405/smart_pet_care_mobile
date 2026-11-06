// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'marketplace_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MarketplaceNotifier)
final marketplaceProvider = MarketplaceNotifierProvider._();

final class MarketplaceNotifierProvider
    extends $NotifierProvider<MarketplaceNotifier, MarketplaceState> {
  MarketplaceNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'marketplaceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$marketplaceNotifierHash();

  @$internal
  @override
  MarketplaceNotifier create() => MarketplaceNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarketplaceState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarketplaceState>(value),
    );
  }
}

String _$marketplaceNotifierHash() =>
    r'ea0f10278f69e08112ddbac298234d411c26de75';

abstract class _$MarketplaceNotifier extends $Notifier<MarketplaceState> {
  MarketplaceState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<MarketplaceState, MarketplaceState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MarketplaceState, MarketplaceState>,
              MarketplaceState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
