import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/quiz/data/models/quiz_response.dart';
import 'package:upxgen/features/coins/data/repositories/coin_repository.dart';

part 'coin_controller.g.dart';

/// State controller for Coin APIs.
///
/// Covers:
///   - [fetchCoinCount] → GET  CatalogController/get_total_coins
///   - [addCoin]        → POST CatalogController/add_coins  (@FormUrlEncoded)
@riverpod
class CoinController extends _$CoinController {
  @override
  AsyncValue<CoinResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch coin count
  // ---------------------------------------------------------------------------

  /// Fetches the user's total coin count.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(coinControllerProvider.notifier)
  ///     .fetchCoinCount(userId: loginData.id);
  /// ```
  Future<void> fetchCoinCount({required String userId}) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(
          () => ref.read(coinRepositoryProvider).getCoinCount(userId: userId),
    );
  }

  // ---------------------------------------------------------------------------
  // Add coin
  // ---------------------------------------------------------------------------

  /// Adds coins for the user for a given activity type.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(coinControllerProvider.notifier).addCoin(
  ///   token: loginData.token,
  ///   key: encryptionKey,
  ///   iv: encryptionIv,
  ///   userId: loginData.id,
  ///   type: 'daily',
  /// );
  /// ```
  Future<void> addCoin({
    required String token,
    required String key,
    required String iv,
    required String userId,
    required String type,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(
          () => ref.read(coinRepositoryProvider).addCoin(
        token: token,
        key: key,
        iv: iv,
        userId: userId,
        type: type,
      ),
    );
  }
}