import 'package:freezed_annotation/freezed_annotation.dart';

part 'story_post_response.freezed.dart';
part 'story_post_response.g.dart';

// =============================================================================
// PostModel
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [PostModel].
///
/// Kotlin original:
/// ```kotlin
/// data class PostModel(
///     val user_name: String,
///     val comp_name: String,
///     val description: String,
///     val imageUrl: Any
/// )
/// ```
///
/// Note: [imageUrl] is Kotlin [Any] (can be String, Uri, Drawable etc.)
/// → mapped to [dynamic] in Dart.
@freezed
class PostModel with _$PostModel {
  const factory PostModel({
    @Default('') String user_name,
    @Default('') String comp_name,
    @Default('') String description,
    dynamic imageUrl, // Any in Kotlin → dynamic in Dart
  }) = _PostModel;

  factory PostModel.fromJson(Map<String, dynamic> json) =>
      _$PostModelFromJson(json);
}

// =============================================================================
// StoryPostResponse — root wrapper (used by ALL endpoints)
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [StoryPostResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class StoryPostResponse(
///     val code: String,
///     val status: String,
///     val message: String,
///     val link: String,
///     val type: String,
///     val story_post_id: String,
///     val like_count: Int,
///     val is_like: Boolean,
///     val data: List<StoryPostData>
/// )
/// ```
@freezed
class StoryPostResponse with _$StoryPostResponse {
  const factory StoryPostResponse({
    @Default('') String code,          // String — not Int
    @Default('') String status,
    @Default('') String message,
    @Default('') String link,
    @Default('') String type,
    @Default('') String story_post_id,
    @Default(0) int like_count,
    @Default(false) bool is_like,
    @Default([]) List<StoryPostData> data,
  }) = _StoryPostResponse;

  factory StoryPostResponse.fromJson(Map<String, dynamic> json) =>
      _$StoryPostResponseFromJson(json);
}

// =============================================================================
// StoryPostData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [StoryPostData].
///
/// Kotlin original:
/// ```kotlin
/// data class StoryPostData(
///     val id: String?,
///     val user_id: String?,
///     val name: String?,
///     val story_post_image: String?,
///     val location: String?,
///     val company_name: String?,
///     val description: String,        // non-nullable
///     val role: String?,
///     val user_name: String?,
///     val profile_image: String?,
///     var is_like: Boolean?,
///     var save_status: Boolean?,
///     var like_count: String?,
///     var comment_count: String?,
///     val created_at: String,         // non-nullable
///     val repost_status: Boolean?,
///     val repost_id: String?,
///     val repost_user_id: String?,
///     val repost_user_name: String?,
///     val repost_date: String?,
///     val repost_comment: String?,
///     var isExpanded: Boolean = false  // ADD THIS — UI state field
/// )
/// ```
///
/// Note: [isExpanded] is a UI-state field (var with default false in Kotlin).
/// All nullable fields preserved as nullable exactly as Kotlin.
@freezed
class StoryPostData with _$StoryPostData {
  const factory StoryPostData({
    String? id,
    String? user_id,
    String? name,
    String? story_post_image,
    String? location,
    String? company_name,
    @Default('') String description,  // non-nullable in Kotlin
    String? role,
    String? user_name,
    String? profile_image,
    bool? is_like,                    // var Boolean?
    bool? save_status,                // var Boolean?
    String? like_count,               // var String?
    String? comment_count,            // var String?
    @Default('') String created_at,   // non-nullable in Kotlin
    bool? repost_status,
    String? repost_id,
    String? repost_user_id,
    String? repost_user_name,
    String? repost_date,
    String? repost_comment,
    // UI-state field — var isExpanded: Boolean = false
    @Default(false) bool isExpanded,
  }) = _StoryPostData;

  factory StoryPostData.fromJson(Map<String, dynamic> json) =>
      _$StoryPostDataFromJson(json);
}

// =============================================================================
// StoryPostRequestBody
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [StoryPostRequestBody].
///
/// Used as @Body in the commented-out add_story_post endpoint.
///
/// Kotlin original:
/// ```kotlin
/// data class StoryPostRequestBody(
///     val token: String,
///     val user_id: String,
///     val name: String,
///     val location: String,
///     val company_name: String,
///     val role: String,
///     val description: String,
///     val story_post_image: String
/// )
/// ```
@freezed
class StoryPostRequestBody with _$StoryPostRequestBody {
  const factory StoryPostRequestBody({
    @Default('') String token,
    @Default('') String user_id,
    @Default('') String name,
    @Default('') String location,
    @Default('') String company_name,
    @Default('') String role,
    @Default('') String description,
    @Default('') String story_post_image,
  }) = _StoryPostRequestBody;

  factory StoryPostRequestBody.fromJson(Map<String, dynamic> json) =>
      _$StoryPostRequestBodyFromJson(json);
}

// =============================================================================
// CommentResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [CommentResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class CommentResponse(
///     val code: Int,
///     val status: String,
///     val data: List<Comment>,
///     val message: String
/// )
/// ```
@freezed
class CommentResponse with _$CommentResponse {
  const factory CommentResponse({
    @Default(0) int code,
    @Default('') String status,
    @Default([]) List<Comment> data,
    @Default('') String message,
  }) = _CommentResponse;

  factory CommentResponse.fromJson(Map<String, dynamic> json) =>
      _$CommentResponseFromJson(json);
}

// =============================================================================
// Comment
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [Comment].
///
/// Kotlin original:
/// ```kotlin
/// data class Comment(
///     val id: String,
///     val commented_user_profile_image: String,
///     val story_post_user_id: String,
///     val story_post_id: String,
///     val comment: String,
///     val parent_comment_id: String,
///     val commented_user_name: String,
///     val story_post_name: String,
///     val story_post_added_by: String,
///     // val is_like: Boolean,  // commented out in Kotlin
///     val is_like: String,      // active version
///     val like_count: String,
///     val comment_time: String,
///     val reply_count: String,
///     val repost_id: String,
///     val replies: List<Reply>
/// )
/// ```
///
/// Note: [is_like] is String (not Boolean) — the Boolean version is commented
/// out in Kotlin; the String version is the active one.
@freezed
class Comment with _$Comment {
  const factory Comment({
    @Default('') String id,
    @Default('') String commented_user_profile_image,
    @Default('') String story_post_user_id,
    @Default('') String story_post_id,
    @Default('') String comment,
    @Default('') String parent_comment_id,
    @Default('') String commented_user_name,
    @Default('') String story_post_name,
    @Default('') String story_post_added_by,
    // Commented-out alternative (kept for reference):
    // bool is_like,
    @Default('') String is_like, // active — String not Boolean
    @Default('') String like_count,
    @Default('') String comment_time,
    @Default('') String reply_count,
    @Default('') String repost_id,
    @Default([]) List<Reply> replies,
  }) = _Comment;

  factory Comment.fromJson(Map<String, dynamic> json) =>
      _$CommentFromJson(json);
}

// =============================================================================
// Reply
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [Reply].
///
/// Kotlin original:
/// ```kotlin
/// data class Reply(
///     val id: String,
///     val story_post_user_id: String,
///     val story_post_id: String,
///     val comment: String,
///     val reply_time: String,
///     val parent_comment_id: String,
///     val commented_user_name: String,
///     val story_post_name: String,
///     val story_post_added_by: String
/// )
/// ```
@freezed
class Reply with _$Reply {
  const factory Reply({
    @Default('') String id,
    @Default('') String story_post_user_id,
    @Default('') String story_post_id,
    @Default('') String comment,
    @Default('') String reply_time,
    @Default('') String parent_comment_id,
    @Default('') String commented_user_name,
    @Default('') String story_post_name,
    @Default('') String story_post_added_by,
  }) = _Reply;

  factory Reply.fromJson(Map<String, dynamic> json) =>
      _$ReplyFromJson(json);
}