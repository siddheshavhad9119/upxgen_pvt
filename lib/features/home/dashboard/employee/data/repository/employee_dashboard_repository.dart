import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/home/dashboard/employee/data/model/emp_home_response.dart';

part 'employee_dashboard_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Employee Dashboard endpoint.
///
/// Covers:
///   - GET  CatalogController/manage_employee_dashboard_data → [fetchEmpDashData]
class EmployeeDashboardRepository {
  EmployeeDashboardRepository(this._dio);

  final Dio _dio;

  static const String _employeeDashboardEndpoint =
      'CatalogController/manage_employee_dashboard_data';

  // ---------------------------------------------------------------------------
  // Fetch employee (intern) dashboard data
  // ---------------------------------------------------------------------------

  /// Fetches the full employee/intern dashboard data.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("CatalogController/manage_employee_dashboard_data")
  /// suspend fun fetchEmpDashData(
  ///     @Query("user_id") user_id: String,
  ///     @Query("main_category_id") main_category_id: String,
  ///     @Query("language_code") language_code: String,
  ///     @Query("keyword") keyword: String
  /// ): Response<EmpHomeResponse>
  /// ```
  ///
  /// [userId]         – Logged-in user's ID.
  /// [mainCategoryId] – Main category ID to filter dashboard data.
  /// [languageCode]   – Language code for localised content (e.g. `'en'`).
  /// [keyword]        – Search keyword to filter job listings.
  ///
  /// Returns [EmpHomeResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<EmpHomeResponse> fetchEmpDashData({
    required String userId,
    required String mainCategoryId,
    required String languageCode,
    required String keyword,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _employeeDashboardEndpoint,
      queryParameters: {
        'user_id': userId,                   // @Query("user_id")
        'main_category_id': mainCategoryId,  // @Query("main_category_id")
        'language_code': languageCode,       // @Query("language_code")
        'keyword': keyword,                  // @Query("keyword")
      },
    );
    return EmpHomeResponse.fromJson(response.data!);
  }
}

@riverpod
EmployeeDashboardRepository employeeDashboardRepository(
    EmployeeDashboardRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return EmployeeDashboardRepository(dio);
}