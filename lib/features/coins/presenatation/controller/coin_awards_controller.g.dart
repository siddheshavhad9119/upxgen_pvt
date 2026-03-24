// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coin_awards_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$coinAwardsControllerHash() =>
    r'7e5a56dbe50938ec329513b67efd487ae103a6d1';

/// State controller for Coin Awards APIs.
///
/// Covers:
///   - [fetchAwardsData] → POST CatalogController/get_awards_data   (@FormUrlEncoded)
///   - [redeemCoins]     → POST CatalogController/redeem_coins       (@FormUrlEncoded)
///
/// Copied from [CoinAwardsController].
@ProviderFor(CoinAwardsController)
final coinAwardsControllerProvider =
    AutoDisposeNotifierProvider<
      CoinAwardsController,
      AsyncValue<CoinAwardsDataResponse?>
    >.internal(
      CoinAwardsController.new,
      name: r'coinAwardsControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$coinAwardsControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$CoinAwardsController =
    AutoDisposeNotifier<AsyncValue<CoinAwardsDataResponse?>>;
String _$coinTaskControllerHash() =>
    r'0b312c1bf08063324ef1cb1e8ba72798e83a57b3';

/// State controller for the Coin Task List API.
///
/// Covers:
///   - [fetchCoinList] → POST CatalogController/get_coins_list (@FormUrlEncoded)
///
/// Copied from [CoinTaskController].
@ProviderFor(CoinTaskController)
final coinTaskControllerProvider =
    AutoDisposeNotifierProvider<
      CoinTaskController,
      AsyncValue<CoinTaskResponse?>
    >.internal(
      CoinTaskController.new,
      name: r'coinTaskControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$coinTaskControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$CoinTaskController =
    AutoDisposeNotifier<AsyncValue<CoinTaskResponse?>>;
String _$coinDetailsControllerHash() =>
    r'c371ab4a57bae3766b5b4ebfa04b9bafb7a14533';

/// State controller for the Coin Details API.
///
/// Covers:
///   - [fetchCoinDetails] → POST CatalogController/get_user_coins_details (@FormUrlEncoded)
///
/// Copied from [CoinDetailsController].
@ProviderFor(CoinDetailsController)
final coinDetailsControllerProvider =
    AutoDisposeNotifierProvider<
      CoinDetailsController,
      AsyncValue<CoinDetailsResponse?>
    >.internal(
      CoinDetailsController.new,
      name: r'coinDetailsControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$coinDetailsControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$CoinDetailsController =
    AutoDisposeNotifier<AsyncValue<CoinDetailsResponse?>>;
String _$redeemHistoryControllerHash() =>
    r'bf19536d7fb726a49d9d169eb92646e10f922942';

/// State controller for the Redeem History API.
///
/// Covers:
///   - [fetchRedeemHistory] → GET CatalogController/get_redeem_history (@Header + @Query)
///
/// Copied from [RedeemHistoryController].
@ProviderFor(RedeemHistoryController)
final redeemHistoryControllerProvider =
    AutoDisposeNotifierProvider<
      RedeemHistoryController,
      AsyncValue<RedeemHistoryResponse?>
    >.internal(
      RedeemHistoryController.new,
      name: r'redeemHistoryControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$redeemHistoryControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$RedeemHistoryController =
    AutoDisposeNotifier<AsyncValue<RedeemHistoryResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
