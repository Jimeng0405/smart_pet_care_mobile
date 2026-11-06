// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pet_qr_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PetQrNotifier)
final petQrProvider = PetQrNotifierProvider._();

final class PetQrNotifierProvider
    extends $NotifierProvider<PetQrNotifier, PetQrState> {
  PetQrNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'petQrProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$petQrNotifierHash();

  @$internal
  @override
  PetQrNotifier create() => PetQrNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PetQrState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PetQrState>(value),
    );
  }
}

String _$petQrNotifierHash() => r'ff5f95e4c4cbbcdffd325dd17ce17ab943d185dc';

abstract class _$PetQrNotifier extends $Notifier<PetQrState> {
  PetQrState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PetQrState, PetQrState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PetQrState, PetQrState>,
              PetQrState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
