import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/coins/data/models/coin_awards_response.dart';
import 'package:upxgen/features/coins/data/repositories/coin_awards_repository.dart';

part 'coin_awards_controller.g.dart';

// =============================================================================
// CoinAwardsController — CoinAwardsDataResponse endpoints
// =============================================================================

/// State controller for Coin Awards APIs.
///
/// Covers:
///   - [fetchAwardsData] → POST CatalogController/get_awards_data   (@FormUrlEncoded)
///   - [redeemCoins]     → POST CatalogController/redeem_coins       (@FormUrlEncoded)
@riverpod
class CoinAwardsController extends _$CoinAwardsController {
  @override
  AsyncValue<CoinAwardsDataResponse?> build() => const AsyncValue.data(null);

  /// Usage in UI:
  /// ```dart
  /// await ref.read(coinAwardsControllerProvider.notifier).fetchAwardsData(
  ///   token: loginData.token,
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  /// );
  /// ```
  Future<void> fetchAwardsData({
    required String token,
    required String key,
    required String iv,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(coinAwardsRepositoryProvider).getAwardsData(
        token: token,
        key: key,
        iv: iv,
        userId: userId,
      ),
    );
  }

  /// Usage in UI:
  /// ```dart
  /// await ref.read(coinAwardsControllerProvider.notifier).redeemCoins(
  ///   token: loginData.token,
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  ///   awardId: '3',
  /// );
  /// ```
  Future<void> redeemCoins({
    required String token,
    required String key,
    required String iv,
    required String userId,
    required String awardId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(coinAwardsRepositoryProvider).getRedeemData(
        token: token,
        key: key,
        iv: iv,
        userId: userId,
        awardId: awardId,
      ),
    );
  }
}

// =============================================================================
// CoinTaskController — CoinTaskResponse endpoint
// =============================================================================

/// State controller for the Coin Task List API.
///
/// Covers:
///   - [fetchCoinList] → POST CatalogController/get_coins_list (@FormUrlEncoded)
@riverpod
class CoinTaskController extends _$CoinTaskController {
  @override
  AsyncValue<CoinTaskResponse?> build() => const AsyncValue.data(null);

  /// Usage in UI:
  /// ```dart
  /// await ref.read(coinTaskControllerProvider.notifier).fetchCoinList(
  ///   token: loginData.token,
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  /// );
  /// ```
  Future<void> fetchCoinList({
    required String token,
    required String key,
    required String iv,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(coinAwardsRepositoryProvider).getCoinList(
        token: token,
        key: key,
        iv: iv,
      ),
    );
  }
}

// =============================================================================
// CoinDetailsController — CoinDetailsResponse endpoint
// =============================================================================

/// State controller for the Coin Details API.
///
/// Covers:
///   - [fetchCoinDetails] → POST CatalogController/get_user_coins_details (@FormUrlEncoded)
@riverpod
class CoinDetailsController extends _$CoinDetailsController {
  @override
  AsyncValue<CoinDetailsResponse?> build() => const AsyncValue.data(null);

  /// Usage in UI:
  /// ```dart
  /// await ref.read(coinDetailsControllerProvider.notifier).fetchCoinDetails(
  ///   token: loginData.token,
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  /// );
  /// ```
  Future<void> fetchCoinDetails({
    required String token,
    required String key,
    required String iv,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(coinAwardsRepositoryProvider).getCoinDetails(
        token: token,
        key: key,
        iv: iv,
        userId: userId,
      ),
    );
  }
}

// =============================================================================
// RedeemHistoryController — RedeemHistoryResponse endpoint
// =============================================================================

/// State controller for the Redeem History API.
///
/// Covers:
///   - [fetchRedeemHistory] → GET CatalogController/get_redeem_history (@Header + @Query)
@riverpod
class RedeemHistoryController extends _$RedeemHistoryController {
  @override
  AsyncValue<RedeemHistoryResponse?> build() => const AsyncValue.data(null);

  /// Usage in UI:
  /// ```dart
  /// await ref.read(redeemHistoryControllerProvider.notifier).fetchRedeemHistory(
  ///   token: loginData.token,
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  /// );
  /// ```
  Future<void> fetchRedeemHistory({
    required String token,
    required String key,
    required String iv,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(coinAwardsRepositoryProvider).getRedeemHistory(
        token: token,
        key: key,
        iv: iv,
        userId: userId,
      ),
    );
  }
}