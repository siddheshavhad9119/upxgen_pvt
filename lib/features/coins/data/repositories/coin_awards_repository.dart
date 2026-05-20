import 'dart:math';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/coins/data/models/coin_awards_response.dart';

part 'coin_awards_repository.g.dart';

/// Flutter/Dio equivalent of all Kotlin Retrofit Coin Awards / Redeem endpoints.
///
/// Covers:
///   - POST CatalogController/get_awards_data         → [getAwardsData]   (@FormUrlEncoded)
///   - POST CatalogController/get_coins_list          → [getCoinList]      (@FormUrlEncoded)
///   - POST CatalogController/get_user_coins_details  → [getCoinDetails]   (@FormUrlEncoded)
///   - GET  CatalogController/get_redeem_history      → [getRedeemHistory] (@Header + @Query)
///   - POST CatalogController/redeem_coins            → [getRedeemData]    (@FormUrlEncoded)
class CoinAwardsRepository {
  CoinAwardsRepository(this._dio);

  final Dio _dio;

  static const String _getAwardsDataEndpoint =
      'CatalogController/get_awards_data';
  static const String _getCoinsListEndpoint =
      'CatalogController/get_coins_list';
  static const String _getUserCoinsDetailsEndpoint =
      'CatalogController/get_user_coins_details';
  static const String _getRedeemHistoryEndpoint =
      'CatalogController/get_redeem_history';
  static const String _redeemCoinsEndpoint =
      'CatalogController/redeem_coins';

  // ---------------------------------------------------------------------------
  // Get awards data
  // ---------------------------------------------------------------------------

  /// Fetches the user's coin awards data.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("CatalogController/get_awards_data")
  /// suspend fun getAwardsData(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("user_id") userId: String
  /// ): Response<CoinAwardsDataResponse>
  /// ```
  Future<CoinAwardsDataResponse> getAwardsData({
    required String token,
    required String key,
    required String iv,
    required String userId,
  }) async {
    // ← ADD: encrypt userId
    final encryptedUserId = AESUtil.encrypt(data: userId, base64Key: key, base64Iv: iv);

    final response = await _dio.post<Map<String, dynamic>>(
      _getAwardsDataEndpoint,
      data: FormData.fromMap({
        'key': key,        // @Field("key")
        'iv': iv,          // @Field("iv")
        'user_id': encryptedUserId, // @Field("user_id")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded', // @FormUrlEncoded
        headers: {'Authorization': token},                // @Header
      ),
    );
    return CoinAwardsDataResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get coin list
  // ---------------------------------------------------------------------------

  /// Fetches the full coin task list.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("CatalogController/get_coins_list")
  /// suspend fun getCoinList(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String
  /// ): Response<CoinTaskResponse>
  /// ```
  Future<CoinTaskResponse> getCoinList({
    required String token,
    required String key,
    required String iv,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _getCoinsListEndpoint,
      data: FormData.fromMap({
        'key': key, // @Field("key")
        'iv': iv,   // @Field("iv")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded',
        headers: {'Authorization': token},
      ),
    );
    return CoinTaskResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get coin details
  // ---------------------------------------------------------------------------

  /// Fetches the user's coin breakdown details.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("CatalogController/get_user_coins_details")
  /// suspend fun getCoinDetails(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("user_id") userId: String
  /// ): Response<CoinDetailsResponse>
  /// ```
  Future<CoinDetailsResponse> getCoinDetails({
    required String token,
    required String key,
    required String iv,
    required String userId,
  }) async {
    // ← ADD: encrypt userId
    final encryptedUserId = AESUtil.encrypt(data: userId, base64Key: key, base64Iv: iv);

    final response = await _dio.post<Map<String, dynamic>>(
      _getUserCoinsDetailsEndpoint,
      data: FormData.fromMap({
        'key': key,
        'iv': iv,
        'user_id': encryptedUserId,
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded',
        headers: {'Authorization': token},
      ),
    );
    return CoinDetailsResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Get redeem history
  // ---------------------------------------------------------------------------

  /// Fetches the user's coin redemption history.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @GET("CatalogController/get_redeem_history")
  /// suspend fun getRedeemHistory(
  ///     @Header("Authorization") token: String,
  ///     @Query("key") key: String,
  ///     @Query("iv") iv: String,
  ///     @Query("user_id") userId: String
  /// ): Response<RedeemHistoryResponse>
  /// ```
  ///
  /// Note: GET endpoint with @Header — token via Options, params via queryParameters.
  Future<RedeemHistoryResponse> getRedeemHistory({
    required String token,
    required String key,
    required String iv,
    required String userId,
  }) async {
    // ← ADD: encrypt userId
    final encryptedUserId = AESUtil.encrypt(data: userId, base64Key: key, base64Iv: iv);

    final response = await _dio.get<Map<String, dynamic>>(
      _getRedeemHistoryEndpoint,
      queryParameters: {
        'key': key,        // @Query("key")
        'iv': iv,          // @Query("iv")
        'user_id': encryptedUserId, // @Query("user_id")
      },
      options: Options(
        headers: {'Authorization': token}, // @Header
      ),
    );
    return RedeemHistoryResponse.fromJson(response.data!);
  }

  // ---------------------------------------------------------------------------
  // Redeem coins
  // ---------------------------------------------------------------------------

  /// Redeems coins for a specific award.
  ///
  /// Kotlin original:
  /// ```kotlin
  /// @FormUrlEncoded
  /// @POST("CatalogController/redeem_coins")
  /// suspend fun getRedeemData(
  ///     @Header("Authorization") token: String,
  ///     @Field("key") key: String,
  ///     @Field("iv") iv: String,
  ///     @Field("user_id") userId: String,
  ///     @Field("award_id") awardId: String
  /// ): Response<CoinAwardsDataResponse>
  /// ```
  Future<CoinAwardsDataResponse> getRedeemData({
    required String token,
    required String key,
    required String iv,
    required String userId,
    required String awardId,
  }) async {
    final encryptedUserId = AESUtil.encrypt(data: userId, base64Key: key, base64Iv: iv); // ← ADD

    final response = await _dio.post<Map<String, dynamic>>(
      _redeemCoinsEndpoint,
      data: FormData.fromMap({
        'key': key,          // @Field("key")
        'iv': iv,            // @Field("iv")
        'user_id': encryptedUserId,   // @Field("user_id")
        'award_id': awardId, // @Field("award_id")
      }),
      options: Options(
        contentType: 'application/x-www-form-urlencoded',
        headers: {'Authorization': token},
      ),
    );
    return CoinAwardsDataResponse.fromJson(response.data!);
  }
}

@riverpod
CoinAwardsRepository coinAwardsRepository(CoinAwardsRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return CoinAwardsRepository(dio);
}