// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'application_nav_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ApplicationNavIndex)
final applicationNavIndexProvider = ApplicationNavIndexProvider._();

final class ApplicationNavIndexProvider
    extends $NotifierProvider<ApplicationNavIndex, int> {
  ApplicationNavIndexProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'applicationNavIndexProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$applicationNavIndexHash();

  @$internal
  @override
  ApplicationNavIndex create() => ApplicationNavIndex();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$applicationNavIndexHash() =>
    r'08f4c30f017dd45f402a184d15ce79b42f0043e2';

abstract class _$ApplicationNavIndex extends $Notifier<int> {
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
