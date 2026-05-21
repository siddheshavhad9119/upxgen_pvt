import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/authentication/fcm/data/repository/fcm_repository.dart';
import 'package:upxgen/features/authentication/fcm/data/models/fcm_response.dart';

part 'fcm_controller.g.dart';

/// State controller for the FCM Token API.
///
/// Covers:
///   - [saveToken] → POST AuthController/update_token
@riverpod
class FcmController extends _$FcmController {
  @override
  AsyncValue<FcmResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Save FCM token
  // ---------------------------------------------------------------------------

  /// Saves the FCM device token for the given user.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(fcmControllerProvider.notifier).saveToken(
  ///   userId: loginData.id,
  ///   token: fcmToken,
  /// );
  /// ```
  Future<void> saveToken({
    required String userId,
    required String token,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      return await ref.read(fcmRepositoryProvider).saveToken(
        userId: userId,
        token: token,
      );
    });
  }
}