import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/quiz/data/models/quiz_response.dart';

part 'streak_repository.g.dart';

/// Flutter/Dio equivalent of all Kotlin Retrofit Claim / Streak endpoints.
///
/// Covers:
///   - POST CatalogController/new_check_today_reward       → [newCheckTodayReward]  (@FormUrlEncoded)
///   - POST CatalogController/new_weekly_claim_status      → [showWeeklyDialog]     (@FormUrlEncoded)
///   - POST CatalogController/new_claim                    → [submitDailyClaim]     (@FormUrlEncoded)
///   - POST CatalogController/new_convert_streak_to_coins  → [strickConvertCoin]    (@FormUrlEncoded)
///   - POST CatalogController/new_get_total_strick_count   → [getTotalStrickCount]  (@FormUrlEncoded)
///
/// Reuses [ClaimResponse] from quiz feature
/// (Kotlin: com.uvk.internkart.ui.quiz).
class StreakRepository {
  StreakRepository(this._dio);

  final Dio _dio;

  // Stick weekly dialog show status true/false
  static const String _newCheckTodayRewardEndpoint =
      'CatalogController/new_check_today_reward';

  // Stick weekly dialog UI
  static const String _newWeeklyClaimStatusEndpoint =
      'CatalogController/new_weekly_claim_status';

  // Stick weekly submit button
  static const String _newClaimEndpoint =
      'CatalogController/new_claim';

  static const String _newConvertStreakToCoinsEndpoint =
      'CatalogController/new_convert_streak_to_coins';

  static const String _newGetTotalStrickCountEndpoint =
      'CatalogController/new_get_total_strick_count';

  // ---------------------------------------------------------------------------
  // New check today reward
  // ---------------------------------------------------------------------------

  /// Checks today's reward status (weekly dialog show status true/false).
  ///
  /// Kotlin original:
  /// ```kotlin
  /// // Stick weekly dialog show status true/false
  /// @FormUrlEncoded
  /// @POST("CatalogController/new_check_today_reward")
  /// suspend fun newCheckTodayReward(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("user_id") userId: String
  /// ): Response<ClaimResponse>
  /// ```
  Future<ClaimResponse> newCheckTodayReward({
    required String token,
    required String key,
    required String iv,
    required String userId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _newCheckTodayRewardEndpoint,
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
    return ClaimResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Show weekly dialog
  // ---------------------------------------------------------------------------

  /// Fetches weekly claim status for the dialog UI.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// // Stick weekly dialog UI
  /// @FormUrlEncoded
  /// @POST("CatalogController/new_weekly_claim_status")
  /// suspend fun showWeeklyDialog(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("user_id") userId: String
  /// ): Response<ClaimResponse>
  /// ```
  Future<ClaimResponse> showWeeklyDialog({
    required String token,
    required String key,
    required String iv,
    required String userId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _newWeeklyClaimStatusEndpoint,
      data: FormData.fromMap({
        'key': key,
        'iv': iv,
        'user_id': userId,
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded',
        headers: {'Authorization': token},
      ),
    );
    return ClaimResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Submit daily claim
  // ---------------------------------------------------------------------------

  /// Submits the daily streak claim (weekly submit button).
  ///
  /// Kotlin original:
  /// ```kotlin
  /// // Stick weekly submit button
  /// @FormUrlEncoded
  /// @POST("CatalogController/new_claim")
  /// suspend fun submitDailyClaim(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("user_id") userId: String,
  ///     @Field("day") day: String
  /// ): Response<ClaimResponse>
  /// ```
  Future<ClaimResponse> submitDailyClaim({
    required String token,
    required String key,
    required String iv,
    required String userId,
    required String day,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _newClaimEndpoint,
      data: FormData.fromMap({
        'key': key,
        'iv': iv,
        'user_id': userId,
        'day': day,        // @Field("day")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded',
        headers: {'Authorization': token},
      ),
    );
    return ClaimResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Convert streak to coins
  // ---------------------------------------------------------------------------

  /// Converts streak points to coins.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("CatalogController/new_convert_streak_to_coins")
  /// suspend fun strickConvertCoin(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("user_id") userId: String,
  ///     @Field("streak_value") streakValue: String
  /// ): Response<ClaimResponse>
  /// ```
  Future<ClaimResponse> strickConvertCoin({
    required String token,
    required String key,
    required String iv,
    required String userId,
    required String streakValue,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _newConvertStreakToCoinsEndpoint,
      data: FormData.fromMap({
        'key': key,
        'iv': iv,
        'user_id': userId,
        'streak_value': streakValue, // @Field("streak_value")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded',
        headers: {'Authorization': token},
      ),
    );
    return ClaimResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get total streak count
  // ---------------------------------------------------------------------------

  /// Fetches the user's total streak count.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("CatalogController/new_get_total_strick_count")
  /// suspend fun getTotalStrickCount(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("user_id") userId: String
  /// ): Response<ClaimResponse>
  /// ```
  Future<ClaimResponse> getTotalStrickCount({
    required String token,
    required String key,
    required String iv,
    required String userId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _newGetTotalStrickCountEndpoint,
      data: FormData.fromMap({
        'key': key,
        'iv': iv,
        'user_id': userId,
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded',
        headers: {'Authorization': token},
      ),
    );
    return ClaimResponse.fromJson(response.data!);
  }
}

@riverpod
StreakRepository streakRepository(StreakRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return StreakRepository(dio);
}