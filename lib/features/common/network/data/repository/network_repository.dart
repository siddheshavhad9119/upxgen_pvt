import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/common/network/data/models/network_response.dart';

part 'network_repository.g.dart';

/// Flutter/Dio equivalent of all Kotlin Retrofit Network Connection endpoints.
class NetworkRepository {
  NetworkRepository(this._dio);

  final Dio _dio;

  // ── validateStatus: never throw on any HTTP status ─────────────────────────
  // The server returns 500 when data is empty / params are wrong.
  // We catch it and return an empty NetworkResponse instead of crashing the UI.
  static final Options _getOpts = Options(
    validateStatus: (_) => true, // accept ALL status codes — never throw
  );

  static Options _postOpts({required String token}) => Options(
    contentType: 'application/x-www-form-urlencoded',
    headers: token.isNotEmpty ? {'Authorization': token} : {},
    validateStatus: (_) => true,
  );

  static final Options _postNoAuthOpts = Options(
    contentType: 'application/x-www-form-urlencoded',
    validateStatus: (_) => true,
  );

  // ── safe parse helper ──────────────────────────────────────────────────────
  // If server returns 500 / non-JSON / null → return empty NetworkResponse
  // instead of throwing, so the UI shows "empty" not "error".
  NetworkResponse _parse(Response<Map<String, dynamic>> response) {
    try {
      final data = response.data;
      if (data == null) return const NetworkResponse();
      return NetworkResponse.fromJson(data);
    } catch (_) {
      return const NetworkResponse();
    }
  }

  // ── Endpoints ──────────────────────────────────────────────────────────────

  static const String _newConnectionListEndpoint =
      'SocialGraphController/new_connection_list';
  static const String _newMyConnectionListEndpoint =
      'SocialGraphController/new_my_connection_list';
  static const String _newGetSendRequestListEndpoint =
      'SocialGraphController/new_get_send_request_list';
  static const String _newInvitationListEndpoint =
      'SocialGraphController/new_invitation_list';
  static const String _newSendRequestEndpoint =
      'SocialGraphController/new_send_request';
  static const String _newCancelConnectionRequestEndpoint =
      'SocialGraphController/new_cancel_connection_request';
  static const String _newAcceptRequestEndpoint =
      'SocialGraphController/new_accept_request';
  static const String _newRejectRequestEndpoint =
      'SocialGraphController/new_reject_request';
  static const String _connectionListDetailsEndpoint =
      'SocialGraphController/connection_list_details';
  static const String _newRemoveUserEndpoint =
      'SocialGraphController/new_remove_user';
  static const String _newUserBlockEndpoint =
      'SocialGraphController/new_user_block';

  // ---------------------------------------------------------------------------
  // GET  new_connection_list
  // ---------------------------------------------------------------------------
  Future<NetworkResponse> getNetworkConnection({
    required String key,
    required String iv,
    required String userId,
    required String keyword,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newConnectionListEndpoint,
      queryParameters: {
        'key': key,
        'iv': iv,
        'user_id': userId,
        'keyword': keyword,
      },
      options: _getOpts,
    );
    return _parse(response);
  }

  // ---------------------------------------------------------------------------
  // GET  new_my_connection_list
  // ---------------------------------------------------------------------------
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
      options: _getOpts,
    );
    return _parse(response);
  }

  // ---------------------------------------------------------------------------
  // GET  new_get_send_request_list
  // ---------------------------------------------------------------------------
  Future<NetworkResponse> getSendRequestList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newGetSendRequestListEndpoint,
      queryParameters: {'key': key, 'iv': iv, 'sender_id': userId},
      options: _getOpts,
    );
    return _parse(response);
  }

  // ---------------------------------------------------------------------------
  // GET  new_invitation_list
  // ---------------------------------------------------------------------------
  Future<NetworkResponse> invitationList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newInvitationListEndpoint,
      queryParameters: {'key': key, 'iv': iv, 'user_id': userId},
      options: _getOpts,
    );
    return _parse(response);
  }

  // ---------------------------------------------------------------------------
  // POST new_send_request  (@FormUrlEncoded)
  // ---------------------------------------------------------------------------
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
        'key': key,
        'iv': iv,
        'sender_id': senderId,
        'receiver_id': receiverId,
      }),
      options: _postOpts(token: token),
    );
    return _parse(response);
  }

  // ---------------------------------------------------------------------------
  // GET  new_cancel_connection_request
  // ---------------------------------------------------------------------------
  Future<NetworkResponse> cancelRequest({
    required String key,
    required String iv,
    required String userId,
    required String networkId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newCancelConnectionRequestEndpoint,
      queryParameters: {
        'key': key,
        'iv': iv,
        'sender_id': userId,
        'network_id': networkId,
      },
      options: _getOpts,
    );
    return _parse(response);
  }

  // ---------------------------------------------------------------------------
  // POST new_accept_request  (@FormUrlEncoded)
  // ---------------------------------------------------------------------------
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
        'key': key,
        'iv': iv,
        'network_id': networkId,
        'receiver_id': receiverId,
      }),
      options: _postOpts(token: token),
    );
    return _parse(response);
  }

  // ---------------------------------------------------------------------------
  // POST new_reject_request  (@FormUrlEncoded)
  // ---------------------------------------------------------------------------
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
      options: _postOpts(token: token),
    );
    return _parse(response);
  }

  // ---------------------------------------------------------------------------
  // POST connection_list_details  (@FormUrlEncoded)
  // ---------------------------------------------------------------------------
  Future<NetworkResponse> connectionDetails({
    required String token,
    required String userId,
    required String networkId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _connectionListDetailsEndpoint,
      data: FormData.fromMap({'user_id': userId, 'network_id': networkId}),
      options: _postOpts(token: token),
    );
    return _parse(response);
  }

  // ---------------------------------------------------------------------------
  // GET  new_remove_user
  // ---------------------------------------------------------------------------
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
        'network_id': networkId,
        'user_id': userId,
      },
      options: _getOpts,
    );
    return _parse(response);
  }

  // ---------------------------------------------------------------------------
  // POST new_user_block  (@FormUrlEncoded, no Auth header)
  // ---------------------------------------------------------------------------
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
        'key': key,
        'iv': iv,
        'user_id': userId,
        'block_id': blockId,
        'action': action,
      }),
      options: _postNoAuthOpts,
    );
    return _parse(response);
  }
}

@riverpod
NetworkRepository networkRepository(NetworkRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return NetworkRepository(dio);
}
