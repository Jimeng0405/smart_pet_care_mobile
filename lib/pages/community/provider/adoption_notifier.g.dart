// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'adoption_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AdoptionNotifier)
final adoptionProvider = AdoptionNotifierProvider._();

final class AdoptionNotifierProvider
    extends $NotifierProvider<AdoptionNotifier, AdoptionState> {
  AdoptionNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adoptionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adoptionNotifierHash();

  @$internal
  @override
  AdoptionNotifier create() => AdoptionNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdoptionState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdoptionState>(value),
    );
  }
}

String _$adoptionNotifierHash() => r'adba1639ad05d9ae0d2528381d830818201ce5e0';

abstract class _$AdoptionNotifier extends $Notifier<AdoptionState> {
  AdoptionState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AdoptionState, AdoptionState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AdoptionState, AdoptionState>,
              AdoptionState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
