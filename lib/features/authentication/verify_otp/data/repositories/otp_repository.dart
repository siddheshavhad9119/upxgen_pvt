import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import '../models/verify_otp_response.dart';

part 'otp_repository.g.dart';

/// Flutter/Dio equivalent of the Kotlin Retrofit OTP endpoints.
///
/// Covers:
///   - POST AuthController/new_verify_otp  → [verifyOtp]
///   - POST AuthController/new_resend_otp  → [resendOtp]
class OtpRepository {
  OtpRepository(this._dio);

  final Dio _dio;

  static const String _verifyEndpoint = 'AuthController/new_verify_otp';
  static const String _resendEndpoint = 'AuthController/new_resend_otp';

  // ---------------------------------------------------------------------------
  // Verify OTP
  // ---------------------------------------------------------------------------

  /// Verifies the OTP entered by the user.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("AuthController/new_verify_otp")
  /// suspend fun verify_otp(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("mobile_no") mobile_no: String,
  ///     @Field("otp") otp: String
  /// ): Response<VerifyOtpResponse>
  /// ```
  Future<VerifyOtpResponse> verifyOtp({
    required String token,
    required String key,
    required String iv,
    required String mobileNo,
    required String otp,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _verifyEndpoint,
      data: FormData.fromMap({
        'key': key,
        'iv': iv,
        'mobile_no': mobileNo,
        'otp': otp,
      }),
      options: Options(
        headers: {'Authorization': token},
        contentType: 'application/x-www-form-urlencoded',
      ),
    );

    return VerifyOtpResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Resend OTP
  // ---------------------------------------------------------------------------

  /// Resends the OTP to the given mobile number.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("AuthController/new_resend_otp")
  /// suspend fun resendOTP(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("mobile_no") mobile_no: String,
  /// ): Response<VerifyOtpResponse>
  /// ```
  Future<VerifyOtpResponse> resendOtp({
    required String token,
    required String key,
    required String iv,
    required String mobileNo,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _resendEndpoint,
      data: FormData.fromMap({
        'key': key,
        'iv': iv,
        'mobile_no': mobileNo,
      }),
      options: Options(
        headers: {'Authorization': token},
        contentType: 'application/x-www-form-urlencoded',
      ),
    );

    return VerifyOtpResponse.fromJson(response.data!);
  }
}

@riverpod
OtpRepository otpRepository(OtpRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return OtpRepository(dio);
}