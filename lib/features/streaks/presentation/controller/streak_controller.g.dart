// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'streak_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$streakControllerHash() => r'ef371bba371285b7eea6a8bbd76b96173b748455';

/// State controller for all Claim / Streak APIs.
///
/// Covers:
///   - [checkTodayReward]      → POST CatalogController/new_check_today_reward
///   - [fetchWeeklyDialog]     → POST CatalogController/new_weekly_claim_status
///   - [submitDailyClaim]      → POST CatalogController/new_claim
///   - [convertStreakToCoins]  → POST CatalogController/new_convert_streak_to_coins
///   - [fetchTotalStrickCount] → POST CatalogController/new_get_total_strick_count
///
/// Copied from [StreakController].
@ProviderFor(StreakController)
final streakControllerProvider =
    AutoDisposeNotifierProvider<
      StreakController,
      AsyncValue<ClaimResponse?>
    >.internal(
      StreakController.new,
      name: r'streakControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$streakControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$StreakController = AutoDisposeNotifier<AsyncValue<ClaimResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
