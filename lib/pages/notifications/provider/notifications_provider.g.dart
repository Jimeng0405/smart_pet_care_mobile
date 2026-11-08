// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(myNotifications)
final myNotificationsProvider = MyNotificationsFamily._();

final class MyNotificationsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<AppNotification>>,
          List<AppNotification>,
          Stream<List<AppNotification>>
        >
    with
        $FutureModifier<List<AppNotification>>,
        $StreamProvider<List<AppNotification>> {
  MyNotificationsProvider._({
    required MyNotificationsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'myNotificationsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$myNotificationsHash();

  @override
  String toString() {
    return r'myNotificationsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<AppNotification>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<AppNotification>> create(Ref ref) {
    final argument = this.argument as String;
    return myNotifications(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MyNotificationsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$myNotificationsHash() => r'd1cce8a3806265d890b9add9ef28e8683b43d01d';

final class MyNotificationsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<AppNotification>>, String> {
  MyNotificationsFamily._()
    : super(
        retry: null,
        name: r'myNotificationsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MyNotificationsProvider call(String uid) =>
      MyNotificationsProvider._(argument: uid, from: this);

  @override
  String toString() => r'myNotificationsProvider';
}
