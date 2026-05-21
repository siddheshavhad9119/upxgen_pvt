// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$chatHistoryControllerHash() =>
    r'6bce240fdd62947d06c010c4d56f875589fb8eb3';

/// See also [ChatHistoryController].
@ProviderFor(ChatHistoryController)
final chatHistoryControllerProvider =
    AutoDisposeAsyncNotifierProvider<
      ChatHistoryController,
      List<ChatItem>
    >.internal(
      ChatHistoryController.new,
      name: r'chatHistoryControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$chatHistoryControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ChatHistoryController = AutoDisposeAsyncNotifier<List<ChatItem>>;
String _$markReadControllerHash() =>
    r'8049d91ead3d4b2d960376b1b5d1a2a0dcb5b0f1';

/// See also [MarkReadController].
@ProviderFor(MarkReadController)
final markReadControllerProvider =
    AutoDisposeAsyncNotifierProvider<MarkReadController, void>.internal(
      MarkReadController.new,
      name: r'markReadControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$markReadControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$MarkReadController = AutoDisposeAsyncNotifier<void>;
String _$deleteMessagesControllerHash() =>
    r'ce5d33762cb7fad5baa40b111f29b268cd3f816a';

/// See also [DeleteMessagesController].
@ProviderFor(DeleteMessagesController)
final deleteMessagesControllerProvider =
    AutoDisposeAsyncNotifierProvider<DeleteMessagesController, void>.internal(
      DeleteMessagesController.new,
      name: r'deleteMessagesControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$deleteMessagesControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$DeleteMessagesController = AutoDisposeAsyncNotifier<void>;
String _$sendMessageControllerHash() =>
    r'bb71107e12c0788d11c76474fc9d2a50854ae4c9';

/// State controller for sending a text/image-url message.
///
/// Covers:
///   - [send] → POST MessagingController/send_message (@FormUrlEncoded)
///
/// Copied from [SendMessageController].
@ProviderFor(SendMessageController)
final sendMessageControllerProvider =
    AutoDisposeNotifierProvider<
      SendMessageController,
      AsyncValue<ChatResponse?>
    >.internal(
      SendMessageController.new,
      name: r'sendMessageControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$sendMessageControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$SendMessageController =
    AutoDisposeNotifier<AsyncValue<ChatResponse?>>;
String _$sendMessageMultipartControllerHash() =>
    r'9ccdd0f7baf9053e68eaa3e8e46c2e52be8611cb';

/// State controller for sending a message with optional image file.
///
/// Covers:
///   - [send] → POST MessagingController/multipart_send_message (@Multipart)
///
/// Copied from [SendMessageMultipartController].
@ProviderFor(SendMessageMultipartController)
final sendMessageMultipartControllerProvider =
    AutoDisposeNotifierProvider<
      SendMessageMultipartController,
      AsyncValue<ChatResponse?>
    >.internal(
      SendMessageMultipartController.new,
      name: r'sendMessageMultipartControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$sendMessageMultipartControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$SendMessageMultipartController =
    AutoDisposeNotifier<AsyncValue<ChatResponse?>>;
String _$chatListControllerHash() =>
    r'44cc8403791222ff2b51caacd71c1852a076d902';

/// State controller for chat list and block/unblock status APIs.
///
/// Covers:
///   - [fetchChatList]          → GET  MessagingController/chat_list
///   - [fetchRefreshChatList]   → POST MessagingController/get_new_messages
///   - [fetchBlockUnblockStatus]→ GET  SocialGraphController/check_user_is_block_unblock
///   - [chatRead]               → POST MessagingController/mark_message_read (@Body + @Header)
///   - [deleteSingleMessage]    → POST MessagingController/delete_message    (@Body)
///
/// Copied from [ChatListController].
@ProviderFor(ChatListController)
final chatListControllerProvider =
    AutoDisposeNotifierProvider<
      ChatListController,
      AsyncValue<ChatResponse?>
    >.internal(
      ChatListController.new,
      name: r'chatListControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$chatListControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ChatListController = AutoDisposeNotifier<AsyncValue<ChatResponse?>>;
String _$messageListControllerHash() =>
    r'932977935536c9e2bc8fdd094d4d27060b6cb264';

/// State controller for the Conversation List API.
///
/// Covers:
///   - [fetchMessageList] → GET MessagingController/chat_list_with_unread_count
///
/// Copied from [MessageListController].
@ProviderFor(MessageListController)
final messageListControllerProvider =
    AutoDisposeNotifierProvider<
      MessageListController,
      AsyncValue<MessageResponse?>
    >.internal(
      MessageListController.new,
      name: r'messageListControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$messageListControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$MessageListController =
    AutoDisposeNotifier<AsyncValue<MessageResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
