// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'messages_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(myChats)
final myChatsProvider = MyChatsFamily._();

final class MyChatsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<DirectChat>>,
          List<DirectChat>,
          Stream<List<DirectChat>>
        >
    with $FutureModifier<List<DirectChat>>, $StreamProvider<List<DirectChat>> {
  MyChatsProvider._({
    required MyChatsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'myChatsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$myChatsHash();

  @override
  String toString() {
    return r'myChatsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<DirectChat>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<DirectChat>> create(Ref ref) {
    final argument = this.argument as String;
    return myChats(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is MyChatsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$myChatsHash() => r'077a94e5f1037264ff2894f5b395d3f8a9fb180d';

final class MyChatsFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<DirectChat>>, String> {
  MyChatsFamily._()
    : super(
        retry: null,
        name: r'myChatsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  MyChatsProvider call(String uid) =>
      MyChatsProvider._(argument: uid, from: this);

  @override
  String toString() => r'myChatsProvider';
}
