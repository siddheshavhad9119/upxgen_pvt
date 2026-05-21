import 'package:freezed_annotation/freezed_annotation.dart';

part 'quiz_list_response.freezed.dart';
part 'quiz_list_response.g.dart';

/// Flutter/Freezed equivalent of Kotlin [QuizListResponse].
///
/// Kotlin original (package: com.uvk.internkart.ui.employeer.home.newUIhome.quiz.list):
/// ```kotlin
/// data class QuizListResponse(
///     @SerializedName("code")    var code: Int? = null,
///     @SerializedName("status")  var status: String? = null,
///     @SerializedName("message") var message: String? = null,
///     @SerializedName("data")    var data: List<QuizData>? = null
/// )
/// ```
@freezed
class QuizListResponse with _$QuizListResponse {
  const factory QuizListResponse({
    @JsonKey(name: 'code') int? code,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'data') List<QuizData>? data,
  }) = _QuizListResponse;

  factory QuizListResponse.fromJson(Map<String, dynamic> json) =>
      _$QuizListResponseFromJson(json);
}

/// Flutter/Freezed equivalent of Kotlin [QuizData].
///
/// Kotlin original:
/// ```kotlin
/// data class QuizData(
///     @SerializedName("id")    var id: String? = null,
///     @SerializedName("title") var title: String? = null,
///     @SerializedName("image") var image: String? = null,
///     @SerializedName("url")   var url: String? = null
/// )
/// ```
@freezed
class QuizData with _$QuizData {
  const factory QuizData({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'image') String? image,
    @JsonKey(name: 'url') String? url,
  }) = _QuizData;

  factory QuizData.fromJson(Map<String, dynamic> json) =>
      _$QuizDataFromJson(json);
}