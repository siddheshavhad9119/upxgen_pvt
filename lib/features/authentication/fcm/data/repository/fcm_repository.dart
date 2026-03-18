import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/authentication/fcm/data/models/fcm_response.dart';

part 'fcm_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit FCM Token endpoint.
///
/// Covers:
///   - POST AuthController/update_token → [saveToken]
class FcmRepository {
  FcmRepository(this._dio);

  final Dio _dio;

  static const String _updateTokenEndpoint = 'AuthController/update_token';

  // ---------------------------------------------------------------------------
  // Save FCM token
  // ---------------------------------------------------------------------------

  /// Saves the FCM device token for the given user.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("AuthController/update_token")
  /// suspend fun saveToken(
  ///     @Field("user_id") user_id: String,
  ///     @Field("token") token: String,
  /// ): Response<FcmResponse>
  /// ```
  ///
  /// [userId] – Logged-in user's ID.
  /// [token]  – FCM device registration token.
  ///
  /// Returns [FcmResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<FcmResponse> saveToken({
    required String userId,
    required String token,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _updateTokenEndpoint,
      data: FormData.fromMap({
        'user_id': userId, // @Field("user_id")
        'token': token,    // @Field("token")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
      ),
    );
    return FcmResponse.fromJson(response.data!);
  }
}

@riverpod
FcmRepository fcmRepository(FcmRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return FcmRepository(dio);
}