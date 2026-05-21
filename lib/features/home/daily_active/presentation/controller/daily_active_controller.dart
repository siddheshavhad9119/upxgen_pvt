import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/home/daily_active/data/models/sign_up_response.dart';
import 'package:upxgen/features/home/daily_active/data/repository/daily_active_repository.dart';

part 'daily_active_controller.g.dart';

/// State controller for the Daily User Active API.
///
/// Used for employee only — called on login to trigger the daily coin claim
/// flash popup. After 7 consecutive days, 1 streak is completed.
///
/// Covers:
///   - [dailyUserActive] → POST CatalogController/daily_user_active_data
@riverpod
class DailyActiveController extends _$DailyActiveController {
  @override
  AsyncValue<SignUpResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Daily user active
  // ---------------------------------------------------------------------------

  /// Marks the employee as active for the day and triggers the coin claim flow.
  ///
  /// Usage in UI (call after successful login for employee role):
  /// ```dart
  /// await ref.read(dailyActiveControllerProvider.notifier).dailyUserActive(
  ///   token: loginData.token,
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  /// );
  /// ```
  Future<void> dailyUserActive({
    required String token,
    required String key,
    required String iv,
    required String userId,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(
          () => ref.read(dailyActiveRepositoryProvider).dailyUserActive(
        token: token,
        key: key,
        iv: iv,
        userId: userId,
      ),
    );
  }
}