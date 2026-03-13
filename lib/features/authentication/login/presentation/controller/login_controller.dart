/*
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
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

      return otpResponse;
    });
  }
}*/

///new api added

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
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
///
/// Additional flow — Send Location:
///   POST LocationController/send_location_data → sends Authorization header,
///                                                 user_id, longitude, latitude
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

      return otpResponse;
    });
  }

  // ---------------------------------------------------------------------------
  // Send Location
  // ---------------------------------------------------------------------------

  /// Sends the user's current GPS coordinates to the server.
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
  /// [token]     – Bearer/raw token from [LoginData.token] after successful login.
  /// [userId]    – User ID from [LoginData.id] after successful login.
  /// [longitude] – Current device longitude.
  /// [latitude]  – Current device latitude.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(loginControllerProvider.notifier).sendLocation(
  ///   token: loginData.token,
  ///   userId: loginData.id,
  ///   longitude: 73.8567,
  ///   latitude: 18.5204,
  /// );
  /// ```
  Future<void> sendLocation({
    required String token,
    required String userId,
    required double longitude,
    required double latitude,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(loginRepositoryProvider);

      final locationResponse = await repo.sendLocation(
        token: token,
        userId: userId,
        longitude: longitude,
        latitude: latitude,
      );

      return locationResponse;
    });
  }
}