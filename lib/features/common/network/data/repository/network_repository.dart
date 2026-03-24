import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/common/network/data/models/network_response.dart';

part 'network_repository.g.dart';

/// Flutter/Dio equivalent of all Kotlin Retrofit Network Connection endpoints.
///
/// Covers (active endpoints only — commented-out alternatives preserved as comments):
///   - GET  SocialGraphController/new_connection_list        → [getNetworkConnection]
///   - GET  SocialGraphController/new_my_connection_list     → [getMyConnection]
///   - GET  SocialGraphController/new_get_send_request_list  → [getSendRequestList]
///   - GET  SocialGraphController/new_invitation_list        → [invitationList]
///   - POST SocialGraphController/new_send_request           → [sendRequest]        (@FormUrlEncoded)
///   - GET  SocialGraphController/new_cancel_connection_request → [cancelRequest]
///   - POST SocialGraphController/new_accept_request         → [acceptRequest]      (@FormUrlEncoded)
///   - POST SocialGraphController/new_reject_request         → [rejectRequest]      (@FormUrlEncoded)
///   - POST SocialGraphController/connection_list_details    → [connectionDetails]  (@FormUrlEncoded)
///   - GET  SocialGraphController/new_remove_user            → [removeConnection]
///   - POST SocialGraphController/new_user_block             → [blockConnection]    (@FormUrlEncoded)
class NetworkRepository {
  NetworkRepository(this._dio);

  final Dio _dio;

  // Commented-out alternative (kept for reference):
  // static const String _connectionListOldEndpoint =
  //     'SocialGraphController/connection_list';
  static const String _newConnectionListEndpoint =
      'SocialGraphController/new_connection_list';

  // Commented-out alternative (kept for reference):
  // static const String _myConnectionListOldEndpoint =
  //     'SocialGraphController/my_connection_list';
  static const String _newMyConnectionListEndpoint =
      'SocialGraphController/new_my_connection_list';

  static const String _newGetSendRequestListEndpoint =
      'SocialGraphController/new_get_send_request_list';
  // Commented-out alternative (kept for reference):
  // static const String _getSendRequestListOldEndpoint =
  //     'SocialGraphController/get_send_request_list';

  static const String _newInvitationListEndpoint =
      'SocialGraphController/new_invitation_list';
  // Commented-out alternative (kept for reference):
  // static const String _invitationListOldEndpoint =
  //     'SocialGraphController/invitation_list';

  static const String _newSendRequestEndpoint =
      'SocialGraphController/new_send_request';
  // Commented-out alternative (kept for reference):
  // static const String _sendRequestOldEndpoint =
  //     'SocialGraphController/send_request';
  // static const String _cancelRequestOldEndpoint =
  //     'SocialGraphController/cancel_connection_request';

  static const String _newCancelConnectionRequestEndpoint =
      'SocialGraphController/new_cancel_connection_request';

  static const String _newAcceptRequestEndpoint =
      'SocialGraphController/new_accept_request';
  // Commented-out alternative (kept for reference):
  // static const String _acceptRequestOldEndpoint =
  //     'SocialGraphController/accept_request';

  static const String _newRejectRequestEndpoint =
      'SocialGraphController/new_reject_request';
  // Commented-out alternative (kept for reference):
  // static const String _rejectRequestOldEndpoint =
  //     'SocialGraphController/reject_request';

  static const String _connectionListDetailsEndpoint =
      'SocialGraphController/connection_list_details';

  static const String _newRemoveUserEndpoint =
      'SocialGraphController/new_remove_user';
  // Commented-out alternative (kept for reference):
  // static const String _removeUserOldEndpoint =
  //     'SocialGraphController/remove_user';

  static const String _newUserBlockEndpoint =
      'SocialGraphController/new_user_block';
  // Commented-out alternative (kept for reference):
  // static const String _userBlockOldEndpoint =
  //     'SocialGraphController/user_block';

  // ---------------------------------------------------------------------------
  // Get network connection list
  // ---------------------------------------------------------------------------

