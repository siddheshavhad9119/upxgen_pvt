import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/authentication/login/data/model/otp_response.dart';
import 'package:upxgen/features/common/app/data/app_repository/app_repository.dart';

part 'app_controller.g.dart';

// ---------------------------------------------------------------------------
// Privacy & Terms Controller
// ---------------------------------------------------------------------------

/// Fetches Privacy Policy, Terms & Conditions, and How It Works URLs.
///
/// Usage:
/// ```dart
/// ref.read(privacyControllerProvider.notifier).fetch();
///
/// ref.watch(privacyControllerProvider).when(
///   data: (res) {
///     if (res == null) return;
///     // res.privacyPolicyUrl
///     // res.termsAndConditionsUrl
///     // res.howItWorksUrl
///   },
///   loading: () {},
///   error: (e, _) {},
/// );
/// ```
@riverpod
class PrivacyController extends _$PrivacyController {
  @override
  AsyncValue<OtpResponse?> build() => const AsyncValue.data(null);

  Future<void> fetch() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(appRepositoryProvider).getPrivacyAndTerms(),
    );
  }
}

// ---------------------------------------------------------------------------
// Logout Controller
// ---------------------------------------------------------------------------

/// Logs out the current user.
///
/// Usage:
/// ```dart
/// await ref.read(logoutControllerProvider.notifier).logOut(
///   token: loginData.token,
///   userId: loginData.id,
///   deviceToken: fcmToken,
/// );
///
/// ref.watch(logoutControllerProvider).when(
///   data: (res) {
///     if (res == null) return;
///     if (res.status == '1') {
///       // clear local storage and navigate to login
///     }
///   },
///   loading: () {},
///   error: (e, _) {},
/// );
/// ```
@riverpod
class LogoutController extends _$LogoutController {
  @override
  AsyncValue<OtpResponse?> build() => const AsyncValue.data(null);

  Future<void> logOut({
    required String token,
    required String userId,
    required String deviceToken,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(appRepositoryProvider).logOut(
        token: token,
        userId: userId,
        deviceToken: deviceToken,
      ),
    );
  }
}