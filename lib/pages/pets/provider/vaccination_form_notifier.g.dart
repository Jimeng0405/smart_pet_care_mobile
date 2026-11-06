// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vaccination_form_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(VaccinationFormNotifier)
final vaccinationFormProvider = VaccinationFormNotifierProvider._();

final class VaccinationFormNotifierProvider
    extends $NotifierProvider<VaccinationFormNotifier, VaccinationFormState> {
  VaccinationFormNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'vaccinationFormProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$vaccinationFormNotifierHash();

  @$internal
  @override
  VaccinationFormNotifier create() => VaccinationFormNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VaccinationFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VaccinationFormState>(value),
    );
  }
}

String _$vaccinationFormNotifierHash() =>
    r'b5a9654d99d73d1bd77a084db665c3b301d67fcd';

abstract class _$VaccinationFormNotifier
    extends $Notifier<VaccinationFormState> {
  VaccinationFormState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<VaccinationFormState, VaccinationFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<VaccinationFormState, VaccinationFormState>,
              VaccinationFormState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
