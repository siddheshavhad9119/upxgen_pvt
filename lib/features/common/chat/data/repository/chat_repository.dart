import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import '../models/chat_models.dart';

part 'chat_repository.g.dart';

class ChatRepository {
  final Dio _dio;

  ChatRepository(this._dio);

  /// Fetch chat history between two users.
  Future<ChatResponse> getChatHistory(ChatRequest request) async {
    final response = await _dio.post(
      'ChatController/get_chat', // adjust endpoint as needed
      data: request.toJson(),
    );
    return ChatResponse.fromJson(response.data as Map<String, dynamic>);
  }

  /// Mark messages as read.
  Future<void> markAsRead(ChatRequest request) async {
    await _dio.post(
      'ChatController/mark_read',
      data: request.toJson(),
    );
  }

  /// Delete messages (self / everyone).
  Future<void> deleteMessages(ChatDeleteRequest request) async {
    await _dio.post(
      'ChatController/delete_messages',
      data: request.toJson(),
    );
  }
}

@riverpod
ChatRepository chatRepository(ChatRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return ChatRepository(dio);
}