import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/filter/main_category_filter/data/models/main_category_response.dart';

part 'main_category_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Main Category endpoint.
///
/// Covers:
///   - GET  CatalogController/new_main_category → [fetchNewMainCategories]
class MainCategoryRepository {
  MainCategoryRepository(this._dio);

  final Dio _dio;

  static const String _newMainCategoryEndpoint =
      'CatalogController/new_main_category';

  // ---------------------------------------------------------------------------
  // Fetch main categories (filter API)
  // ---------------------------------------------------------------------------

  /// Fetches the list of main categories for the given language code.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("CatalogController/new_main_category") // filter api
  /// suspend fun fetchNewMainCategories(
  ///     @Query("language_code") language_code: String
  /// ): Response<MainCategoryResponse>
  /// ```
  ///
  /// [languageCode] – Language code for category name localisation (e.g. `'en'`).
  ///
  /// Returns [MainCategoryResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<MainCategoryResponse> fetchNewMainCategories({
    required String languageCode,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _newMainCategoryEndpoint,
      queryParameters: {
        'language_code': languageCode, // @Query("language_code")
      },
    );
    return MainCategoryResponse.fromJson(response.data!);
  }
}

@riverpod
MainCategoryRepository mainCategoryRepository(MainCategoryRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return MainCategoryRepository(dio);
}