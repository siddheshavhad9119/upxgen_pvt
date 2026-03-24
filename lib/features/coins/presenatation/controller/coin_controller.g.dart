// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coin_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$coinControllerHash() => r'062188a0c6be6e012cdb16d1e026f1553dd23b8f';

/// State controller for Coin APIs.
///
/// Covers:
///   - [fetchCoinCount] → GET  CatalogController/get_total_coins
///   - [addCoin]        → POST CatalogController/add_coins  (@FormUrlEncoded)
///
/// Copied from [CoinController].
@ProviderFor(CoinController)
final coinControllerProvider =
    AutoDisposeNotifierProvider<
      CoinController,
      AsyncValue<CoinResponse?>
    >.internal(
      CoinController.new,
      name: r'coinControllerProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$coinControllerHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$CoinController = AutoDisposeNotifier<AsyncValue<CoinResponse?>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
