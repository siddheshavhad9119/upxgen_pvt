import 'package:freezed_annotation/freezed_annotation.dart';

part 'district_api_response.freezed.dart';
part 'district_api_response.g.dart';

/// Flutter/Freezed equivalent of Kotlin [DistrictApiResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class DistrictApiResponse(
///     val data: ArrayList<DistrictData>,
///     val status: String,
///     val code: String
/// )
/// ```
@freezed
class DistrictApiResponse with _$DistrictApiResponse {
  const factory DistrictApiResponse({
    @Default([]) List<DistrictData> data,
    @Default('') String status,
    @Default('') String code,
  }) = _DistrictApiResponse;

  factory DistrictApiResponse.fromJson(Map<String, dynamic> json) =>
      _$DistrictApiResponseFromJson(json);
}

/// Flutter/Freezed equivalent of Kotlin [DistrictData].
///
/// Kotlin original:
/// ```kotlin
/// data class DistrictData(
///     val id: Int,
///     val district: String,
///     val district_name: String,
///     var isSelected: Boolean = false
///     /*  val CITY_ID: Int,
///         val CITY_NAME: String,
///         val STATE_ID: Int,
///         var isSelected: Boolean = false */
/// )
/// ```
///
/// Note: [isSelected] is a UI-state field (not from server JSON).
/// It defaults to [false] exactly as Kotlin's default parameter.
/// The commented-out fields (CITY_ID, CITY_NAME, STATE_ID) are preserved
/// as comments below for reference, matching Kotlin source.
@freezed
class DistrictData with _$DistrictData {
  const factory DistrictData({
    @Default(0) int id,
    @Default('') String district,
    @Default('') String district_name,
    // UI-state field — not from server; default false (mirrors Kotlin)
    // var isSelected: Boolean = false
    @Default(false) bool isSelected,
    // Commented-out fields preserved from Kotlin source:
    // val CITY_ID: Int,
    // val CITY_NAME: String,
    // val STATE_ID: Int,
  }) = _DistrictData;

  factory DistrictData.fromJson(Map<String, dynamic> json) =>
      _$DistrictDataFromJson(json);
}