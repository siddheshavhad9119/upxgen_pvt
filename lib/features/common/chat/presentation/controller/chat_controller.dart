import 'dart:io';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/chat_models.dart';
import '../../data/repository/chat_repository.dart';

part 'chat_controller.g.dart';

// ---------------------------------------------------------------------------
// EXISTING — preserved exactly as-is
// ---------------------------------------------------------------------------

// ---------------------------------------------------------------------------
// Chat History  – builds a flat list of ChatItem (messages + date headers)
// ---------------------------------------------------------------------------

@riverpod
class ChatHistoryController extends _$ChatHistoryController {
  @override
  FutureOr<List<ChatItem>> build() => [];

  Future<void> fetchChatHistory(ChatRequest request) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final res =
      await ref.read(chatRepositoryProvider).getChatHistory(request);
      return _flattenToItems(res.data);
    });
  }

  /// Re-fetch with the same request (pull-to-refresh, etc.)
  Future<void> refresh(ChatRequest request) => fetchChatHistory(request);

  /// Converts date-grouped API response into a flat [ChatItem] list
  /// (DateHeader, MessageItem, MessageItem … DateHeader, …).
  List<ChatItem> _flattenToItems(List<ChatDateGroup> groups) {
    final items = <ChatItem>[];
    for (final group in groups) {
      items.add(ChatItem.dateHeader(group.date));
      items.addAll(group.messages.map(ChatItem.message));
    }
    return items;
  }
}

// ---------------------------------------------------------------------------
// Mark As Read
// ---------------------------------------------------------------------------

@riverpod
class MarkReadController extends _$MarkReadController {
  @override
  FutureOr<void> build() {}

  Future<void> markAsRead(ChatRequest request) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(chatRepositoryProvider).markAsRead(request),
    );
  }
}

// ---------------------------------------------------------------------------
// Delete Messages
// ---------------------------------------------------------------------------

@riverpod
class DeleteMessagesController extends _$DeleteMessagesController {
  @override
  FutureOr<void> build() {}

  Future<void> deleteMessages(ChatDeleteRequest request) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(chatRepositoryProvider).deleteMessages(request),
    );
  }
}

// ---------------------------------------------------------------------------
// NEW — Kotlin endpoint controllers added below
// ---------------------------------------------------------------------------

// ---------------------------------------------------------------------------
// SendMessageController — @FormUrlEncoded send_message
// ---------------------------------------------------------------------------

/// State controller for sending a text/image-url message.
///
/// Covers:
///   - [send] → POST MessagingController/send_message (@FormUrlEncoded)
@riverpod
class SendMessageController extends _$SendMessageController {
  @override
  AsyncValue<ChatResponse?> build() => const AsyncValue.data(null);

