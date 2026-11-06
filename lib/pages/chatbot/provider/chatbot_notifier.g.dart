// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chatbot_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ChatbotNotifier)
final chatbotProvider = ChatbotNotifierProvider._();

final class ChatbotNotifierProvider
    extends $NotifierProvider<ChatbotNotifier, ChatbotState> {
  ChatbotNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatbotProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatbotNotifierHash();

  @$internal
  @override
  ChatbotNotifier create() => ChatbotNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatbotState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatbotState>(value),
    );
  }
}

String _$chatbotNotifierHash() => r'691edd4731f16dcf6512a86b776981a744f5e7a8';

abstract class _$ChatbotNotifier extends $Notifier<ChatbotState> {
  ChatbotState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ChatbotState, ChatbotState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ChatbotState, ChatbotState>,
              ChatbotState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(ChatHistoryNotifier)
final chatHistoryProvider = ChatHistoryNotifierProvider._();

final class ChatHistoryNotifierProvider
    extends $NotifierProvider<ChatHistoryNotifier, ChatHistoryState> {
  ChatHistoryNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatHistoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatHistoryNotifierHash();

  @$internal
  @override
  ChatHistoryNotifier create() => ChatHistoryNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChatHistoryState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ChatHistoryState>(value),
    );
  }
}

String _$chatHistoryNotifierHash() =>
    r'1a3feeb190d4bdf1efd8156d1a5bb57dafeeeb8b';

abstract class _$ChatHistoryNotifier extends $Notifier<ChatHistoryState> {
  ChatHistoryState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ChatHistoryState, ChatHistoryState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ChatHistoryState, ChatHistoryState>,
              ChatHistoryState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
