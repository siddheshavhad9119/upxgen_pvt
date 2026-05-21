import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/home/daily_active/data/models/sign_up_response.dart';


part 'daily_active_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Daily User Active endpoint.
///
/// Used for employee only — triggered on login to show the daily coin claim
/// flash popup. After 7 consecutive daily activations, 1 streak is completed.
///
/// Covers:
///   - POST CatalogController/daily_user_active_data → [dailyUserActive]  (@FormUrlEncoded)
///
/// Reuses [SignUpResponse] from registration feature
/// (Kotlin: com.uvk.internkart.ui.registration).
class DailyActiveRepository {
  DailyActiveRepository(this._dio);

  final Dio _dio;

  static const String _dailyUserActiveEndpoint =
      'CatalogController/daily_user_active_data';

  // ---------------------------------------------------------------------------
  // Daily user active
  // ---------------------------------------------------------------------------

  /// Marks the employee as active for the day and triggers the coin claim flow.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("CatalogController/daily_user_active_data")
  /// suspend fun dailyUserActive(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("user_id") userId: String
  /// ): Response<SignUpResponse>
  /// ```
  ///
  /// [token]  – Bearer/raw token from [LoginData.token].
  /// [key]    – AES encryption key (from generate_key step).
  /// [iv]     – AES IV (from generate_key step).
  /// [userId] – Logged-in employee's user ID.
  ///
  /// Returns [SignUpResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<SignUpResponse> dailyUserActive({
    required String token,
    required String key,
    required String iv,
    required String userId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _dailyUserActiveEndpoint,
      data: FormData.fromMap({
        'key': key,        // @Field("key")
        'iv': iv,          // @Field("iv")
        'user_id': userId, // @Field("user_id")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
        headers: {'Authorization': token},                // @Header
      ),
    );
    return SignUpResponse.fromJson(response.data!);
  }
}

@riverpod
DailyActiveRepository dailyActiveRepository(DailyActiveRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return DailyActiveRepository(dio);
}