// import 'package:riverpod_annotation/riverpod_annotation.dart';
// import 'package:upxgen/features/authentication/login/data/login_repository/login_repository.dart';
// import 'package:upxgen/features/authentication/login/data/model/otp_response.dart';
//
// part 'login_controller.g.dart';
//
// /// State controller for the Login screen (Get OTP button).
// @riverpod
// class LoginController extends _$LoginController {
//   @override
//   AsyncValue<OtpResponse?> build() => const AsyncValue.data(null);
//
//   /// Requests an OTP for the given mobile number.
//   ///
//   /// Usage in UI:
//   /// ```dart
//   /// await ref.read(loginControllerProvider.notifier).mobileOtp(
//   ///   key: encryptedKey,
//   ///   iv: encryptedIv,
//   ///   mobileNo: mobileNo,
//   ///   userName: userName,
//   /// );
//   ///
//   /// final otpState = ref.watch(loginControllerProvider);
//   /// otpState.when(
//   ///   data: (response) { /* navigate to OTP screen */ },
//   ///   loading: () { /* show loader */ },
//   ///   error: (e, _) { /* show error */ },
//   /// );
//   /// ```
//   Future<void> mobileOtp({
//     required String key,
//     required String iv,
//     required String mobileNo,
//     required String userName,
//   }) async {
//     state = const AsyncValue.loading();
//
//     state = await AsyncValue.guard(
//           () => ref.read(loginRepositoryProvider).mobileOtp(
//         key: key,
//         iv: iv,
//         mobileNo: mobileNo,
//         userName: userName,
//       ),
//     );
//   }
// }

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/features/authentication/login/data/login_repository/login_repository.dart';
import 'package:upxgen/features/authentication/login/data/model/otp_response.dart';

part 'login_controller.g.dart';

/// State controller for the Login screen.
///
/// Full "Get OTP" flow (mirrors Kotlin exactly):
///   1. GET  AppController/generate_key       → server returns Base64 key + iv
///   2. AES-encrypt mobile_no and user_name   → using AESUtil with that key + iv
///   3. POST AuthController/new_direct_login  → sends raw key, raw iv,
///                                              encrypted mobile_no, encrypted user_name
@riverpod
class LoginController extends _$LoginController {
  @override
  AsyncValue<OtpResponse?> build() => const AsyncValue.data(null);

  /// Executes the full "Get OTP" flow.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(loginControllerProvider.notifier).requestOtp(
  ///   mobileNo: '9876543210',
  ///   userName: 'John Doe',
  /// );
  /// ```
  Future<void> requestOtp({
    required String mobileNo,
    required String userName,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(loginRepositoryProvider);

      // Step 1 — fetch AES key + iv from server
      final keyResponse = await repo.getEncryptionKey();
      final key = keyResponse.key;
      final iv = keyResponse.iv;

      // Step 2 — AES-encrypt the fields using key + iv from Step 1
      final encryptedMobile = AESUtil.encrypt(
        data: mobileNo,
        base64Key: key,
        base64Iv: iv,
      );
      final encryptedUserName = AESUtil.encrypt(
        data: userName,
        base64Key: key,
        base64Iv: iv,
      );

      // Step 3 — POST with raw key/iv + encrypted fields
      final otpResponse = await repo.mobileOtp(
        key: key,
        iv: iv,
        mobileNo: encryptedMobile,
        userName: encryptedUserName,
      );

      // ← ADD THESE 3 LINES
      AppPrefs.instance.encryptionKey = key;
      AppPrefs.instance.encryptionIv  = iv;
      AppPrefs.instance.token         = otpResponse.data.firstOrNull?.token ?? '';

      return otpResponse;
    });
  }
}