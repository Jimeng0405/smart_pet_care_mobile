// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'places_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PlacesNotifier)
final placesProvider = PlacesNotifierFamily._();

final class PlacesNotifierProvider
    extends $NotifierProvider<PlacesNotifier, PlacesState> {
  PlacesNotifierProvider._({
    required PlacesNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'placesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$placesNotifierHash();

  @override
  String toString() {
    return r'placesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PlacesNotifier create() => PlacesNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlacesState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlacesState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PlacesNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$placesNotifierHash() => r'6e20c0967371e3acfa29e1d13214634081f545c0';

final class PlacesNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          PlacesNotifier,
          PlacesState,
          PlacesState,
          PlacesState,
          String
        > {
  PlacesNotifierFamily._()
    : super(
        retry: null,
        name: r'placesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PlacesNotifierProvider call(String type) =>
      PlacesNotifierProvider._(argument: type, from: this);

  @override
  String toString() => r'placesProvider';
}

abstract class _$PlacesNotifier extends $Notifier<PlacesState> {
  late final _$args = ref.$arg as String;
  String get type => _$args;

  PlacesState build(String type);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PlacesState, PlacesState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PlacesState, PlacesState>,
              PlacesState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
