// lib/features/community/data/models/community_model.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'community_model.freezed.dart';
part 'community_model.g.dart';

// ---------------------------------------------------------------------------
// Type-safe converters — handle int / bool / String / null, never throw
// ---------------------------------------------------------------------------

String _strFromJson(dynamic v) => v?.toString() ?? '';

int _intFromJson(dynamic v) {
  if (v == null) return 0;
  if (v is int) return v;
  if (v is bool) return v ? 1 : 0;
  return int.tryParse(v.toString()) ?? 0;
}

// ---------------------------------------------------------------------------
// CommunityResponse
// ---------------------------------------------------------------------------

@freezed
class CommunityResponse with _$CommunityResponse {
  const factory CommunityResponse({
    required int code,
    required String status,
    required String message,
    // join_community / cancel_community  → returns items under "community_data"
    // join_community_list                → returns items under "data"
    @JsonKey(name: 'community_data') @Default([]) List<CommunityData> communityData,
    @Default([]) List<CommunityData> data,
  }) = _CommunityResponse;

  factory CommunityResponse.fromJson(Map<String, dynamic> json) =>
      _$CommunityResponseFromJson(json);
}

// ---------------------------------------------------------------------------
// CommunityData
// ---------------------------------------------------------------------------
//
// The join / cancel APIs return a PARTIAL object:
//   {community_id, is_community_join, join_count}   ← no title/description/image
//
// The list API returns the FULL object:
//   {id, title, description, image, is_active, join_count, is_community_join}
//
// Every field must use _strFromJson / _intFromJson so null never throws.
// ---------------------------------------------------------------------------

@freezed
class CommunityData with _$CommunityData {
  const factory CommunityData({
    // list API → "id" | join/cancel API → "community_id" (ignored; falls back to '')
    @JsonKey(name: 'id', fromJson: _strFromJson) @Default('') String id,

    // Only present in list response — safe default '' for join/cancel response
    @JsonKey(fromJson: _strFromJson) @Default('') String title,
    @JsonKey(fromJson: _strFromJson) @Default('') String description,
    @JsonKey(fromJson: _strFromJson) @Default('') String image,

    // ⚠️  Explicit name required — fixes field_rename:none projects where
    //     generated code would look for "joinCount" / "isCommunityJoin"
    //     instead of "join_count" / "is_community_join"
    @JsonKey(name: 'join_count',        fromJson: _intFromJson) @Default(0) int joinCount,
    @JsonKey(name: 'is_community_join', fromJson: _intFromJson) @Default(0) int isCommunityJoin,
    @JsonKey(name: 'is_active',         fromJson: _strFromJson) @Default('') String isActive,
  }) = _CommunityData;

  factory CommunityData.fromJson(Map<String, dynamic> json) =>
      _$CommunityDataFromJson(json);
}

// ---------------------------------------------------------------------------
// SubCommunityResponse
// ---------------------------------------------------------------------------

@freezed
class SubCommunityResponse with _$SubCommunityResponse {
  const factory SubCommunityResponse({
    required int code,
    required String status,
    required String message,
    @Default([]) List<SubCommunityData> data,
  }) = _SubCommunityResponse;

  factory SubCommunityResponse.fromJson(Map<String, dynamic> json) =>
      _$SubCommunityResponseFromJson(json);
}

@freezed
class SubCommunityData with _$SubCommunityData {
  const factory SubCommunityData({
    @JsonKey(name: 'id',           fromJson: _strFromJson) @Default('') String id,
    @JsonKey(fromJson: _strFromJson) @Default('') String image,
    @JsonKey(name: 'community_id', fromJson: _strFromJson) @Default('') String communityId,
    @JsonKey(fromJson: _strFromJson) @Default('') String title,
    @JsonKey(fromJson: _strFromJson) @Default('') String description,
    @JsonKey(name: 'is_active',    fromJson: _strFromJson) @Default('') String isActive,
  }) = _SubCommunityData;

  factory SubCommunityData.fromJson(Map<String, dynamic> json) =>
      _$SubCommunityDataFromJson(json);
}

// ---------------------------------------------------------------------------
// QuestionResponse
// ---------------------------------------------------------------------------

@freezed
class QuestionResponse with _$QuestionResponse {
  const factory QuestionResponse({
    required int code,
    required String status,
    required String message,
    @Default([]) List<QuestionData> data,
  }) = _QuestionResponse;

  factory QuestionResponse.fromJson(Map<String, dynamic> json) =>
      _$QuestionResponseFromJson(json);
}

@freezed
class QuestionData with _$QuestionData {
  const factory QuestionData({
    @JsonKey(name: 'id',                   fromJson: _strFromJson) @Default('') String id,
    @JsonKey(name: 'community_id',         fromJson: _strFromJson) @Default('') String communityId,
    @JsonKey(name: 'sub_community_id',     fromJson: _strFromJson) @Default('') String subCommunityId,
    @JsonKey(name: 'sub_community_image',  fromJson: _strFromJson) @Default('') String subCommunityImage,
    @JsonKey(fromJson: _strFromJson) @Default('') String question,
    @JsonKey(fromJson: _strFromJson) @Default('') String description,
    @JsonKey(name: 'answer_count', fromJson: _intFromJson) @Default(0) int answerCount,
    @JsonKey(name: 'like_count',   fromJson: _intFromJson) @Default(0) int likeCount,
    @JsonKey(name: 'is_like',      fromJson: _strFromJson) @Default('0') String isLike,
    @JsonKey(name: 'last_answer',  fromJson: _strFromJson) @Default('') String lastAnswer,
    @JsonKey(name: 'user_id',      fromJson: _strFromJson) @Default('') String userId,
    @JsonKey(name: 'user_name',    fromJson: _strFromJson) @Default('') String userName,
    @JsonKey(name: 'user_image',   fromJson: _strFromJson) @Default('') String userImage,
    @JsonKey(fromJson: _strFromJson) @Default('') String designation,
    @JsonKey(name: 'question_added_time', fromJson: _strFromJson) @Default('') String questionAddedTime,
  }) = _QuestionData;

