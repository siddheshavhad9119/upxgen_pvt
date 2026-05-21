import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/common/onboarding/data/models/role_selection_response.dart';

part 'role_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit role endpoints.
///
/// Covers:
///   - GET  AuthController/check_role    → [checkRoleSelection]
///   - POST AuthController/update_role   → [updateRole]
class RoleRepository {
  RoleRepository(this._dio);

  final Dio _dio;

  static const String _checkEndpoint = 'AuthController/check_role';
  static const String _updateEndpoint = 'AuthController/update_role';

  // ---------------------------------------------------------------------------
  // Check role
  // ---------------------------------------------------------------------------

  /// Checks whether the user has already selected a role.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("AuthController/check_role")
  /// suspend fun checkRoleSelection(
  ///     @Query("user_id") user_id: String
  /// ): Response<RoleSelectionResponse>
  /// ```
  ///
  /// [userId] – User ID returned from [VerifyOtpResponse] after OTP login.
  Future<RoleSelectionResponse> checkRoleSelection({
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _checkEndpoint,
      queryParameters: {'user_id': userId},
    );
    return RoleSelectionResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Update role
  // ---------------------------------------------------------------------------

  /// Submits the selected role from the role-selection dialog.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("AuthController/update_role")
  /// suspend fun updateRole(
  ///     @Field("user_id") user_id: String,
  ///     @Field("role_id") role_id: Int
  /// ): Response<RoleSelectionResponse>
  /// ```
  ///
  /// [userId] – User ID of the currently logged-in user.
  /// [roleId] – Role ID selected by the user in the dialog.
  Future<RoleSelectionResponse> updateRole({
    required String userId,
    required int roleId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _updateEndpoint,
      data: FormData.fromMap({
        'user_id': userId,
        'role_id':
            roleId, // Int — matches Kotlin @Field("role_id") role_id: Int
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
      ),
    );
    return RoleSelectionResponse.fromJson(response.data!);
  }
}

@riverpod
RoleRepository roleRepository(RoleRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return RoleRepository(dio);
}
