import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/home/TAB/data/model/tab_response.dart';

part 'tab_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Tab endpoint.
///
/// Covers:
///   - GET  CatalogController/tab_list → [fetchTabName]
class TabRepository {
  TabRepository(this._dio);

  final Dio _dio;

  // main category on click opens its category then the tab names comes
  // like opportunities, challenges, mentor etc.
  static const String _tabListEndpoint = 'CatalogController/tab_list';

  // ---------------------------------------------------------------------------
  // Fetch tab names
  // ---------------------------------------------------------------------------

  /// Fetches the list of tab names for the given role.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("CatalogController/tab_list")
  /// // main category on click opens its category then the tab names comes
  /// // like opportunities, challenges, mentor etc.
  /// suspend fun fetchTabName(
  ///     @Query("role_id") roleId: String
  /// ): Response<TabResponse>
  /// ```
  ///
  /// [roleId] – The logged-in user's role ID.
  ///
  /// Returns [TabResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<TabResponse> fetchTabName({
    required String roleId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _tabListEndpoint,
      queryParameters: {
        'role_id': roleId, // @Query("role_id")
      },
    );
    return TabResponse.fromJson(response.data!);
  }
}

@riverpod
TabRepository tabRepository(TabRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return TabRepository(dio);
}