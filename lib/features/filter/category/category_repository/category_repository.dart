import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/filter/category/category_model/category_response.dart';

part 'category_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Category endpoint.
///
/// Covers:
///   - POST  CatalogController/new_category → [getNewCategories]
class CategoryRepository {
  CategoryRepository(this._dio);

  final Dio _dio;

  static const String _newCategoryEndpoint = 'CatalogController/new_category';

  // ---------------------------------------------------------------------------
  // Get new categories
  // ---------------------------------------------------------------------------

  /// Fetches the list of categories for the given main category and language.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("CatalogController/new_category")
  /// suspend fun getNewCategories(
  ///     @Field("main_category_id") main_category_id: String,
  ///     @Field("language_code") language_code: String
  /// ): CategoryResponse
  /// ```
  ///
  /// [mainCategoryId] – The main category ID to fetch sub-categories for.
  /// [languageCode]   – Language code for localised category names (e.g. `'en'`).
  ///
  /// Returns [CategoryResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<CategoryResponse> getNewCategories({
    required String mainCategoryId,
    required String languageCode,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _newCategoryEndpoint,
      data: FormData.fromMap({
        'main_category_id': mainCategoryId, // @Field("main_category_id")
        'language_code': languageCode,      // @Field("language_code")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
      ),
    );
    return CategoryResponse.fromJson(response.data!);
  }
}

@riverpod
CategoryRepository categoryRepository(CategoryRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return CategoryRepository(dio);
}