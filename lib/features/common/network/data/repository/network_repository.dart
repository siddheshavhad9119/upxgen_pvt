import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:encrypt/encrypt.dart' as enc;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/common/network/data/models/network_response.dart';

part 'network_repository.g.dart';

// =============================================================================
// AES Helpers  (CBC / PKCS7 — same key+iv from login)
// =============================================================================

/// Encrypt [plainText] → Base64 cipher string.
String _encrypt(String plainText, String base64Key, String base64Iv) {
  if (plainText.isEmpty) return plainText;
  final key = enc.Key(base64Decode(base64Key));
  final iv = enc.IV(base64Decode(base64Iv));
  final encrypter = enc.Encrypter(
    enc.AES(key, mode: enc.AESMode.cbc, padding: 'PKCS7'),
  );
  return encrypter.encrypt(plainText, iv: iv).base64;
}

/// Decrypt Base64 cipher string → plain text.
/// Returns the original value unchanged if decryption fails (safe fallback).
String _decrypt(String cipherBase64, String base64Key, String base64Iv) {
  if (cipherBase64.isEmpty) return cipherBase64;
  try {
    final key = enc.Key(base64Decode(base64Key));
    final iv = enc.IV(base64Decode(base64Iv));
    final encrypter = enc.Encrypter(
      enc.AES(key, mode: enc.AESMode.cbc, padding: 'PKCS7'),
    );
    return encrypter.decrypt64(cipherBase64, iv: iv);
  } catch (_) {
    return cipherBase64; // not encrypted / already plain — return as-is
  }
}

/// Decrypt every field of a [NetworkData] object.
NetworkData _decryptData(NetworkData d, String key, String iv) {
  return d.copyWith(
    id: _decrypt(d.id, key, iv),
    role_id: _decrypt(d.role_id, key, iv),
    name: _decrypt(d.name, key, iv),
    profile_image: _decrypt(d.profile_image, key, iv),
    designation: _decrypt(d.designation, key, iv),
    connected_user_designation: _decrypt(d.connected_user_designation, key, iv),
    email: _decrypt(d.email, key, iv),
    address: _decrypt(d.address, key, iv),
    college_name: _decrypt(d.college_name, key, iv),
    emp_company_name: _decrypt(d.emp_company_name, key, iv),
    skill: _decrypt(d.skill, key, iv),
    company_name: _decrypt(d.company_name, key, iv),
    connected_user_company_name: _decrypt(
      d.connected_user_company_name,
      key,
      iv,
    ),
    request_status: _decrypt(d.request_status, key, iv),
    network_connection_id: _decrypt(d.network_connection_id, key, iv),
    network_id: _decrypt(d.network_id, key, iv),
    connected_user_id: _decrypt(d.connected_user_id, key, iv),
    connected_user_name: _decrypt(d.connected_user_name, key, iv),
    block_status: _decrypt(d.block_status, key, iv),
    pincode: _decrypt(d.pincode, key, iv),
    aadhar_image: _decrypt(d.aadhar_image, key, iv),
    state_name: _decrypt(d.state_name, key, iv),
    district_name: _decrypt(d.district_name, key, iv),
    mentor_skill: _decrypt(d.mentor_skill, key, iv),
    mentor_education: _decrypt(d.mentor_education, key, iv),
    mentor_specialization: _decrypt(d.mentor_specialization, key, iv),
    mentor_experience: _decrypt(d.mentor_experience, key, iv),
  );
}

/// Parse + decrypt the full response in one step.
NetworkResponse _parseAndDecrypt(
  Response<Map<String, dynamic>> response,
  String key,
  String iv,
) {
  final data = response.data;
  if (data == null) return const NetworkResponse();
  try {
    final raw = NetworkResponse.fromJson(data);
    final decryptedList = raw.data
        .map((d) => _decryptData(d, key, iv))
        .toList();
    return raw.copyWith(data: decryptedList);
  } catch (e) {
    return const NetworkResponse();
  }
}

// =============================================================================
// NetworkRepository
// =============================================================================

class NetworkRepository {
  NetworkRepository(this._dio);

