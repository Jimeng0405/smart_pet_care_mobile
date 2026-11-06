// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reminder_history_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ReminderHistoryNotifier)
final reminderHistoryProvider = ReminderHistoryNotifierProvider._();

final class ReminderHistoryNotifierProvider
    extends $NotifierProvider<ReminderHistoryNotifier, ReminderHistoryState> {
  ReminderHistoryNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reminderHistoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reminderHistoryNotifierHash();

  @$internal
  @override
  ReminderHistoryNotifier create() => ReminderHistoryNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReminderHistoryState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReminderHistoryState>(value),
    );
  }
}

String _$reminderHistoryNotifierHash() =>
    r'b0295828aa08da7847088f968392d7ec81523083';

abstract class _$ReminderHistoryNotifier
    extends $Notifier<ReminderHistoryState> {
  ReminderHistoryState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ReminderHistoryState, ReminderHistoryState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ReminderHistoryState, ReminderHistoryState>,
              ReminderHistoryState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
