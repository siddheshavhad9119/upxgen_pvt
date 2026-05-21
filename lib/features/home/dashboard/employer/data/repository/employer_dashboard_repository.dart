import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/home/dashboard/employer/data/model/home_response.dart';

part 'employer_dashboard_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Employer Dashboard endpoint.
///
/// Covers:
///   - GET  CatalogController/manage_employer_dashboard_data → [fetchEmprDashData]
class EmployerDashboardRepository {
  EmployerDashboardRepository(this._dio);

  final Dio _dio;

  // employer data listings
  static const String _employerDashboardEndpoint =
      'CatalogController/manage_employer_dashboard_data';

  // ---------------------------------------------------------------------------
  // Fetch employer dashboard data
  // ---------------------------------------------------------------------------

  /// Fetches the full employer dashboard data.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("CatalogController/manage_employer_dashboard_data") // employer data listings
  /// suspend fun fetchEmprDashData(
  ///     @Query("user_id") user_id: String,
  ///     @Query("main_category_id") main_category_id: String,
  ///     @Query("language_code") language_code: String
  /// ): Response<HomeResponse> // pending
  /// ```
  ///
  /// [userId]         – Logged-in user's ID.
  /// [mainCategoryId] – Main category ID to filter dashboard data.
  /// [languageCode]   – Language code for localised content (e.g. `'en'`).
  ///
  /// Returns [HomeResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<HomeResponse> fetchEmprDashData({
    required String userId,
    required String mainCategoryId,
    required String languageCode,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _employerDashboardEndpoint,
      queryParameters: {
        'user_id': userId, // @Query("user_id")
        'main_category_id': mainCategoryId, // @Query("main_category_id")
        'language_code': languageCode, // @Query("language_code")
      },
    );
    // TEMP DEBUG
    try {
      return HomeResponse.fromJson(response.data!);
    } catch (e, st) {
      debugPrint('❌ HomeResponse.fromJson CRASH: $e');
      debugPrint('$st');
      rethrow;
    }
    //return HomeResponse.fromJson(response.data!);
  }
}

@riverpod
EmployerDashboardRepository employerDashboardRepository(
  EmployerDashboardRepositoryRef ref,
) {
  final dio = ref.watch(dioClientProvider);
  return EmployerDashboardRepository(dio);
}
