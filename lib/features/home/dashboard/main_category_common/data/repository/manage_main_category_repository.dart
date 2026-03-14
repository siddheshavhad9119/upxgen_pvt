import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/home/dashboard/main_category_common/data/model/main_category_response.dart';

part 'manage_main_category_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Manage Main Category endpoint.
///
/// Covers:
///   - GET  CatalogController/manage_main_category → [fetchManageMainCategories]
class ManageMainCategoryRepository {
  ManageMainCategoryRepository(this._dio);

  final Dio _dio;

  // home dashboard
  static const String _manageMainCategoryEndpoint =
      'CatalogController/manage_main_category';

  // ---------------------------------------------------------------------------
  // Fetch manage main categories (home dashboard)
  // ---------------------------------------------------------------------------

  /// Fetches the list of manage main categories for the given language code.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("CatalogController/manage_main_category") // home dashboard
  /// suspend fun fetchManageMainCategories(
  ///     @Query("language_code") language_code: String
  /// ): Response<MainCategoryResponse> // pending
  /// ```
  ///
  /// [languageCode] – Language code for category name localisation (e.g. `'en'`).
  ///
  /// Returns [MainCategoryResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<MainCategoryResponse> fetchManageMainCategories({
    required String languageCode,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _manageMainCategoryEndpoint,
      queryParameters: {
        'language_code': languageCode, // @Query("language_code")
      },
    );
    return MainCategoryResponse.fromJson(response.data!);
  }
}

@riverpod
ManageMainCategoryRepository manageMainCategoryRepository(
    ManageMainCategoryRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return ManageMainCategoryRepository(dio);
}