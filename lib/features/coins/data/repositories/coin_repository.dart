import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/quiz/data/models/quiz_response.dart';

part 'coin_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Coin endpoints.
///
/// Covers:
///   - GET  CatalogController/get_total_coins → [getCoinCount]
///   - POST CatalogController/add_coins       → [addCoin]       (@FormUrlEncoded)
///
/// Reuses [CoinResponse] from quiz feature
/// (Kotlin: com.uvk.internkart.ui.quiz).
class CoinRepository {
  CoinRepository(this._dio);

  final Dio _dio;

  // Coin
  static const String _getTotalCoinsEndpoint =
      'CatalogController/get_total_coins';
  static const String _addCoinsEndpoint =
      'CatalogController/add_coins';

  // ---------------------------------------------------------------------------
  // Get coin count
  // ---------------------------------------------------------------------------

  /// Fetches the user's total coin count.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// // Coin
  /// @GET("CatalogController/get_total_coins")
  /// suspend fun getCoinCount(
  ///     @Query("user_id") userId: String
  /// ): Response<CoinResponse>
  /// ```
  ///
  /// [userId] – Logged-in user's ID.
  ///
  /// Returns [CoinResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<CoinResponse> getCoinCount({required String userId}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _getTotalCoinsEndpoint,
      queryParameters: {
        'user_id': userId, // @Query("user_id")
      },
    );
    return CoinResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Add coin
  // ---------------------------------------------------------------------------

  /// Adds coins for the user for a given activity type.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("CatalogController/add_coins")
  /// suspend fun addCoin(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("user_id") userId: String,
  ///     @Field("type") type: String
  /// ): Response<CoinResponse>
  /// ```
  ///
  /// [token]  – Bearer/raw token from [LoginData.token].
  /// [key]    – AES encryption key (from generate_key step).
  /// [iv]     – AES IV (from generate_key step).
  /// [userId] – Logged-in user's ID.
  /// [type]   – Activity type for which coins are being added.
  ///
  /// Returns [CoinResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<CoinResponse> addCoin({
    required String token,
    required String key,
    required String iv,
    required String userId,
    required String type,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _addCoinsEndpoint,
      data: FormData.fromMap({
        'key': key,        // @Field("key")
        'iv': iv,          // @Field("iv")
        'user_id': userId, // @Field("user_id")
        'type': type,      // @Field("type")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
        headers: {'Authorization': token},                // @Header
      ),
    );
    return CoinResponse.fromJson(response.data!);
  }
}

@riverpod
CoinRepository coinRepository(CoinRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return CoinRepository(dio);
}