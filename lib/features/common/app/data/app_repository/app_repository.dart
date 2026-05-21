import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/authentication/login/data/model/otp_response.dart';

part 'app_repository.g.dart';

/// Repository for app-wide endpoints that reuse [OtpResponse].
///
/// Covers:
///   - GET  ConfigController/get_privacy_policy_and_TC → [getPrivacyAndTerms]
///   - POST AuthController/logout                      → [logOut]
class AppRepository {
  AppRepository(this._dio);

  final Dio _dio;

  static const String _privacyEndpoint = 'ConfigController/get_privacy_policy_and_TC';
  static const String _logoutEndpoint  = 'AuthController/logout';

  // ---------------------------------------------------------------------------
  // Privacy Policy & Terms and Conditions URLs
  // ---------------------------------------------------------------------------

  /// Fetches Privacy Policy, Terms & Conditions, and How It Works URLs.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("ConfigController/get_privacy_policy_and_TC")
  /// suspend fun getPrivacy_Policy_TermCondURL(): Response<OtpResponse>
  /// ```
  ///
  /// Use [OtpResponse.privacyPolicyUrl], [OtpResponse.termsAndConditionsUrl],
  /// and [OtpResponse.howItWorksUrl] from the returned response.
  ///
  /// Throws [DioException] on network / server errors.
  Future<OtpResponse> getPrivacyAndTerms() async {
    final response = await _dio.get<Map<String, dynamic>>(
      _privacyEndpoint,
    );
    return OtpResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Logout
  // ---------------------------------------------------------------------------

  /// Logs out the current user and invalidates the device token on the server.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("AuthController/logout")
  /// suspend fun logOut(
  ///     @Header("Authorization") token: String,
  ///     @Field("user_id") user_id: String,
  ///     @Field("token") device_token: String,
  /// ): Response<OtpResponse>
  /// ```
  ///
  /// [token]       – Bearer token from [LoginData.token] (Authorization header).
  /// [userId]      – Logged-in user's ID.
  /// [deviceToken] – FCM / device push token to invalidate on the server.
  ///
  /// Throws [DioException] on network / server errors.
  Future<OtpResponse> logOut({
    required String token,
    required String userId,
    required String deviceToken,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _logoutEndpoint,
      data: FormData.fromMap({
        'user_id': userId,
        'token': deviceToken,
      }),
      options: Options(
        headers: {'Authorization': token},        // @Header("Authorization")
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
      ),
    );
    return OtpResponse.fromJson(response.data!);
  }
}

@riverpod
AppRepository appRepository(AppRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return AppRepository(dio);
}