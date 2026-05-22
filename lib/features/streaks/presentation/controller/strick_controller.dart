import 'package:flutter/cupertino.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/streaks/data/models/total_strick_response.dart';
import 'package:upxgen/features/streaks/data/repository/strick_repository.dart';

part 'strick_controller.g.dart';

/// State controller for the Streak Summary API.
///
/// Covers:
///   - [fetchStrickSummary] → POST CatalogController/new_get_streak_summary
@riverpod
class StrickController extends _$StrickController {
  @override
  AsyncValue<TotalStrickResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch streak summary
  // ---------------------------------------------------------------------------

  /// Fetches the user's full streak summary.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(strickControllerProvider.notifier).fetchStrickSummary(
  ///   token: loginData.token,
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  /// );
  /// ```
  // Future<void> fetchStrickSummary({
  //   required String token,
  //   required String key,
  //   required String iv,
  //   required String userId,
  // }) async {
  //   state = const AsyncValue.loading();
  //
  //   state = await AsyncValue.guard(
  //         () => ref.read(strickRepositoryProvider).getStrickSummary(
  //       token: token,
  //       key: key,
  //       iv: iv,
  //       userId: userId,
  //     ),
  //   );
  // }

  Future<void> fetchStrickSummary({
    required String token,
    required String key,
    required String iv,
    required String userId,
  }) async {
    if (userId.isEmpty || token.isEmpty) {
      debugPrint('Streak: userId or token empty — skipping');
      return;
    }

    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(strickRepositoryProvider).getStrickSummary(
        token:  token,
        key:    key,
        iv:     iv,
        userId: userId,
      ),
    );

    state.whenOrNull(
      data:  (d) => debugPrint('Streak fetched: totalStrickCount=${d?.totalStrickCount}'),
      error: (e, _) => debugPrint('Streak error: $e'),
    );
  }
}