  /// Fetches the full network connection list.
  ///
  /// Commented-out alternative (kept for reference):
  /// ```kotlin
  /// // @GET("SocialGraphController/connection_list")
  /// // suspend fun getNetworkConnection(
  /// //     @Query("user_id") user_id: String,
  /// //     @Query("keyword") keyword: String
  /// // ): Response<NetworkResponse>
  /// ```
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("SocialGraphController/new_connection_list")
  /// suspend fun getNetworkConnection(
  ///     @Query("key") key: String,
  ///     @Query("iv") iv: String,
  ///     @Query("user_id") user_id: String,
  ///     @Query("keyword") keyword: String
  /// ): Response<NetworkResponse>
  /// ```
  Future<NetworkResponse> getNetworkConnection({
    required String key,
    required String iv,
    required String userId,
    required String keyword,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newConnectionListEndpoint,
      queryParameters: {
        'key': key,        // @Query("key")
        'iv': iv,          // @Query("iv")
        'user_id': userId, // @Query("user_id")
        'keyword': keyword,// @Query("keyword")
      },
    );
    return NetworkResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get my connection list
  // ---------------------------------------------------------------------------

  /// Fetches the current user's own connection list.
  ///
  /// Commented-out alternative (kept for reference):
  /// ```kotlin
  /// // @GET("SocialGraphController/my_connection_list")
  /// // suspend fun getMyConnection(
  /// //     @Query("user_id") user_id: String,
  /// //     @Query("keyword") keyword: String
  /// // ): Response<NetworkResponse>
  /// ```
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("SocialGraphController/new_my_connection_list")
  /// suspend fun getMyConnection(
  ///     @Query("key") key: String,
  ///     @Query("iv") iv: String,
  ///     @Query("user_id") user_id: String,
  ///     @Query("keyword") keyword: String
  /// ): Response<NetworkResponse>
  /// ```
  Future<NetworkResponse> getMyConnection({
    required String key,
    required String iv,
    required String userId,
    required String keyword,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newMyConnectionListEndpoint,
      queryParameters: {
        'key': key,
        'iv': iv,
        'user_id': userId,
        'keyword': keyword,
      },
    );
    return NetworkResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get send request list
  // ---------------------------------------------------------------------------

  /// Fetches the list of sent connection requests.
  ///
  /// Commented-out alternative (kept for reference):
  /// ```kotlin
  /// // @GET("SocialGraphController/get_send_request_list")
  /// // suspend fun getSendRequestList(
  /// //     @Query("sender_id") user_id: String
  /// // ): Response<NetworkResponse>
  /// ```
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("SocialGraphController/new_get_send_request_list")
  /// suspend fun getSendRequestList(
  ///     @Query("key") key: String,
  ///     @Query("iv") iv: String,
  ///     @Query("sender_id") user_id: String
  /// ): Response<NetworkResponse>
  /// ```
  Future<NetworkResponse> getSendRequestList({
    required String key,
    required String iv,
    required String userId, // @Query("sender_id") — param named user_id in Kotlin
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newGetSendRequestListEndpoint,
      queryParameters: {
        'key': key,
        'iv': iv,
        'sender_id': userId, // @Query("sender_id")
      },
    );
    return NetworkResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Invitation list
  // ---------------------------------------------------------------------------

  /// Fetches the list of incoming connection invitations.
  ///
  /// Commented-out alternative (kept for reference):
  /// ```kotlin
  /// // @GET("SocialGraphController/invitation_list")
  /// // suspend fun invitationList(
  /// //     @Query("user_id") user_id: String
  /// // ): Response<NetworkResponse>
  /// ```
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("SocialGraphController/new_invitation_list")
  /// suspend fun invitationList(
  ///     @Query("key") key: String,
  ///     @Query("iv") iv: String,
  ///     @Query("user_id") user_id: String
  /// ): Response<NetworkResponse>
  /// ```
  Future<NetworkResponse> invitationList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newInvitationListEndpoint,
      queryParameters: {
        'key': key,
        'iv': iv,
        'user_id': userId,
      },
    );
    return NetworkResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Send request
  // ---------------------------------------------------------------------------

  /// Sends a connection request to another user.
  ///
  /// Commented-out alternative (kept for reference):
  /// ```kotlin
  /// // @FormUrlEncoded
  /// // @POST("SocialGraphController/send_request")
  /// // suspend fun sendRequest(
  /// //     @Header("Authorization") token: String,
  /// //     @Field("sender_id") sender_id: String,
  /// //     @Field("receiver_id") receiver_id: String
  /// // ): Response<NetworkResponse>
  /// ```
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("SocialGraphController/new_send_request")
  /// suspend fun sendRequest(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("sender_id") sender_id: String,
  ///     @Field("receiver_id") receiver_id: String
  /// ): Response<NetworkResponse>
  /// ```
  Future<NetworkResponse> sendRequest({
    required String token,
    required String key,
    required String iv,
    required String senderId,
    required String receiverId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _newSendRequestEndpoint,
      data: FormData.fromMap({
        'key': key,                  // @Field("key")
        'iv': iv,                    // @Field("iv")
        'sender_id': senderId,       // @Field("sender_id")
        'receiver_id': receiverId,   // @Field("receiver_id")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
        headers: {'Authorization': token},                // @Header
      ),
    );
    return NetworkResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Cancel request
  // ---------------------------------------------------------------------------

  /// Cancels a previously sent connection request.
  ///
  /// Commented-out alternative (kept for reference):
  /// ```kotlin
  /// // @GET("SocialGraphController/cancel_connection_request")
  /// // suspend fun cancelRequest(
  /// //     @Query("sender_id") user_id: String,
  /// //     @Query("network_id") network_id: String,
  /// // ): Response<NetworkResponse>
  /// ```
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("SocialGraphController/new_cancel_connection_request")
  /// suspend fun cancelRequest(
  ///     @Query("key") key: String,
  ///     @Query("iv") iv: String,
  ///     @Query("sender_id") user_id: String,
  ///     @Query("network_id") network_id: String,
  /// ): Response<NetworkResponse>
  /// ```
  Future<NetworkResponse> cancelRequest({
    required String key,
    required String iv,
    required String userId,    // @Query("sender_id") — param named user_id in Kotlin
    required String networkId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newCancelConnectionRequestEndpoint,
      queryParameters: {
        'key': key,
        'iv': iv,
        'sender_id': userId,      // @Query("sender_id")
        'network_id': networkId,  // @Query("network_id")
      },
    );
    return NetworkResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Accept request
  // ---------------------------------------------------------------------------

  /// Accepts an incoming connection request.
  ///
  /// Commented-out alternative (kept for reference):
  /// ```kotlin
  /// // @FormUrlEncoded
  /// // @POST("SocialGraphController/accept_request")
  /// // suspend fun acceptRequest(
  /// //     @Header("Authorization") token: String,
  /// //     @Field("network_id") network_id: String,
  /// //     @Field("receiver_id") receiver_id: String
  /// // ): Response<NetworkResponse>
  /// ```
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("SocialGraphController/new_accept_request")
  /// suspend fun acceptRequest(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("network_id") network_id: String,
  ///     @Field("receiver_id") receiver_id: String
  /// ): Response<NetworkResponse>
  /// ```
  Future<NetworkResponse> acceptRequest({
    required String token,
    required String key,
    required String iv,
    required String networkId,
    required String receiverId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _newAcceptRequestEndpoint,
      data: FormData.fromMap({
        'key': key,                  // @Field("key")
        'iv': iv,                    // @Field("iv")
        'network_id': networkId,     // @Field("network_id")
        'receiver_id': receiverId,   // @Field("receiver_id")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded',
        headers: {'Authorization': token},
      ),
    );
    return NetworkResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Reject request
  // ---------------------------------------------------------------------------

  /// Rejects an incoming connection request.
  ///
  /// Commented-out alternative (kept for reference):
  /// ```kotlin
  /// // @FormUrlEncoded
  /// // @POST("SocialGraphController/reject_request")
  /// // suspend fun rejectRequest(
  /// //     @Header("Authorization") token: String,
  /// //     @Field("network_id") network_id: String,
  /// //     @Field("receiver_id") receiver_id: String
  /// // ): Response<NetworkResponse>
  /// ```
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("SocialGraphController/new_reject_request")
  /// suspend fun rejectRequest(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("network_id") network_id: String,
  ///     @Field("receiver_id") receiver_id: String
  /// ): Response<NetworkResponse>
  /// ```
  Future<NetworkResponse> rejectRequest({
    required String token,
    required String key,
    required String iv,
    required String networkId,
    required String receiverId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _newRejectRequestEndpoint,
      data: FormData.fromMap({
        'key': key,
        'iv': iv,
        'network_id': networkId,
        'receiver_id': receiverId,
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded',
        headers: {'Authorization': token},
      ),
    );
    return NetworkResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Connection details
  // ---------------------------------------------------------------------------

  /// Fetches detailed info about a specific connection.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("SocialGraphController/connection_list_details")
  /// suspend fun connectionDetails(
  ///     @Header("Authorization") token: String,
  ///     @Field("user_id") user_id: String,
  ///     @Field("network_id") network_id: String
  /// ): Response<NetworkResponse>
  /// ```
  Future<NetworkResponse> connectionDetails({
    required String token,
    required String userId,
    required String networkId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _connectionListDetailsEndpoint,
      data: FormData.fromMap({
        'user_id': userId,       // @Field("user_id")
        'network_id': networkId, // @Field("network_id")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded',
        headers: {'Authorization': token},
      ),
    );
    return NetworkResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Remove connection
  // ---------------------------------------------------------------------------

  /// Removes an existing connection.
  ///
  /// Commented-out alternative (kept for reference):
  /// ```kotlin
  /// // @GET("SocialGraphController/remove_user")
  /// // suspend fun removeConnection(
  /// //     @Query("network_id") network_id: String,
  /// //     @Query("user_id") user_id: String
  /// // ): Response<NetworkResponse>
  /// ```
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("SocialGraphController/new_remove_user")
  /// suspend fun removeConnection(
  ///     @Query("key") key: String,
  ///     @Query("iv") iv: String,
  ///     @Query("network_id") network_id: String,
  ///     @Query("user_id") user_id: String
  /// ): Response<NetworkResponse>
  /// ```
  Future<NetworkResponse> removeConnection({
    required String key,
    required String iv,
    required String networkId,
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newRemoveUserEndpoint,
      queryParameters: {
        'key': key,
        'iv': iv,
        'network_id': networkId, // @Query("network_id")
        'user_id': userId,       // @Query("user_id")
      },
    );
    return NetworkResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Block/unblock connection
  // ---------------------------------------------------------------------------

  /// Blocks or unblocks a connection.
  ///
  /// Commented-out alternative (kept for reference):
  /// ```kotlin
  /// // @FormUrlEncoded
  /// // @POST("SocialGraphController/user_block")
  /// // suspend fun blockConnection(
  /// //     @Field("user_id") user_id: String,
  /// //     @Field("block_id") block_id: String,
  /// //     @Field("action") action: String
  /// // ): Response<NetworkResponse>
  /// ```
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("SocialGraphController/new_user_block")
  /// suspend fun blockConnection(
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("user_id") user_id: String,
  ///     @Field("block_id") block_id: String,
  ///     @Field("action") action: String
  /// ): Response<NetworkResponse>
  /// ```
  ///
  /// Note: No `@Header("Authorization")` on this endpoint — matches Kotlin exactly.
  Future<NetworkResponse> blockConnection({
    required String key,
    required String iv,
    required String userId,
    required String blockId,
    required String action,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _newUserBlockEndpoint,
      data: FormData.fromMap({
        'key': key,          // @Field("key")
        'iv': iv,            // @Field("iv")
        'user_id': userId,   // @Field("user_id")
        'block_id': blockId, // @Field("block_id")
        'action': action,    // @Field("action")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
        // No @Header("Authorization") on this endpoint
      ),
    );
    return NetworkResponse.fromJson(response.data!);
  }
}

@riverpod
NetworkRepository networkRepository(NetworkRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return NetworkRepository(dio);
}