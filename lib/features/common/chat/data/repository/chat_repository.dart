import 'dart:io';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import '../models/chat_models.dart';

part 'chat_repository.g.dart';

class ChatRepository {
  final Dio _dio;

  ChatRepository(this._dio);

  // ---------------------------------------------------------------------------
  // EXISTING — preserved exactly as-is
  // ---------------------------------------------------------------------------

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

  // ---------------------------------------------------------------------------
  // NEW — Kotlin endpoints added below
  // ---------------------------------------------------------------------------

  // ---------------------------------------------------------------------------
  // Send message (@FormUrlEncoded)
  // ---------------------------------------------------------------------------

  /// Sends a text/image-url message.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("MessagingController/send_message")
  /// suspend fun sendMessage(
  ///     @Header("Authorization") token: String,
  ///     @Field("sender_id") senderId: String,
  ///     @Field("receiver_id") receiverId: String,
  ///     @Field("message") message: String,
  ///     @Field("image") image: String
  /// ): Response<ChatResponse>
  /// ```
  Future<ChatResponse> sendMessage({
    required String token,
    required String senderId,
    required String receiverId,
    required String message,
    required String image,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'MessagingController/send_message',
      data: FormData.fromMap({
        'sender_id': senderId,     // @Field("sender_id")
        'receiver_id': receiverId, // @Field("receiver_id")
        'message': message,        // @Field("message")
        'image': image,            // @Field("image")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
        headers: {'Authorization': token},                // @Header
      ),
    );
    return ChatResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Send message multipart (@Multipart with optional image file)
  // ---------------------------------------------------------------------------

  /// Sends a message with an optional image file attachment.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @Multipart
  /// @POST("MessagingController/multipart_send_message")
  /// suspend fun sendMessageMultipart(
  ///     @Header("Authorization") token: String,
  ///     @Part("sender_id") senderId: RequestBody,
  ///     @Part("receiver_id") receiverId: RequestBody,
  ///     @Part("message") message: RequestBody,
  ///     @Part image: MultipartBody.Part?
  /// ): Response<ChatResponse>
  /// ```
  ///
  /// [imageFile] – Optional local [File] for image upload. Pass `null` for text-only.
  Future<ChatResponse> sendMessageMultipart({
    required String token,
    required String senderId,
    required String receiverId,
    required String message,
    File? imageFile, // @Part image: MultipartBody.Part?
  }) async {
    final formData = FormData.fromMap({
      'sender_id': senderId,     // @Part("sender_id")
      'receiver_id': receiverId, // @Part("receiver_id")
      'message': message,        // @Part("message")
    });

    // image — optional file part — mirrors MultipartBody.Part?
    if (imageFile != null) {
      formData.files.add(
        MapEntry(
          'image',
          await MultipartFile.fromFile(
            imageFile.path,
            filename: imageFile.path.split('/').last,
          ),
        ),
      );
    }

    final response = await _dio.post<Map<String, dynamic>>(
      'MessagingController/multipart_send_message',
      data: formData,
      options: Options(
        contentType: 'multipart/form-data', // @Multipart
        headers: {'Authorization': token},  // @Header
      ),
    );
    return ChatResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get chat list
  // ---------------------------------------------------------------------------

  /// Fetches the full chat history between sender and receiver.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("MessagingController/chat_list")
  /// suspend fun getChatList(
  ///     @Query("sender_id") sender_id: String,
  ///     @Query("receiver_id") receiver_id: String
  /// ): Response<ChatResponse>
  /// ```
  Future<ChatResponse> getChatList({
    required String senderId,
    required String receiverId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'MessagingController/chat_list',
      queryParameters: {
        'sender_id': senderId,     // @Query("sender_id")
        'receiver_id': receiverId, // @Query("receiver_id")
      },
    );
    return ChatResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get refresh chat list (new messages)
  // ---------------------------------------------------------------------------

  /// Fetches only the latest/unread messages between sender and receiver.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("MessagingController/get_new_messages")
  /// suspend fun getRefreshChatList(
  ///     @Field("sender_id") senderId: String,
  ///     @Field("receiver_id") receiverId: String
  /// ): Response<ChatResponse>
  /// ```
  Future<ChatResponse> getRefreshChatList({
    required String senderId,
    required String receiverId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'MessagingController/get_new_messages',
      data: FormData.fromMap({
        'sender_id': senderId,     // @Field("sender_id")
        'receiver_id': receiverId, // @Field("receiver_id")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
      ),
    );
    return ChatResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Check block/unblock status
  // ---------------------------------------------------------------------------

  /// Checks whether a user has blocked or unblocked another user.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("SocialGraphController/check_user_is_block_unblock")
  /// suspend fun checkBlockUnblockStatus(
  ///     @Query("user_id") user_id: String,
  ///     @Query("block_id") block_id: String
  /// ): Response<ChatResponse>
  /// ```
  Future<ChatResponse> checkBlockUnblockStatus({
    required String userId,
    required String blockId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'SocialGraphController/check_user_is_block_unblock',
      queryParameters: {
        'user_id': userId,   // @Query("user_id")
        'block_id': blockId, // @Query("block_id")
      },
    );
    return ChatResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get message list (conversation list with unread count)
  // ---------------------------------------------------------------------------

  /// Fetches the conversation list with unread message counts.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("MessagingController/chat_list_with_unread_count")
  /// suspend fun getMessageList(
  ///     @Query("user_id") user_id: String
  /// ): Response<MessageResponse>
  /// ```
  Future<MessageResponse> getMessageList({required String userId}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'MessagingController/chat_list_with_unread_count',
      queryParameters: {
        'user_id': userId, // @Query("user_id")
      },
    );
    return MessageResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Mark message read (@Body + @Header)
  // ---------------------------------------------------------------------------

  /// Marks messages as read using the server endpoint.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @POST("MessagingController/mark_message_read")
  /// suspend fun chatRead(
  ///     @Header("Authorization") token: String,
  ///     @Body body: ChatRequest
  /// ): ChatResponse
  /// ```
  ///
  /// Note: returns [ChatResponse] directly (not Response<ChatResponse>) — matches Kotlin.
  Future<ChatResponse> chatRead({
    required String token,
    required ChatRequest body,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'MessagingController/mark_message_read',
      data: body.toJson(), // @Body
      options: Options(
        headers: {'Authorization': token}, // @Header
      ),
    );
    return ChatResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Delete message (@Body)
  // ---------------------------------------------------------------------------

  /// Deletes messages.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @POST("MessagingController/delete_message")
  /// suspend fun deleteMessage(@Body body: ChatDeleteRequest): ChatResponse
  /// ```
  ///
  /// Note: returns [ChatResponse] directly (not Response<ChatResponse>) — matches Kotlin.
  Future<ChatResponse> deleteMessage({
    required ChatDeleteRequest body,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'MessagingController/delete_message',
      data: body.toJson(), // @Body
    );
    return ChatResponse.fromJson(response.data!);
  }
}

@riverpod
ChatRepository chatRepository(ChatRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return ChatRepository(dio);
}