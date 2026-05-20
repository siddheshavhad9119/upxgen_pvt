import 'package:freezed_annotation/freezed_annotation.dart';

part 'coin_awards_response.freezed.dart';
part 'coin_awards_response.g.dart';

// =============================================================================
// CoinTaskResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [CoinTaskResponse].
///
/// Kotlin original:
/// ```kotlin
/// // API Response
/// data class CoinTaskResponse(
///     val status: Boolean,
///     val data: List<CoinTaskDto>
/// )
/// ```

String _toString(dynamic value) {
  if (value == null) return '';
  return value.toString();
}

class _StringConverter implements JsonConverter<String, dynamic> {
  const _StringConverter();
  @override
  String fromJson(dynamic json) => _toString(json);
  @override
  dynamic toJson(String value) => value;
}

@freezed
class CoinTaskResponse with _$CoinTaskResponse {
  const factory CoinTaskResponse({
    @Default(false) bool status,
    @Default([]) List<CoinTaskDto> data,
  }) = _CoinTaskResponse;

  factory CoinTaskResponse.fromJson(Map<String, dynamic> json) =>
      _$CoinTaskResponseFromJson(json);
}

// =============================================================================
// CoinTaskDto
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [CoinTaskDto].
///
/// Kotlin original:
/// ```kotlin
/// // API Item
/// data class CoinTaskDto(
///     val task_name: String,
///     val coin_master_id: String,
///     val description: String,
///     val coin_value: String
/// )
/// ```
@freezed
class CoinTaskDto with _$CoinTaskDto {
  const factory CoinTaskDto({
    @Default('') String task_name,
    @Default('') String coin_master_id,
    @Default('') String description,
    @Default('') String coin_value,
  }) = _CoinTaskDto;

  factory CoinTaskDto.fromJson(Map<String, dynamic> json) =>
      _$CoinTaskDtoFromJson(json);
}

// =============================================================================
// CoinTaskModel  (UI Model — not a server response)
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [CoinTaskModel].
///
/// Kotlin original:
/// ```kotlin
/// // UI Model
/// data class CoinTaskModel(
///     val title: String,
///     val coins: String,
///     val description: String
/// )
/// ```
@freezed
class CoinTaskModel with _$CoinTaskModel {
  const factory CoinTaskModel({
    @Default('') String title,
    @Default('') String coins,
    @Default('') String description,
  }) = _CoinTaskModel;

  factory CoinTaskModel.fromJson(Map<String, dynamic> json) =>
      _$CoinTaskModelFromJson(json);
}

// =============================================================================
// CoinAwardsDataResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [CoinAwardsDataResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class CoinAwardsDataResponse(
///     val code: String,
///     val status: String,
///     val message: String,
///     val user_total_coins: String,
///     val data: List<CoinAwardsData>
/// )
/// ```
@freezed
class CoinAwardsDataResponse with _$CoinAwardsDataResponse {
  const factory CoinAwardsDataResponse({
    @_StringConverter() @Default('') String code,  // ← API sends int
    @Default('') String status,
    @Default('') String message,
    @Default('') String user_total_coins,
    @Default([]) List<CoinAwardsData> data,
  }) = _CoinAwardsDataResponse;

  factory CoinAwardsDataResponse.fromJson(Map<String, dynamic> json) =>
      _$CoinAwardsDataResponseFromJson(json);
}

// =============================================================================
// CoinAwardsData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [CoinAwardsData].
///
/// Kotlin original:
/// ```kotlin
/// data class CoinAwardsData(
///     val award_id: String,
///     val award_name: String,
///     val coin_status: String,
///     val award_coins: String,
///     val award_description: String,
///     val created_at: String,
///     val redeemed: String,
///     val remaining: String
/// )
/// ```
@freezed
class CoinAwardsData with _$CoinAwardsData {
  const factory CoinAwardsData({
    @Default('') String award_id,
    @Default('') String award_name,
    @Default('') String coin_status,
    @Default('') String award_coins,
    @Default('') String award_description,
    @Default('') String created_at,
    @Default('') String redeemed,
    @Default('') String remaining,
  }) = _CoinAwardsData;

  factory CoinAwardsData.fromJson(Map<String, dynamic> json) =>
      _$CoinAwardsDataFromJson(json);
}

// =============================================================================
// CoinDetailsResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [CoinDetailsResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class CoinDetailsResponse(
///     val code: String,
///     val status: String,
///     val message: String,
///     val total_coins: String,
///     val data: List<CoinsData>
/// )
/// ```
@freezed
class CoinDetailsResponse with _$CoinDetailsResponse {
  const factory CoinDetailsResponse({
    @_StringConverter() @Default('') String code,  // ← API sends int
    @Default('') String status,
    @Default('') String message,
    @Default('') String total_coins,
    @Default([]) List<CoinsData> data,
  }) = _CoinDetailsResponse;

  factory CoinDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$CoinDetailsResponseFromJson(json);
}

// =============================================================================
// CoinsData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [CoinsData].
///
/// Kotlin original:
/// ```kotlin
/// data class CoinsData(
///     val task: String,
///     val user_coins: String,
///     val coin_value: String,
///     val description: String
/// )
/// ```
@freezed
class CoinsData with _$CoinsData {
  const factory CoinsData({
    @Default('') String task,
    @Default('') String user_coins,
    @_StringConverter() @Default('') String coin_value,  // ← may be int
    @Default('') String description,
  }) = _CoinsData;

  factory CoinsData.fromJson(Map<String, dynamic> json) =>
      _$CoinsDataFromJson(json);
}

// =============================================================================
// RedeemHistoryResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [RedeemHistoryResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class RedeemHistoryResponse(
///     val code: String,
///     val status: String,
///     val message: String,
///     val coin_balance: String,
///     val data: List<RedeemHistoryData>
/// )
/// ```
@freezed
class RedeemHistoryResponse with _$RedeemHistoryResponse {
  const factory RedeemHistoryResponse({
    @_StringConverter() @Default('') String code,  // ← API sends int
    @Default('') String status,
    @Default('') String message,
    @Default('') String coin_balance,
    @Default([]) List<RedeemHistoryData> data,
  }) = _RedeemHistoryResponse;

  factory RedeemHistoryResponse.fromJson(Map<String, dynamic> json) =>
      _$RedeemHistoryResponseFromJson(json);
}

// =============================================================================
// RedeemHistoryData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [RedeemHistoryData].
///
/// Kotlin original:
/// ```kotlin
/// data class RedeemHistoryData(
///     val redeem_id: String,
///     val award_id: String,
///     val award_name: String,
///     val award_description: String,
///     val redeem_coins: String,
///     val redeem_date: String
/// )
/// ```
@freezed
class RedeemHistoryData with _$RedeemHistoryData {
  const factory RedeemHistoryData({
    @Default('') String redeem_id,
    @Default('') String award_id,
    @Default('') String award_name,
    @Default('') String award_description,
    @Default('') String redeem_coins,
    @Default('') String redeem_date,
  }) = _RedeemHistoryData;

  factory RedeemHistoryData.fromJson(Map<String, dynamic> json) =>
      _$RedeemHistoryDataFromJson(json);
}