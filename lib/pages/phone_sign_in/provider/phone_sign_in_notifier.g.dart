// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phone_sign_in_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PhoneSignInNotifier)
final phoneSignInProvider = PhoneSignInNotifierProvider._();

final class PhoneSignInNotifierProvider
    extends $NotifierProvider<PhoneSignInNotifier, PhoneSignInState> {
  PhoneSignInNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'phoneSignInProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$phoneSignInNotifierHash();

  @$internal
  @override
  PhoneSignInNotifier create() => PhoneSignInNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PhoneSignInState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PhoneSignInState>(value),
    );
  }
}

String _$phoneSignInNotifierHash() =>
    r'ecf115f335be7c90bd4aa658d6a031b2ee2ab35a';

abstract class _$PhoneSignInNotifier extends $Notifier<PhoneSignInState> {
  PhoneSignInState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PhoneSignInState, PhoneSignInState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PhoneSignInState, PhoneSignInState>,
              PhoneSignInState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
