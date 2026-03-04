import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/authentication/login/data/login_repository/login_repository.dart';
import 'package:upxgen/features/authentication/login/data/model/otp_response.dart';

part 'login_controller.g.dart';

/// State controller for the Login screen (Get OTP button).
@riverpod
class LoginController extends _$LoginController {
  @override
  AsyncValue<OtpResponse?> build() => const AsyncValue.data(null);

  /// Requests an OTP for the given mobile number.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(loginControllerProvider.notifier).mobileOtp(
  ///   key: encryptedKey,
  ///   iv: encryptedIv,
  ///   mobileNo: mobileNo,
  ///   userName: userName,
  /// );
  ///
  /// final otpState = ref.watch(loginControllerProvider);
  /// otpState.when(
  ///   data: (response) { /* navigate to OTP screen */ },
  ///   loading: () { /* show loader */ },
  ///   error: (e, _) { /* show error */ },
  /// );
  /// ```
  Future<void> mobileOtp({
    required String key,
    required String iv,
    required String mobileNo,
    required String userName,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(
          () => ref.read(loginRepositoryProvider).mobileOtp(
        key: key,
        iv: iv,
        mobileNo: mobileNo,
        userName: userName,
      ),
    );
  }
}