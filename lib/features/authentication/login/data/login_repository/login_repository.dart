import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/authentication/login/data/model/otp_response.dart';

import '../../../../../core/encryption/AES_util.dart';

part 'login_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit Login endpoints.
///
/// Covers:
///   - GET  AppController/generate_key        → [getEncryptionKey]
///   - POST AuthController/new_direct_login   → [mobileOtp]
class LoginRepository {
  LoginRepository(this._dio);

  final Dio _dio;

  static const String _generateKeyEndpoint = 'AppController/generate_key';
  static const String _loginEndpoint = 'AuthController/new_direct_login';

  // Commented-out alternative (kept for reference):
  // static const String _loginEndpoint = 'AuthController/new_login';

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

    //return OtpResponse.fromJson(response.data!);
    final otpResponse = OtpResponse.fromJson(response.data!);

    if (kDebugMode) {
      try {
        final encryptedOtp = otpResponse.data?.first.otp;

        if (encryptedOtp != null) {
          final decryptedOtp = AESUtil.decrypt(
            base64Encrypted: encryptedOtp,
            base64Key: key,
            base64Iv: iv,
          );

          debugPrint("🔓 DECRYPTED OTP: $decryptedOtp");
        }
      } catch (e) {
        debugPrint("OTP decrypt failed: $e");
      }
    }

    return otpResponse;
  }
}

@riverpod
LoginRepository loginRepository(LoginRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return LoginRepository(dio);
}