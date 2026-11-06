// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reminders_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RemindersNotifier)
final remindersProvider = RemindersNotifierProvider._();

final class RemindersNotifierProvider
    extends $NotifierProvider<RemindersNotifier, RemindersState> {
  RemindersNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'remindersProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$remindersNotifierHash();

  @$internal
  @override
  RemindersNotifier create() => RemindersNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RemindersState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RemindersState>(value),
    );
  }
}

String _$remindersNotifierHash() => r'1f9c2a6a809088e725147bd25e2c935948a5be83';

abstract class _$RemindersNotifier extends $Notifier<RemindersState> {
  RemindersState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<RemindersState, RemindersState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<RemindersState, RemindersState>,
              RemindersState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
