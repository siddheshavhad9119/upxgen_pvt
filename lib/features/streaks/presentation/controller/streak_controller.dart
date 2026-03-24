import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/quiz/data/models/quiz_response.dart';
import 'package:upxgen/features/streaks/data/repository/streak_repository.dart';

part 'streak_controller.g.dart';

/// State controller for all Claim / Streak APIs.
///
/// Covers:
///   - [checkTodayReward]      → POST CatalogController/new_check_today_reward
///   - [fetchWeeklyDialog]     → POST CatalogController/new_weekly_claim_status
///   - [submitDailyClaim]      → POST CatalogController/new_claim
///   - [convertStreakToCoins]  → POST CatalogController/new_convert_streak_to_coins
///   - [fetchTotalStrickCount] → POST CatalogController/new_get_total_strick_count
@riverpod
class StreakController extends _$StreakController {
  @override
  AsyncValue<ClaimResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Check today reward
  // ---------------------------------------------------------------------------

  /// Checks today's reward status (weekly dialog show status true/false).
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(streakControllerProvider.notifier).checkTodayReward(
  ///   token: loginData.token,
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  /// );
  /// ```
  Future<void> checkTodayReward({
    required String token,
    required String key,
    required String iv,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(streakRepositoryProvider).newCheckTodayReward(
        token: token,
        key: key,
        iv: iv,
        userId: userId,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Fetch weekly dialog
  // ---------------------------------------------------------------------------

  /// Fetches weekly claim status for the dialog UI.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(streakControllerProvider.notifier).fetchWeeklyDialog(
  ///   token: loginData.token,
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  /// );
  /// ```
  Future<void> fetchWeeklyDialog({
    required String token,
    required String key,
    required String iv,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(streakRepositoryProvider).showWeeklyDialog(
        token: token,
        key: key,
        iv: iv,
        userId: userId,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Submit daily claim
  // ---------------------------------------------------------------------------

  /// Submits the daily streak claim (weekly submit button).
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(streakControllerProvider.notifier).submitDailyClaim(
  ///   token: loginData.token,
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  ///   day: 'Monday',
  /// );
  /// ```
  Future<void> submitDailyClaim({
    required String token,
    required String key,
    required String iv,
    required String userId,
    required String day,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(streakRepositoryProvider).submitDailyClaim(
        token: token,
        key: key,
        iv: iv,
        userId: userId,
        day: day,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Convert streak to coins
  // ---------------------------------------------------------------------------

  /// Converts streak points to coins.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(streakControllerProvider.notifier).convertStreakToCoins(
  ///   token: loginData.token,
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  ///   streakValue: '10',
  /// );
  /// ```
  Future<void> convertStreakToCoins({
    required String token,
    required String key,
    required String iv,
    required String userId,
    required String streakValue,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(streakRepositoryProvider).strickConvertCoin(
        token: token,
        key: key,
        iv: iv,
        userId: userId,
        streakValue: streakValue,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Fetch total streak count
  // ---------------------------------------------------------------------------

  /// Fetches the user's total streak count.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(streakControllerProvider.notifier).fetchTotalStrickCount(
  ///   token: loginData.token,
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  /// );
  /// ```
  Future<void> fetchTotalStrickCount({
    required String token,
    required String key,
    required String iv,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(streakRepositoryProvider).getTotalStrickCount(
        token: token,
        key: key,
        iv: iv,
        userId: userId,
      ),
    );
  }
}