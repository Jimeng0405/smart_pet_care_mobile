// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reminder_form_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ReminderFormNotifier)
final reminderFormProvider = ReminderFormNotifierProvider._();

final class ReminderFormNotifierProvider
    extends $NotifierProvider<ReminderFormNotifier, ReminderFormState> {
  ReminderFormNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reminderFormProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reminderFormNotifierHash();

  @$internal
  @override
  ReminderFormNotifier create() => ReminderFormNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReminderFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReminderFormState>(value),
    );
  }
}

String _$reminderFormNotifierHash() =>
    r'6d67c0f3ce7e04e191def2201229acc717c98468';

abstract class _$ReminderFormNotifier extends $Notifier<ReminderFormState> {
  ReminderFormState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ReminderFormState, ReminderFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ReminderFormState, ReminderFormState>,
              ReminderFormState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
