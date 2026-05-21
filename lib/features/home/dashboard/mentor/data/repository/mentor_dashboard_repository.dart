import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/home/dashboard/mentor/data/model/mentor_home_response.dart';

part 'mentor_dashboard_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Mentor Dashboard endpoint.
///
/// Covers:
///   - GET  MentorController/manage_mentor_dashboard_data → [fetchMentorDashData]
class MentorDashboardRepository {
  MentorDashboardRepository(this._dio);

  final Dio _dio;

  static const String _mentorDashboardEndpoint =
      'MentorController/manage_mentor_dashboard_data';

  // ---------------------------------------------------------------------------
  // Fetch mentor dashboard data
  // ---------------------------------------------------------------------------

  /// Fetches the full mentor dashboard data.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("MentorController/manage_mentor_dashboard_data")
  /// suspend fun fetchMentorDashData(
  ///     @Query("user_id") user_id: String,
  ///     @Query("main_category_id") main_category_id: String,
  ///     @Query("language_code") language_code: String
  /// ): Response<MentorHomeResponse>
  /// ```
  ///
  /// [userId]         – Logged-in mentor's user ID.
  /// [mainCategoryId] – Main category ID to filter dashboard data.
  /// [languageCode]   – Language code for localised content (e.g. `'en'`).
  ///
  /// Returns [MentorHomeResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<MentorHomeResponse> fetchMentorDashData({
    required String userId,
    required String mainCategoryId,
    required String languageCode,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _mentorDashboardEndpoint,
      queryParameters: {
        'user_id': userId,                   // @Query("user_id")
        'main_category_id': mainCategoryId,  // @Query("main_category_id")
        'language_code': languageCode,       // @Query("language_code")
      },
    );
    //return MentorHomeResponse.fromJson(response.data!);
    try {
      return MentorHomeResponse.fromJson(response.data!);
    } catch (e, st) {
      debugPrint('❌ MentorHomeResponse.fromJson CRASH: $e');
      debugPrint('$st');
      rethrow;
    }
  }
}

@riverpod
MentorDashboardRepository mentorDashboardRepository(
    MentorDashboardRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return MentorDashboardRepository(dio);
}