import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/authentication/login/data/model/otp_response.dart';

part 'login_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Login endpoints.
///
/// Covers:
///   - GET  AppController/generate_key              → [getEncryptionKey]
///   - POST AuthController/new_direct_login         → [mobileOtp]
///   - POST LocationController/send_location_data   → [sendLocation]
class LoginRepository {
  LoginRepository(this._dio);

  final Dio _dio;

  static const String _generateKeyEndpoint = 'AppController/generate_key';
  static const String _loginEndpoint = 'AuthController/new_direct_login';

  // Commented-out alternative (kept for reference):
  // static const String _loginEndpoint = 'AuthController/new_login';

  static const String _sendLocationEndpoint =
      'LocationController/send_location_data';

  // ---------------------------------------------------------------------------
  // Step 1 — Generate encryption key
  // ---------------------------------------------------------------------------

  /// Fetches the AES [key] and [iv] required before calling [mobileOtp].
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("AppController/generate_key")
  /// suspend fun getEncryptionKey(): Response<OtpResponse>
  /// ```
  ///
  /// Returns [OtpResponse] whose [OtpResponse.key] and [OtpResponse.iv]
  /// are used as inputs to [mobileOtp].
  /// Throws [DioException] on network / server errors.
  Future<OtpResponse> getEncryptionKey() async {
    final response = await _dio.get<Map<String, dynamic>>(
      _generateKeyEndpoint,
    );
    return OtpResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Step 2 — Request OTP (Get OTP button)
  // ---------------------------------------------------------------------------

  /// Requests an OTP for the given mobile number.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("AuthController/new_direct_login")
  /// suspend fun mobileOTP(
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("mobile_no") mobile_no: String,
  ///     @Field("user_name") user_name: String,
  /// ): Response<OtpResponse>
  /// ```
  ///
  /// [key]      – AES key from [getEncryptionKey].
  /// [iv]       – AES IV from [getEncryptionKey].
  /// [mobileNo] – Mobile number entered by the user.
  /// [userName] – Full name entered by the user.
  ///
  /// Returns [OtpResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<OtpResponse> mobileOtp({
    required String key,
    required String iv,
    required String mobileNo,
    required String userName,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _loginEndpoint,
      data: FormData.fromMap({
        'key': key,
        'iv': iv,
        'mobile_no': mobileNo,
        'user_name': userName,
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
      ),
    );

    return OtpResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Step 3 — Send location data (after login)
  // ---------------------------------------------------------------------------

  /// Sends the user's current GPS location to the server.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("LocationController/send_location_data")
  /// suspend fun sendLocation(
  ///     @Header("Authorization") token: String,
  ///     @Field("user_id") userId: String,
  ///     @Field("longitude") longitude: Double,
  ///     @Field("latitude") latitude: Double
  /// ): Response<OtpResponse>
  /// ```
  ///
  /// [token]     – Bearer token from [LoginData.token] after successful login.
  /// [userId]    – User ID from [LoginData.id] after successful login.
  /// [longitude] – Current device longitude.
  /// [latitude]  – Current device latitude.
  ///
  /// Returns [OtpResponse] on success.
  /// Throws [DioException] on network / server errors.
  Future<OtpResponse> sendLocation({
    required String token,
    required String userId,
    required double longitude,
    required double latitude,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _sendLocationEndpoint,
      data: FormData.fromMap({
        'user_id': userId,
        'longitude': longitude,
        'latitude': latitude,
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
        headers: {
          'Authorization': token, // @Header("Authorization")
        },
      ),
    );

    return OtpResponse.fromJson(response.data!);
  }
}

@riverpod
LoginRepository loginRepository(LoginRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return LoginRepository(dio);
}