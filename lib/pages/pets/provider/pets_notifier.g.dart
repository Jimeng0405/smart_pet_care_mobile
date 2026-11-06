// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pets_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PetsNotifier)
final petsProvider = PetsNotifierProvider._();

final class PetsNotifierProvider
    extends $NotifierProvider<PetsNotifier, PetsListState> {
  PetsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'petsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$petsNotifierHash();

  @$internal
  @override
  PetsNotifier create() => PetsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PetsListState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PetsListState>(value),
    );
  }
}

String _$petsNotifierHash() => r'cf2187ec9bd1db68032454339cbc211a785223ee';

abstract class _$PetsNotifier extends $Notifier<PetsListState> {
  PetsListState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PetsListState, PetsListState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PetsListState, PetsListState>,
              PetsListState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(PetDetailNotifier)
final petDetailProvider = PetDetailNotifierFamily._();

final class PetDetailNotifierProvider
    extends $NotifierProvider<PetDetailNotifier, PetDetailState> {
  PetDetailNotifierProvider._({
    required PetDetailNotifierFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'petDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$petDetailNotifierHash();

  @override
  String toString() {
    return r'petDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  PetDetailNotifier create() => PetDetailNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PetDetailState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PetDetailState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PetDetailNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$petDetailNotifierHash() => r'4cd48bc692229988e007847736521ea543c47537';

final class PetDetailNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          PetDetailNotifier,
          PetDetailState,
          PetDetailState,
          PetDetailState,
          int
        > {
  PetDetailNotifierFamily._()
    : super(
        retry: null,
        name: r'petDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PetDetailNotifierProvider call(int petId) =>
      PetDetailNotifierProvider._(argument: petId, from: this);

  @override
  String toString() => r'petDetailProvider';
}

abstract class _$PetDetailNotifier extends $Notifier<PetDetailState> {
  late final _$args = ref.$arg as int;
  int get petId => _$args;

  PetDetailState build(int petId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PetDetailState, PetDetailState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PetDetailState, PetDetailState>,
              PetDetailState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