  factory QuestionData.fromJson(Map<String, dynamic> json) =>
      _$QuestionDataFromJson(json);
}

// ---------------------------------------------------------------------------
// AnswerResponse
// ---------------------------------------------------------------------------

@freezed
class AnswerResponse with _$AnswerResponse {
  const factory AnswerResponse({
    required int code,
    required String status,
    required String message,
    @Default([]) List<AnswerData> data,
  }) = _AnswerResponse;

  factory AnswerResponse.fromJson(Map<String, dynamic> json) =>
      _$AnswerResponseFromJson(json);
}

@freezed
class AnswerData with _$AnswerData {
  const factory AnswerData({
    @JsonKey(name: 'id',               fromJson: _strFromJson) @Default('') String id,
    @JsonKey(name: 'question_id',      fromJson: _strFromJson) @Default('') String questionId,
    @JsonKey(name: 'community_id',     fromJson: _strFromJson) @Default('') String communityId,
    @JsonKey(name: 'sub_community_id', fromJson: _strFromJson) @Default('') String subCommunityId,
    @JsonKey(fromJson: _strFromJson) @Default('') String content,
    @JsonKey(fromJson: _strFromJson) @Default('') String designation,
    @JsonKey(name: 'answer_added_time', fromJson: _strFromJson) @Default('') String answerAddedTime,
    @JsonKey(name: 'comment_count',     fromJson: _strFromJson) @Default('0') String commentCount,
    @JsonKey(name: 'user_id',  fromJson: _strFromJson) @Default('') String userId,
    @JsonKey(name: 'user_name', fromJson: _strFromJson) @Default('') String userName,
    @JsonKey(name: 'user_image', fromJson: _strFromJson) @Default('') String userImage,
    @Default(false) bool isExpanded,
  }) = _AnswerData;

  factory AnswerData.fromJson(Map<String, dynamic> json) =>
      _$AnswerDataFromJson(json);
}

// ---------------------------------------------------------------------------
// QCommentResponse
// ---------------------------------------------------------------------------

@freezed
class QCommentResponse with _$QCommentResponse {
  const factory QCommentResponse({
    required int code,
    required String status,
    required String message,
    @Default([]) List<QComment> data,
  }) = _QCommentResponse;

  factory QCommentResponse.fromJson(Map<String, dynamic> json) =>
      _$QCommentResponseFromJson(json);
}

@freezed
class QComment with _$QComment {
  const factory QComment({
    @JsonKey(name: 'id',               fromJson: _strFromJson) @Default('') String id,
    @JsonKey(name: 'question_id',      fromJson: _strFromJson) @Default('') String questionId,
    @JsonKey(name: 'answer_id',        fromJson: _strFromJson) @Default('') String answerId,
    @JsonKey(name: 'community_id',     fromJson: _strFromJson) @Default('') String communityId,
    @JsonKey(name: 'sub_community_id', fromJson: _strFromJson) @Default('') String subCommunityId,
    @JsonKey(fromJson: _strFromJson) @Default('') String question,
    @JsonKey(fromJson: _strFromJson) @Default('') String answer,
    @JsonKey(fromJson: _strFromJson) @Default('') String content,
    @JsonKey(name: 'like_count',   fromJson: _strFromJson) @Default('0') String likeCount,
    @JsonKey(name: 'reply_count',  fromJson: _strFromJson) @Default('0') String replyCount,
    @JsonKey(name: 'comment_time', fromJson: _strFromJson) @Default('') String commentTime,
    @JsonKey(name: 'is_like') @Default(false) bool isLike,
    @JsonKey(name: 'user_id',      fromJson: _strFromJson) @Default('') String userId,
    @JsonKey(name: 'user_name',    fromJson: _strFromJson) @Default('') String userName,
    @JsonKey(name: 'user_image',   fromJson: _strFromJson) @Default('') String userImage,
    @JsonKey(name: 'profile_image', fromJson: _strFromJson) @Default('') String profileImage,
    @JsonKey(name: 'created_at',   fromJson: _strFromJson) @Default('') String createdAt,
    @Default([]) List<QCommentReply> replies,
  }) = _QComment;

  factory QComment.fromJson(Map<String, dynamic> json) =>
      _$QCommentFromJson(json);
}

@freezed
class QCommentReply with _$QCommentReply {
  const factory QCommentReply({
    @JsonKey(name: 'id',        fromJson: _strFromJson) @Default('') String id,
    @JsonKey(name: 'parent_id', fromJson: _strFromJson) @Default('') String parentId,
    @JsonKey(fromJson: _strFromJson) @Default('') String content,
    @JsonKey(name: 'reply_time', fromJson: _strFromJson) @Default('') String replyTime,
    @JsonKey(name: 'user_id',   fromJson: _strFromJson) @Default('') String userId,
    @JsonKey(name: 'user_name', fromJson: _strFromJson) @Default('') String userName,
    @JsonKey(name: 'user_image', fromJson: _strFromJson) @Default('') String userImage,
    @JsonKey(name: 'created_at', fromJson: _strFromJson) @Default('') String createdAt,
  }) = _QCommentReply;

  factory QCommentReply.fromJson(Map<String, dynamic> json) =>
      _$QCommentReplyFromJson(json);
}