  /// Usage in UI:
  /// ```dart
  /// await ref.read(sendMessageControllerProvider.notifier).send(
  ///   token: loginData.token,
  ///   senderId: loginData.id,
  ///   receiverId: '42',
  ///   message: 'Hello!',
  ///   image: '',
  /// );
  /// ```
  Future<void> send({
    required String token,
    required String senderId,
    required String receiverId,
    required String message,
    required String image,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(chatRepositoryProvider).sendMessage(
        token: token,
        senderId: senderId,
        receiverId: receiverId,
        message: message,
        image: image,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SendMessageMultipartController — @Multipart multipart_send_message
// ---------------------------------------------------------------------------

/// State controller for sending a message with optional image file.
///
/// Covers:
///   - [send] → POST MessagingController/multipart_send_message (@Multipart)
@riverpod
class SendMessageMultipartController extends _$SendMessageMultipartController {
  @override
  AsyncValue<ChatResponse?> build() => const AsyncValue.data(null);

  /// Usage in UI:
  /// ```dart
  /// await ref.read(sendMessageMultipartControllerProvider.notifier).send(
  ///   token: loginData.token,
  ///   senderId: loginData.id,
  ///   receiverId: '42',
  ///   message: '',
  ///   imageFile: pickedFile, // or null
  /// );
  /// ```
  Future<void> send({
    required String token,
    required String senderId,
    required String receiverId,
    required String message,
    File? imageFile,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(chatRepositoryProvider).sendMessageMultipart(
        token: token,
        senderId: senderId,
        receiverId: receiverId,
        message: message,
        imageFile: imageFile,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// ChatListController — GET chat_list + refresh + block check + read + delete
// ---------------------------------------------------------------------------

/// State controller for chat list and block/unblock status APIs.
///
/// Covers:
///   - [fetchChatList]          → GET  MessagingController/chat_list
///   - [fetchRefreshChatList]   → POST MessagingController/get_new_messages
///   - [fetchBlockUnblockStatus]→ GET  SocialGraphController/check_user_is_block_unblock
///   - [chatRead]               → POST MessagingController/mark_message_read (@Body + @Header)
///   - [deleteSingleMessage]    → POST MessagingController/delete_message    (@Body)
@riverpod
class ChatListController extends _$ChatListController {
  @override
  AsyncValue<ChatResponse?> build() => const AsyncValue.data(null);

  /// Usage in UI:
  /// ```dart
  /// await ref.read(chatListControllerProvider.notifier).fetchChatList(
  ///   senderId: loginData.id,
  ///   receiverId: '42',
  /// );
  /// ```
  Future<void> fetchChatList({
    required String senderId,
    required String receiverId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(chatRepositoryProvider).getChatList(
        senderId: senderId,
        receiverId: receiverId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(chatListControllerProvider.notifier).fetchRefreshChatList(
  ///   senderId: loginData.id,
  ///   receiverId: '42',
  /// );
  /// ```
  Future<void> fetchRefreshChatList({
    required String senderId,
    required String receiverId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(chatRepositoryProvider).getRefreshChatList(
        senderId: senderId,
        receiverId: receiverId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(chatListControllerProvider.notifier).fetchBlockUnblockStatus(
  ///   userId: loginData.id,
  ///   blockId: '42',
  /// );
  /// ```
  Future<void> fetchBlockUnblockStatus({
    required String userId,
    required String blockId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(chatRepositoryProvider).checkBlockUnblockStatus(
        userId: userId,
        blockId: blockId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(chatListControllerProvider.notifier).chatRead(
  ///   token: loginData.token,
  ///   body: ChatRequest(
  ///     senderId: loginData.id,
  ///     receiverId: '42',
  ///     chatIds: ['1', '2', '3'],
  ///   ),
  /// );
  /// ```
  Future<void> chatRead({
    required String token,
    required ChatRequest body,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(chatRepositoryProvider).chatRead(
        token: token,
        body: body,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(chatListControllerProvider.notifier).deleteSingleMessage(
  ///   body: ChatDeleteRequest(
  ///     senderId: loginData.id,
  ///     receiverId: '42',
  ///     deleteType: 'all',
  ///     chatIds: ['1', '2'],
  ///   ),
  /// );
  /// ```
  Future<void> deleteSingleMessage({
    required ChatDeleteRequest body,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(chatRepositoryProvider).deleteMessage(body: body),
    );
  }
}

// ---------------------------------------------------------------------------
// MessageListController — GET chat_list_with_unread_count
// ---------------------------------------------------------------------------

/// State controller for the Conversation List API.
///
/// Covers:
///   - [fetchMessageList] → GET MessagingController/chat_list_with_unread_count
@riverpod
class MessageListController extends _$MessageListController {
  @override
  AsyncValue<MessageResponse?> build() => const AsyncValue.data(null);

  /// Usage in UI:
  /// ```dart
  /// await ref.read(messageListControllerProvider.notifier)
  ///     .fetchMessageList(userId: loginData.id);
  /// ```
  Future<void> fetchMessageList({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(chatRepositoryProvider).getMessageList(userId: userId),
    );
  }
}