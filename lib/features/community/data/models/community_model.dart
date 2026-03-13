import 'package:freezed_annotation/freezed_annotation.dart';

part 'community_model.freezed.dart';
part 'community_model.g.dart';

// ---------------------------------------------------------------------------
// CommunityResponse
// ---------------------------------------------------------------------------

@freezed
class CommunityResponse with _$CommunityResponse {
  const factory CommunityResponse({
    required int code,
    required String status,
    required String message,
    @Default([]) List<CommunityData> communityData,
    @Default([]) List<CommunityData> data,
  }) = _CommunityResponse;

  factory CommunityResponse.fromJson(Map<String, dynamic> json) =>
      _$CommunityResponseFromJson(json);
}

@freezed
class CommunityData with _$CommunityData {
  const factory CommunityData({
    required String id,
    required String title,
    required String description,
    @Default(0) int joinCount,
    @Default(0) int isCommunityJoin,
    required String image,
    required String isActive,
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
    required String id,
    required String image,
    required String communityId,
    required String title,
    required String description,
    required String isActive,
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
    required String id,
    required String communityId,
    required String subCommunityId,
    required String subCommunityImage,
    required String question,
    required String description,
    @Default(0) int answerCount,
    @Default(0) int likeCount,
    @Default('0') String isLike,
    @Default('') String lastAnswer,
    required String userId,
    required String userName,
    required String userImage,
    required String designation,
    required String questionAddedTime,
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
    required String id,
    required String questionId,
    required String communityId,
    required String subCommunityId,
    required String content,
    required String designation,
    required String answerAddedTime,
    @Default('0') String commentCount,
    required String userId,
    required String userName,
    required String userImage,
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
    required String id,
    required String questionId,
    required String answerId,
    required String communityId,
    required String subCommunityId,
    required String question,
    required String answer,
    required String content,
    required String likeCount,
    required String replyCount,
    required String commentTime,
    required bool isLike,
    required String userId,
    required String userName,
    required String userImage,
    required String profileImage,
    required String createdAt,
    @Default([]) List<QCommentReply> replies,
  }) = _QComment;

  factory QComment.fromJson(Map<String, dynamic> json) =>
      _$QCommentFromJson(json);
}

@freezed
class QCommentReply with _$QCommentReply {
  const factory QCommentReply({
    required String id,
    required String parentId,
    required String content,
    required String replyTime,
    required String userId,
    required String userName,
    required String userImage,
    required String createdAt,
  }) = _QCommentReply;

  factory QCommentReply.fromJson(Map<String, dynamic> json) =>
      _$QCommentReplyFromJson(json);
}