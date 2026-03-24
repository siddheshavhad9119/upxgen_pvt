import 'package:freezed_annotation/freezed_annotation.dart';

part 'quiz_response.freezed.dart';
part 'quiz_response.g.dart';

// =============================================================================
// QuizResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [QuizResponse].
///
/// Kotlin original uses @SerializedName → Flutter uses @JsonKey.
///
/// Kotlin original:
/// ```kotlin
/// data class QuizResponse(
///     @SerializedName("code")    var code: Int? = null,
///     @SerializedName("status")  var status: String? = null,
///     @SerializedName("message") var message: String? = null,
///     @SerializedName("data")    var data: List<QuizData>? = null
/// )
/// ```
@freezed
class QuizResponse with _$QuizResponse {
  const factory QuizResponse({
    @JsonKey(name: 'code') int? code,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'data') List<QuizData>? data,
  }) = _QuizResponse;

  factory QuizResponse.fromJson(Map<String, dynamic> json) =>
      _$QuizResponseFromJson(json);
}

// =============================================================================
// QuizData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [QuizData].
///
/// Kotlin original:
/// ```kotlin
/// data class QuizData(
///     @SerializedName("strick_value")       var strickValue: String? = null,
///     @SerializedName("strick_count")       var strickCount: String? = null,
///     @SerializedName("total_strick_count") var totalStrickCount: Int? = null,
///     @SerializedName("quiz_id")            var quizId: String? = null
/// )
/// ```
@freezed
class QuizData with _$QuizData {
  const factory QuizData({
    @JsonKey(name: 'strick_value') String? strickValue,
    @JsonKey(name: 'strick_count') String? strickCount,
    @JsonKey(name: 'total_strick_count') int? totalStrickCount,
    @JsonKey(name: 'quiz_id') String? quizId,
  }) = _QuizData;

  factory QuizData.fromJson(Map<String, dynamic> json) =>
      _$QuizDataFromJson(json);
}

// =============================================================================
// ClaimResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [ClaimResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class ClaimResponse(
///     @SerializedName("code")    var code: Int? = null,
///     @SerializedName("status")  var status: String? = null,
///     @SerializedName("message") var message: String? = null,
///     @SerializedName("data")    var data: List<ClaimData>? = null
/// )
/// ```
@freezed
class ClaimResponse with _$ClaimResponse {
  const factory ClaimResponse({
    @JsonKey(name: 'code') int? code,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'data') List<ClaimData>? data,
  }) = _ClaimResponse;

  factory ClaimResponse.fromJson(Map<String, dynamic> json) =>
      _$ClaimResponseFromJson(json);
}

// =============================================================================
// ClaimData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [ClaimData].
///
/// Kotlin original:
/// ```kotlin
/// data class ClaimData(
///     val day: String,
///     @SerializedName("is_claimed")         val isClaimed: String,
///     @SerializedName("is_today")           val isToday: String,
///     @SerializedName("claimed_today")      val claimedToday: String,
///     @SerializedName("total_strick_count") val totalStrickCount: String,
///     @SerializedName("requested_streak")   val requestedStreak: String,
///     @SerializedName("converted_streak")   val convertedStreak: String,
///     @SerializedName("coins_added")        val coinsAdded: String,
///     @SerializedName("remaining_streak")   val remainingStreak: String,
///     @SerializedName("total_coins")        val totalCoins: String,
/// )
/// ```
@freezed
class ClaimData with _$ClaimData {
  const factory ClaimData({
    @JsonKey(name: 'day') @Default('') String day,
    @JsonKey(name: 'is_claimed') @Default('') String isClaimed,
    @JsonKey(name: 'is_today') @Default('') String isToday,
    @JsonKey(name: 'claimed_today') @Default('') String claimedToday,
    @JsonKey(name: 'total_strick_count') @Default('') String totalStrickCount,
    @JsonKey(name: 'requested_streak') @Default('') String requestedStreak,
    @JsonKey(name: 'converted_streak') @Default('') String convertedStreak,
    @JsonKey(name: 'coins_added') @Default('') String coinsAdded,
    @JsonKey(name: 'remaining_streak') @Default('') String remainingStreak,
    @JsonKey(name: 'total_coins') @Default('') String totalCoins,
  }) = _ClaimData;

  factory ClaimData.fromJson(Map<String, dynamic> json) =>
      _$ClaimDataFromJson(json);
}

// =============================================================================
// CoinResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [CoinResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class CoinResponse(
///     @SerializedName("code")    var code: Int? = null,
///     @SerializedName("status")  var status: String? = null,
///     @SerializedName("message") var message: String? = null,
///     @SerializedName("data")    var data: List<CoinData>? = null
/// )
/// ```
@freezed
class CoinResponse with _$CoinResponse {
  const factory CoinResponse({
    @JsonKey(name: 'code') int? code,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'data') List<CoinData>? data,
  }) = _CoinResponse;

  factory CoinResponse.fromJson(Map<String, dynamic> json) =>
      _$CoinResponseFromJson(json);
}

// =============================================================================
// CoinData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [CoinData].
///
/// Kotlin original:
/// ```kotlin
/// data class CoinData(
///     @SerializedName("coin_count")       var coinCount: String? = null,
///     @SerializedName("total_coin_count") var totalCoinCount: Int? = null
/// )
/// ```
@freezed
class CoinData with _$CoinData {
  const factory CoinData({
    @JsonKey(name: 'coin_count') String? coinCount,
    @JsonKey(name: 'total_coin_count') int? totalCoinCount,
  }) = _CoinData;

  factory CoinData.fromJson(Map<String, dynamic> json) =>
      _$CoinDataFromJson(json);
}