  final Dio _dio;

  // ── Options ───────────────────────────────────────────────────────────────

  static final Options _getOpts = Options(
    validateStatus: (_) => true,
    receiveTimeout: const Duration(seconds: 60),
    sendTimeout: const Duration(seconds: 60),
  );

  static Options _postOpts({required String token}) => Options(
    contentType: 'application/x-www-form-urlencoded',
    headers: token.isNotEmpty ? {'Authorization': token} : {},
    validateStatus: (_) => true,
    receiveTimeout: const Duration(seconds: 60),
    sendTimeout: const Duration(seconds: 60),
  );

  static final Options _postNoAuthOpts = Options(
    contentType: 'application/x-www-form-urlencoded',
    validateStatus: (_) => true,
    receiveTimeout: const Duration(seconds: 60),
    sendTimeout: const Duration(seconds: 60),
  );

  // ── Endpoints ─────────────────────────────────────────────────────────────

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
        'user_id': _encrypt(userId, key, iv),
        'keyword': keyword,
      },
      options: _getOpts,
    );
    return _parseAndDecrypt(response, key, iv);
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
        'user_id': _encrypt(userId, key, iv),
        'keyword': keyword,
      },
      options: _getOpts,
    );
    return _parseAndDecrypt(response, key, iv);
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
      queryParameters: {
        'key': key,
        'iv': iv,
        'sender_id': _encrypt(userId, key, iv),
      },
      options: _getOpts,
    );
    return _parseAndDecrypt(response, key, iv);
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
      queryParameters: {
        'key': key,
        'iv': iv,
        'user_id': _encrypt(userId, key, iv),
      },
      options: _getOpts,
    );
    return _parseAndDecrypt(response, key, iv);
  }

  // ---------------------------------------------------------------------------
  // POST new_send_request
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
        'sender_id': _encrypt(senderId, key, iv),
        'receiver_id': _encrypt(receiverId, key, iv),
      }),
      options: _postOpts(token: token),
    );
    return _parseAndDecrypt(response, key, iv);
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
        'sender_id': _encrypt(userId, key, iv),
        'network_id': _encrypt(networkId, key, iv),
      },
      options: _getOpts,
    );
    return _parseAndDecrypt(response, key, iv);
  }

  // ---------------------------------------------------------------------------
  // POST new_accept_request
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
        'network_id': _encrypt(networkId, key, iv),
        'receiver_id': _encrypt(receiverId, key, iv),
      }),
      options: _postOpts(token: token),
    );
    return _parseAndDecrypt(response, key, iv);
  }

  // ---------------------------------------------------------------------------
  // POST new_reject_request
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
        'network_id': _encrypt(networkId, key, iv),
        'receiver_id': _encrypt(receiverId, key, iv),
      }),
      options: _postOpts(token: token),
    );
    return _parseAndDecrypt(response, key, iv);
  }

  // ---------------------------------------------------------------------------
  // POST connection_list_details
  // ---------------------------------------------------------------------------
  Future<NetworkResponse> connectionDetails({
    required String token,
    required String key,
    required String iv,
    required String userId,
    required String networkId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _connectionListDetailsEndpoint,
      data: FormData.fromMap({
        'user_id': _encrypt(userId, key, iv),
        'network_id': _encrypt(networkId, key, iv),
      }),
      options: _postOpts(token: token),
    );
    return _parseAndDecrypt(response, key, iv);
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
        'network_id': _encrypt(networkId, key, iv),
        'user_id': _encrypt(userId, key, iv),
      },
      options: _getOpts,
    );
    return _parseAndDecrypt(response, key, iv);
  }

  // ---------------------------------------------------------------------------
  // POST new_user_block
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
        'user_id': _encrypt(userId, key, iv),
        'block_id': _encrypt(blockId, key, iv),
        'action': action, // plain text — not sensitive
      }),
      options: _postNoAuthOpts,
    );
    return _parseAndDecrypt(response, key, iv);
  }
}

@riverpod
NetworkRepository networkRepository(NetworkRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return NetworkRepository(dio);
}
