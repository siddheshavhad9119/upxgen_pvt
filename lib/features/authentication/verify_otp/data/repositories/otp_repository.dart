// import 'package:dio/dio.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';
// import 'package:upxgen/core/network/dio_client.dart';
// import '../../../../../core/local/app_prefs.dart';
// import '../models/verify_otp_response.dart';
//
// part 'otp_repository.g.dart';
//
// // /// Flutter/Dio equivalent of the Kotlin Retrofit OTP endpoints.
// // ///
// // /// Covers:
// // ///   - POST AuthController/new_verify_otp  → [verifyOtp]
// // ///   - POST AuthController/new_resend_otp  → [resendOtp]
// // class OtpRepository {
// //   OtpRepository(this._dio);
// //
// //   final Dio _dio;
// //
// //   static const String _verifyEndpoint = 'AuthController/new_verify_otp';
// //   static const String _resendEndpoint = 'AuthController/new_resend_otp';
// //
// //   // ---------------------------------------------------------------------------
// //   // Verify OTP
// //   // ---------------------------------------------------------------------------
// //
// //   /// Verifies the OTP entered by the user.
// //   ///
// //   /// Kotlin original:
// //   /// ```kotlin
// //   /// @FormUrlEncoded
// //   /// @POST("AuthController/new_verify_otp")
// //   /// suspend fun verify_otp(
// //   ///     @Header("Authorization") token: String,
// //   ///     @Field("key") key: String,
// //   ///     @Field("iv") iv: String,
// //   ///     @Field("mobile_no") mobile_no: String,
// //   ///     @Field("otp") otp: String
// //   /// ): Response<VerifyOtpResponse>
// //   /// ```
// //   Future<VerifyOtpResponse> verifyOtp({
// //     required String token,
// //     required String key,
// //     required String iv,
// //     required String mobileNo,
// //     required String otp,
// //   }) async {
// //     final response = await _dio.post<Map<String, dynamic>>(
// //       _verifyEndpoint,
// //       data: FormData.fromMap({
// //         'key': key,
// //         'iv': iv,
// //         'mobile_no': mobileNo,
// //         'otp': otp,
// //       }),
// //       options: Options(
// //         headers: {'Authorization': token},
// //         contentType: 'application/x-www-form-urlencoded',
// //       ),
// //     );
// //
// //     return VerifyOtpResponse.fromJson(response.data!);
// //   }
// //
// //   // ---------------------------------------------------------------------------
// //   // Resend OTP
// //   // ---------------------------------------------------------------------------
// //
// //   /// Resends the OTP to the given mobile number.
// //   ///
// //   /// Kotlin original:
// //   /// ```kotlin
// //   /// @FormUrlEncoded
// //   /// @POST("AuthController/new_resend_otp")
// //   /// suspend fun resendOTP(
// //   ///     @Header("Authorization") token: String,
// //   ///     @Field("key") key: String,
// //   ///     @Field("iv") iv: String,
// //   ///     @Field("mobile_no") mobile_no: String,
// //   /// ): Response<VerifyOtpResponse>
// //   /// ```
// //   Future<VerifyOtpResponse> resendOtp({
// //     required String token,
// //     required String key,
// //     required String iv,
// //     required String mobileNo,
// //   }) async {
// //     final response = await _dio.post<Map<String, dynamic>>(
// //       _resendEndpoint,
// //       data: FormData.fromMap({
// //         'key': key,
// //         'iv': iv,
// //         'mobile_no': mobileNo,
// //       }),
// //       options: Options(
// //         headers: {'Authorization': token},
// //         contentType: 'application/x-www-form-urlencoded',
// //       ),
// //     );
// //
// //     return VerifyOtpResponse.fromJson(response.data!);
// //   }
// // }
// //
// // @riverpod
// // OtpRepository otpRepository(OtpRepositoryRef ref) {
// //   final dio = ref.watch(dioClientProvider);
// //   return OtpRepository(dio);
// // }
//
// class OtpRepository {
//   OtpRepository(this._dio);
//
//   final Dio _dio;
//
//   static const String _verifyEndpoint = 'AuthController/new_verify_otp';
//   static const String _resendEndpoint = 'AuthController/new_resend_otp';
//
//   // ---------------------------------------------------------------------------
//   // Verify OTP  →  saves full session to AppPrefs on success
//   // ---------------------------------------------------------------------------
//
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
//         'key':       key,
//         'iv':        iv,
//         'mobile_no': mobileNo,
//         'otp':       otp,
//       }),
//       options: Options(
//         headers: {'Authorization': token},
//         contentType: 'application/x-www-form-urlencoded',
//       ),
//     );
//
//     final result = VerifyOtpResponse.fromJson(response.data!);
//
//     // ── All user data is inside result.data[0] ────────────────────────────────
//     if (result.data.isNotEmpty) {
//       final d = result.data[0];
//
//       AppPrefs.instance.saveLoginSession(
//         userId:          d.id,
//         userName:        d.name,
//         mobileNo:        d.mobileNo,
//         token:           d.token,
//         roleId:          d.roleId,
//         appRole:         d.role,            // "intern" / "employer" / "mentor"
//         encryptionKey:   d.encryptionKey,
//         encryptionIv:    AppPrefs.instance.encryptionIv, // iv not in response — keep stored one
//         userProfile:     d.profileImage,
//         designationName: d.designation,
//         companyName:     d.companyName,
//         fcmToken:        AppPrefs.instance.fcmToken,
//         coinCount:       d.coinCount,
//       );
//
//       // ── Extra fields not in saveLoginSession ──────────────────────────────
//       AppPrefs.instance.stateId    = d.stateId;
//       AppPrefs.instance.distId     = d.districtId;
//       AppPrefs.instance.isLoggedIn = d.isLoggedIn == '1' || d.isLoggedIn == 'true';
//     }
//
//     return result;
//   }
//
//   // ---------------------------------------------------------------------------
//   // Resend OTP  — no session save needed
//   // ---------------------------------------------------------------------------
//
//   Future<VerifyOtpResponse> resendOtp({
//     required String token,
//     required String key,
//     required String iv,
//     required String mobileNo,
//   }) async {
//     final response = await _dio.post<Map<String, dynamic>>(
//       _resendEndpoint,
//       data: FormData.fromMap({
//         'key':       key,
//         'iv':        iv,
//         'mobile_no': mobileNo,
//       }),
//       options: Options(
//         headers: {'Authorization': token},
//         contentType: 'application/x-www-form-urlencoded',
//       ),
//     );
//     return VerifyOtpResponse.fromJson(response.data!);
//   }
// }
//
// @riverpod
// OtpRepository otpRepository(OtpRepositoryRef ref) {
//   final dio = ref.watch(dioClientProvider);
//   return OtpRepository(dio);
// }

