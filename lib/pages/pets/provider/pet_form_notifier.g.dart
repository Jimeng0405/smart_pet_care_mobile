// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pet_form_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PetFormNotifier)
final petFormProvider = PetFormNotifierProvider._();

final class PetFormNotifierProvider
    extends $NotifierProvider<PetFormNotifier, PetFormState> {
  PetFormNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'petFormProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$petFormNotifierHash();

  @$internal
  @override
  PetFormNotifier create() => PetFormNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PetFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PetFormState>(value),
    );
  }
}

String _$petFormNotifierHash() => r'3e9e2882a0950f02d3109ddd84a48c8300bd977e';

abstract class _$PetFormNotifier extends $Notifier<PetFormState> {
  PetFormState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PetFormState, PetFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PetFormState, PetFormState>,
              PetFormState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
