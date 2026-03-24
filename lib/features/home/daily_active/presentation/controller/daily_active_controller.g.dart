// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_active_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$dailyActiveControllerHash() =>
    r'59ea4317ca3e1c5ff72fd33f20dd7879359a1d56';

/// State controller for the Daily User Active API.
///
/// Used for employee only — called on login to trigger the daily coin claim
/// flash popup. After 7 consecutive days, 1 streak is completed.
///
/// Covers:
///   - [dailyUserActive] → POST CatalogController/daily_user_active_data
///
/// Copied from [DailyActiveController].
@ProviderFor(DailyActiveController)
final dailyActiveControllerProvider =
    AutoDisposeNotifierProvider<
      DailyActiveController,
      AsyncValue<SignUpResponse?>
    >.internal(
      DailyActiveController.new,
      name: r'dailyActiveControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$dailyActiveControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$DailyActiveController =
    AutoDisposeNotifier<AsyncValue<SignUpResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
