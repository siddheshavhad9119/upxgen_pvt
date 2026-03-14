import 'package:freezed_annotation/freezed_annotation.dart';

part 'tab_response.freezed.dart';
part 'tab_response.g.dart';

///main category on click opens its category then the tab names comes like opportunities , challenges , mentor etc

/// Flutter/Freezed equivalent of Kotlin [TabResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class TabResponse(
///     val code: Int,
///     val status: String,
///     val data: List<TabData>,
///     val message: String
/// )
/// ```
@freezed
class TabResponse with _$TabResponse {
  const factory TabResponse({
    @Default(0) int code,
    @Default('') String status,
    @Default([]) List<TabData> data,
    @Default('') String message,
  }) = _TabResponse;

  factory TabResponse.fromJson(Map<String, dynamic> json) =>
      _$TabResponseFromJson(json);
}

/// Flutter/Freezed equivalent of Kotlin [TabData].
///
/// Kotlin original:
/// ```kotlin
/// data class TabData(
///     @SerializedName("id")    var id: String? = null,
///     @SerializedName("title") var title_name: String? = null,
/// )
/// ```
///
/// Note: [title_name] maps from JSON key `"title"` via [@JsonKey],
/// preserving the Kotlin @SerializedName("title") → field name title_name mapping.
@freezed
class TabData with _$TabData {
  const factory TabData({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'title') String? title_name, // @SerializedName("title") → title_name
  }) = _TabData;

  factory TabData.fromJson(Map<String, dynamic> json) =>
      _$TabDataFromJson(json);
}