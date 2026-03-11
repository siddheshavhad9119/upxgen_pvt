import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/chat_models.dart';
import '../../data/repository/chat_repository.dart';

part 'chat_controller.g.dart';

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
      final res = await ref.read(chatRepositoryProvider).getChatHistory(request);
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