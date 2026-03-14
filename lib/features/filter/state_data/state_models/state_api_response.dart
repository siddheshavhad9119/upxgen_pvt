import 'package:freezed_annotation/freezed_annotation.dart';

part 'state_api_response.freezed.dart';
part 'state_api_response.g.dart';

/// Flutter/Freezed equivalent of Kotlin [StateApiResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class StateApiResponse(
///     val code: Int,
///     val status: String,
///     val data: List<StateData>
/// )
/// ```
@freezed
class StateApiResponse with _$StateApiResponse {
  const factory StateApiResponse({
    @Default(0) int code,
    @Default('') String status,
    @Default([]) List<StateData> data,
  }) = _StateApiResponse;

  factory StateApiResponse.fromJson(Map<String, dynamic> json) =>
      _$StateApiResponseFromJson(json);
}

/// Flutter/Freezed equivalent of Kotlin [StateData].
///
/// Kotlin original:
/// ```kotlin
/// data class StateData(
///     val id: Int,
///     val state: String,
///     val state_name: String,
///     val state_code: String
/// )
/// ```
@freezed
class StateData with _$StateData {
  const factory StateData({
    @Default(0) int id,
    @Default('') String state,
    @Default('') String state_name,
    @Default('') String state_code,
  }) = _StateData;

  factory StateData.fromJson(Map<String, dynamic> json) =>
      _$StateDataFromJson(json);
}