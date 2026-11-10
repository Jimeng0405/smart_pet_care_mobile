// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookings_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BookingsNotifier)
final bookingsProvider = BookingsNotifierProvider._();

final class BookingsNotifierProvider
    extends $NotifierProvider<BookingsNotifier, BookingsState> {
  BookingsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bookingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bookingsNotifierHash();

  @$internal
  @override
  BookingsNotifier create() => BookingsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BookingsState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BookingsState>(value),
    );
  }
}

String _$bookingsNotifierHash() => r'9df39e4f4d2f71b303ba62e9eade27f695c1bfe3';

abstract class _$BookingsNotifier extends $Notifier<BookingsState> {
  BookingsState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<BookingsState, BookingsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BookingsState, BookingsState>,
              BookingsState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
