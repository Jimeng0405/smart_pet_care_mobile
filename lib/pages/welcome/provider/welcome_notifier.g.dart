// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'welcome_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(IndexDot)
final indexDotProvider = IndexDotProvider._();

final class IndexDotProvider extends $NotifierProvider<IndexDot, int> {
  IndexDotProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'indexDotProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$indexDotHash();

  @$internal
  @override
  IndexDot create() => IndexDot();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$indexDotHash() => r'd6ca827c77ff6a4d763c2dc357285caca92870d1';

abstract class _$IndexDot extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