// lib/features/authentication/verify_otp/data/repository/otp_repository.dart
//
// FIXED: Parse raw JSON manually to avoid int/String type cast crashes.
// The API returns int for id, role_id, is_logged_in etc. but Freezed
// models expect String — this causes: type 'int' is not a subtype of 'String?'
// Solution: extract fields directly from raw JSON with safe _asString() helper.

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/authentication/verify_otp/data/models/verify_otp_response.dart';

part 'otp_repository.g.dart';

class OtpRepository {
  OtpRepository(this._dio);

  final Dio _dio;

  static const String _verifyEndpoint = 'AuthController/new_verify_otp';
  static const String _resendEndpoint = 'AuthController/new_resend_otp';

  // ---------------------------------------------------------------------------
  // Verify OTP
  // ---------------------------------------------------------------------------
  Future<VerifyOtpResponse> verifyOtp({
    required String token,
    required String key,
    required String iv,
    required String mobileNo,
    required String otp,
  }) async {
    // ← ADD THIS: encrypt mobileNo before sending, same as login step
    final encryptedMobile = AESUtil.encrypt(
      data: mobileNo,
      base64Key: key,
      base64Iv: iv,
    );

    final encryptedOtp = AESUtil.encrypt(
      data: otp,
      base64Key: key,
      base64Iv: iv,
    );

    final response = await _dio.post<Map<String, dynamic>>(
      _verifyEndpoint,
      data: FormData.fromMap({
        'key':       key,
        'iv':        iv,
        //'mobile_no': mobileNo,
        'mobile_no': encryptedMobile,
        'otp':       encryptedOtp,
      }),
      options: Options(
        headers:     {'Authorization': token},
        contentType: 'application/x-www-form-urlencoded',
      ),
    );

    final raw = response.data!;

    // ── Extract data list directly from raw JSON ───────────────────────────
    // Avoids Freezed int/String cast crash entirely
    final rawData = raw['data'];
    final dataList = rawData is List ? rawData : [];

    if (dataList.isNotEmpty) {
      print("raw data => $rawData");
      print("data length => ${dataList.length}");
      final d = dataList[0] as Map<String, dynamic>;

      // ← REPLACE all _d() calls with this inline helper using key/iv from params
      String dec(dynamic v) {
        final raw = v?.toString() ?? '';
        if (raw.isEmpty) return '';
        try {
          return AESUtil.decrypt(
            base64Encrypted: raw,
            base64Key: key,  // ← method param, not AppPrefs
            base64Iv: iv,    // ← method param, not AppPrefs
          );
        } catch (_) {
          return raw;
        }
      }

      // Safe field extraction — API mixes int and String freely
      //final userId   = _s(d['id']);
      final userId = dec(d['id'] ?? d['user_id']);
      final name     = dec(d['name']);
      final mobile   = dec(d['mobile_no']);
      final tok      = _s(d['token']);
      final roleId   = dec(d['role_id']);
      final appRole  = dec(d['role']);        // "Find Job" / "Hire Top Talent" / "Mentor"
      final encKey   = _s(d['encryption_key']);
      final profile  = dec(d['profile_image']);
      final desig    = dec(d['designation']);
      final company  = dec(d['company_name']);
      final coin     = dec(d['coin_count'] ?? d['coinCount'] ?? '0');
      final stateId  = dec(d['state_id']);
      final distId   = dec(d['district_id']);

      AppPrefs.instance.saveLoginSession(
        userId:          userId,
        userName:        name,
        mobileNo:        mobile,
        token:           tok,
        roleId:          roleId,
        appRole:         appRole,
        encryptionKey:   key,   // ← save the session key itself
        encryptionIv:    iv,    // ← save the session iv itself
        //encryptionKey:   encKey,
        //encryptionIv:    AppPrefs.instance.encryptionIv,
        userProfile:     profile,
        designationName: desig,
        companyName:     company,
        fcmToken:        AppPrefs.instance.fcmToken,
        coinCount:       coin,
      );

      AppPrefs.instance.stateId = stateId;
      AppPrefs.instance.distId  = distId;

      // isLoggedIn — API returns 1 (int), "1", true, or "true"
      // saveLoginSession already sets it to true,
      // but also force-set if userId is valid
      if (userId.isNotEmpty) {
        AppPrefs.instance.isLoggedIn = true;
      }

      // Debug — confirm what was saved
      assert(() {
        // ignore: avoid_print
        print('═══ OTP SESSION SAVED ═══\n'
            'userId  : $userId\n'
            'appRole : $appRole\n'
            'roleId  : $roleId\n'
            'name    : $name\n'
            '════════════════════════');
        return true;
      }());
      print('userId saved in prefs: ${AppPrefs.instance.userId}');
      print('roleId saved in prefs: ${AppPrefs.instance.roleId}');

    }

    // Still try to parse the Freezed model for the return value
    // Wrap in try/catch so a parse error doesn't break the flow
    try {
      return VerifyOtpResponse.fromJson(raw);
    } catch (_) {
      // Return a minimal valid response — session is already saved above
      return VerifyOtpResponse(
        code:       _parseInt(raw['code']),
        status:     _s(raw['status']),
        message:    _s(raw['message']),
        otp:        _s(raw['otp']),
        roleId:     _s(raw['role_id']),
        userId:     _s(raw['user_id']),
        isLoggedIn: _s(raw['is_logged_in']),
        data:       [],
      );
    }
  }

  // ---------------------------------------------------------------------------
  // Resend OTP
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
        headers:     {'Authorization': token},
        contentType: 'application/x-www-form-urlencoded',
      ),
    );
    try {
      return VerifyOtpResponse.fromJson(response.data!);
    } catch (_) {
      final raw = response.data!;
      return VerifyOtpResponse(
        code:       _parseInt(raw['code']),
        status:     _s(raw['status']),
        message:    _s(raw['message']),
        otp:        _s(raw['otp']),
        roleId:     _s(raw['role_id']),
        userId:     _s(raw['user_id']),
        isLoggedIn: _s(raw['is_logged_in']),
        data:       [],
      );
    }
  }

  // ── Helpers ────────────────────────────────────────────────────────────────
  /// Safely convert anything → String
  String _s(dynamic v) => v?.toString() ?? '';


  /// Safely convert anything → int
  int _parseInt(dynamic v) {
    if (v == null) return 0;
    if (v is int) return v;
    return int.tryParse(v.toString()) ?? 0;
  }
}

@riverpod
OtpRepository otpRepository(OtpRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return OtpRepository(dio);
}