import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import '../../../../../core/local/app_prefs.dart';
import '../models/verify_otp_response.dart';

part 'otp_repository.g.dart';

// /// Flutter/Dio equivalent of the Kotlin Retrofit OTP endpoints.
// ///
// /// Covers:
// ///   - POST AuthController/new_verify_otp  → [verifyOtp]
// ///   - POST AuthController/new_resend_otp  → [resendOtp]
// class OtpRepository {
//   OtpRepository(this._dio);
//
//   final Dio _dio;
//
//   static const String _verifyEndpoint = 'AuthController/new_verify_otp';
//   static const String _resendEndpoint = 'AuthController/new_resend_otp';
//
//   // ---------------------------------------------------------------------------
//   // Verify OTP
//   // ---------------------------------------------------------------------------
//
//   /// Verifies the OTP entered by the user.
//   ///
//   /// Kotlin original:
//   /// ```kotlin
//   /// @FormUrlEncoded
//   /// @POST("AuthController/new_verify_otp")
//   /// suspend fun verify_otp(
//   ///     @Header("Authorization") token: String,
//   ///     @Field("key") key: String,
//   ///     @Field("iv") iv: String,
//   ///     @Field("mobile_no") mobile_no: String,
//   ///     @Field("otp") otp: String
//   /// ): Response<VerifyOtpResponse>
//   /// ```
//   Future<VerifyOtpResponse> verifyOtp({
//     required String token,
//     required String key,
//     required String iv,
//     required String mobileNo,
//     required String otp,
//   }) async {
//     final response = await _dio.post<Map<String, dynamic>>(
//       _verifyEndpoint,
//       data: FormData.fromMap({
//         'key': key,
//         'iv': iv,
//         'mobile_no': mobileNo,
//         'otp': otp,
//       }),
//       options: Options(
//         headers: {'Authorization': token},
//         contentType: 'application/x-www-form-urlencoded',
//       ),
//     );
//
//     return VerifyOtpResponse.fromJson(response.data!);
//   }
//
//   // ---------------------------------------------------------------------------
//   // Resend OTP
//   // ---------------------------------------------------------------------------
//
//   /// Resends the OTP to the given mobile number.
//   ///
//   /// Kotlin original:
//   /// ```kotlin
//   /// @FormUrlEncoded
//   /// @POST("AuthController/new_resend_otp")
//   /// suspend fun resendOTP(
//   ///     @Header("Authorization") token: String,
//   ///     @Field("key") key: String,
//   ///     @Field("iv") iv: String,
//   ///     @Field("mobile_no") mobile_no: String,
//   /// ): Response<VerifyOtpResponse>
//   /// ```
//   Future<VerifyOtpResponse> resendOtp({
//     required String token,
//     required String key,
//     required String iv,
//     required String mobileNo,
//   }) async {
//     final response = await _dio.post<Map<String, dynamic>>(
//       _resendEndpoint,
//       data: FormData.fromMap({
//         'key': key,
//         'iv': iv,
//         'mobile_no': mobileNo,
//       }),
//       options: Options(
//         headers: {'Authorization': token},
//         contentType: 'application/x-www-form-urlencoded',
//       ),
//     );
//
//     return VerifyOtpResponse.fromJson(response.data!);
//   }
// }
//
// @riverpod
// OtpRepository otpRepository(OtpRepositoryRef ref) {
//   final dio = ref.watch(dioClientProvider);
//   return OtpRepository(dio);
// }

class OtpRepository {
  OtpRepository(this._dio);

  final Dio _dio;

  static const String _verifyEndpoint = 'AuthController/new_verify_otp';
  static const String _resendEndpoint = 'AuthController/new_resend_otp';

  // ---------------------------------------------------------------------------
  // Verify OTP  →  saves full session to AppPrefs on success
  // ---------------------------------------------------------------------------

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
        'key':       key,
        'iv':        iv,
        'mobile_no': mobileNo,
        'otp':       otp,
      }),
      options: Options(
        headers: {'Authorization': token},
        contentType: 'application/x-www-form-urlencoded',
      ),
    );

    final result = VerifyOtpResponse.fromJson(response.data!);

    // ── All user data is inside result.data[0] ────────────────────────────────
    if (result.data.isNotEmpty) {
      final d = result.data[0];

      AppPrefs.instance.saveLoginSession(
        userId:          d.id,
        userName:        d.name,
        mobileNo:        d.mobileNo,
        token:           d.token,
        roleId:          d.roleId,
        appRole:         d.role,            // "intern" / "employer" / "mentor"
        encryptionKey:   d.encryptionKey,
        encryptionIv:    AppPrefs.instance.encryptionIv, // iv not in response — keep stored one
        userProfile:     d.profileImage,
        designationName: d.designation,
        companyName:     d.companyName,
        fcmToken:        AppPrefs.instance.fcmToken,
        coinCount:       d.coinCount,
      );

      // ── Extra fields not in saveLoginSession ──────────────────────────────
      AppPrefs.instance.stateId    = d.stateId;
      AppPrefs.instance.distId     = d.districtId;
      AppPrefs.instance.isLoggedIn = d.isLoggedIn == '1' || d.isLoggedIn == 'true';
    }

    return result;
  }

  // ---------------------------------------------------------------------------
  // Resend OTP  — no session save needed
  // ---------------------------------------------------------------------------

  Future<VerifyOtpResponse> resendOtp({
    required String token,
    required String key,
    required String iv,
    required String mobileNo,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _resendEndpoint,
      data: FormData.fromMap({
        'key':       key,
        'iv':        iv,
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