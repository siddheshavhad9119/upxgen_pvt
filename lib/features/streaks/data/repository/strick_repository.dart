import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/streaks/data/models/total_strick_response.dart';

part 'strick_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Streak Summary endpoint.
///
/// Covers:
///   - POST CatalogController/new_get_streak_summary → [getStrickSummary]  (@FormUrlEncoded)
class StrickRepository {
  StrickRepository(this._dio);

  final Dio _dio;

  static const String _newGetStreakSummaryEndpoint =
      'CatalogController/new_get_streak_summary';

  // ---------------------------------------------------------------------------
  // Get streak summary
  // ---------------------------------------------------------------------------

  /// Fetches the user's full streak summary.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("CatalogController/new_get_streak_summary")
  /// suspend fun getStrickSummary(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("user_id") userId: String
  /// ): Response<TotalStrickResponse>
  /// ```
  ///
  /// [token]  – Bearer/raw token from [LoginData.token].
  /// [key]    – AES encryption key (from generate_key step).
  /// [iv]     – AES IV (from generate_key step).
  /// [userId] – Logged-in user's ID.
  ///
  /// Returns [TotalStrickResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<TotalStrickResponse> getStrickSummary({
    required String token,
    required String key,
    required String iv,
    required String userId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _newGetStreakSummaryEndpoint,
      data: FormData.fromMap({
        'key': key,        // @Field("key")
        'iv': iv,          // @Field("iv")
        'user_id': AESUtil.encrypt(   // ← encrypt it, same as login fields
          data:      userId,
          base64Key: key,
          base64Iv:  iv,
        ),
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
        headers: {'Authorization': token},                // @Header
      ),
    );
    // ← Pass key + iv so all encrypted response fields get decrypted
    return TotalStrickResponse.fromJson(
      response.data!,
      key: key,
      iv:  iv,
    );
  }
}

@riverpod
StrickRepository strickRepository(StrickRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return StrickRepository(dio);
}