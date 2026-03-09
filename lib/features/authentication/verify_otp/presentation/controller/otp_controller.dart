import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/authentication/verify_otp/data/models/verify_otp_response.dart';
import 'package:upxgen/features/authentication/verify_otp/data/repositories/otp_repository.dart';

part 'otp_controller.g.dart';

/// State for OTP verification screen.
@riverpod
class OtpController extends _$OtpController {
  @override
  AsyncValue<VerifyOtpResponse?> build() => const AsyncValue.data(null);

  /// Calls [OtpRepository.verifyOtp] and updates state accordingly.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(otpControllerProvider.notifier).verifyOtp(
  ///   token: token,
  ///   key: encryptedKey,
  ///   iv: encryptedIv,
  ///   mobileNo: mobileNo,
  ///   otp: otpCode,
  /// );
  /// ```
  Future<void> verifyOtp({
    required String token,
    required String key,
    required String iv,
    required String mobileNo,
    required String otp,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(
          () => ref.read(otpRepositoryProvider).verifyOtp(
        token: token,
        key: key,
        iv: iv,
        mobileNo: mobileNo,
        otp: otp,
      ),
    );
  }

  /// Resends the OTP to the given mobile number.
  Future<void> resendOtp({
    required String token,
    required String key,
    required String iv,
    required String mobileNo,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(
          () => ref.read(otpRepositoryProvider).resendOtp(
        token: token,
        key: key,
        iv: iv,
        mobileNo: mobileNo,
      ),
    );
  }

}