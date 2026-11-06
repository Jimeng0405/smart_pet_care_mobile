// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sitters_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SittersNotifier)
final sittersProvider = SittersNotifierProvider._();

final class SittersNotifierProvider
    extends $NotifierProvider<SittersNotifier, SittersState> {
  SittersNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sittersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sittersNotifierHash();

  @$internal
  @override
  SittersNotifier create() => SittersNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SittersState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SittersState>(value),
    );
  }
}

String _$sittersNotifierHash() => r'9bf3bbffd334695a9b090f6294499cd864402081';

abstract class _$SittersNotifier extends $Notifier<SittersState> {
  SittersState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SittersState, SittersState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SittersState, SittersState>,
              SittersState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
