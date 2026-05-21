import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_response.freezed.dart';
part 'notification_response.g.dart';

/// Flutter/Freezed equivalent of Kotlin [NotificationResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class NotificationResponse(
///     val status: Boolean,
///     val message: String,
///     val code: String,
///     val count: Int,
///     val data: List<NotificationData>
/// )
/// ```
@freezed
class NotificationResponse with _$NotificationResponse {
  const factory NotificationResponse({
    @Default(false) bool status,
    @Default('') String message,
    @Default('') String code,
    @Default(0) int count,
    @Default([]) List<NotificationData> data,
  }) = _NotificationResponse;

  factory NotificationResponse.fromJson(Map<String, dynamic> json) =>
      _$NotificationResponseFromJson(json);
}

/// Flutter/Freezed equivalent of Kotlin [NotificationData].
///
/// Kotlin original:
/// ```kotlin
/// data class NotificationData(
///     val user_id : String,
///     val id : String,
///     val jobId : String,
///     val job_id : String,
///     val title : String,
///     val message : String,
///     val notification_type : String,
///     val is_read : String,
///     val latitude : String,
///     val created_at : String,
///     val receiver_id : String,
///     val sender_id : String,
///     val name : String,
///     val profile_image : String,
///     val version_code : String,
///     val challenge_type: String,
///     val challenge_type_id : String,
///     val challenge_id : String,
///     val apply_challenge_id : String,
///     val community_id : String,
///     val sub_community_id : String,
///     val current_status : String,
///     val action : String,
///     val question : String,
///     val question_id : String
/// )
/// ```
@freezed
class NotificationData with _$NotificationData {
  const factory NotificationData({
    @Default('') String user_id,
    @Default('') String id,
    @Default('') String jobId,
    @Default('') String job_id,
    @Default('') String title,
    @Default('') String message,
    @Default('') String notification_type,
    @Default('') String is_read,
    @Default('') String latitude,
    @Default('') String created_at,
    @Default('') String receiver_id,
    @Default('') String sender_id,
    @Default('') String name,
    @Default('') String profile_image,
    @Default('') String version_code,
    @Default('') String challenge_type,
    @Default('') String challenge_type_id,
    @Default('') String challenge_id,
    @Default('') String apply_challenge_id,
    @Default('') String community_id,
    @Default('') String sub_community_id,
    @Default('') String current_status,
    @Default('') String action,
    @Default('') String question,
    @Default('') String question_id,
  }) = _NotificationData;

  factory NotificationData.fromJson(Map<String, dynamic> json) =>
      _$NotificationDataFromJson(json);
}