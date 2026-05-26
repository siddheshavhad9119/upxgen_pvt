import 'package:freezed_annotation/freezed_annotation.dart';

part 'challenge_list_models.freezed.dart';
part 'challenge_list_models.g.dart';

String? _parseSafeString(dynamic value) {
  if (value == null) return null;
  return value.toString();
}

// ---------------------------------------------------------------------------
// ChallengeListResponse
// ---------------------------------------------------------------------------

@freezed
class ChallengeListResponse with _$ChallengeListResponse {
  const factory ChallengeListResponse({
    int? code,
    String? status,
    String? message,
    @Default([]) List<ChallengeListData> data,
  }) = _ChallengeListResponse;

  factory ChallengeListResponse.fromJson(Map<String, dynamic> json) =>
      _$ChallengeListResponseFromJson(json);
}

@freezed
class ChallengeListData with _$ChallengeListData {
  const factory ChallengeListData({
    @JsonKey(name: 'type_id', fromJson: _parseSafeString) String? typeId,
    @JsonKey(name: 'type_name') String? typeName,
    String? image,
    @Default([]) List<ChallengeItem> challenges,
  }) = _ChallengeListData;

  factory ChallengeListData.fromJson(Map<String, dynamic> json) =>
      _$ChallengeListDataFromJson(json);
}

@freezed
class ChallengeItem with _$ChallengeItem {
  const factory ChallengeItem({
    @JsonKey(fromJson: _parseSafeString) String? id,
    @JsonKey(name: 'user_id', fromJson: _parseSafeString) String? userId,
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'average_rating', fromJson: _parseSafeString) String? averageRating,
    @JsonKey(name: 'challenge_type_id', fromJson: _parseSafeString) String? challengeTypeId,
    String? title,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @JsonKey(name: 'edit_status') bool? editStatus,
    @JsonKey(name: 'proposed_problem_statement') String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description') String? proposedProblemDescription,
    String? reward,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    String? duration,
    String? status,
    @JsonKey(name: 'applied_users_count', fromJson: _parseSafeString) String? appliedUsersCount,
    @JsonKey(name: 'live_status') String? liveStatus,
    @Default([]) List<ChallengeDocument> documents,
  }) = _ChallengeItem;

  factory ChallengeItem.fromJson(Map<String, dynamic> json) =>
      _$ChallengeItemFromJson(json);
}

@freezed
class ChallengeDocument with _$ChallengeDocument {
  const factory ChallengeDocument({
    @JsonKey(name: 'file_name') String? name,
    @JsonKey(name: 'file_url') String? url,
  }) = _ChallengeDocument;

  factory ChallengeDocument.fromJson(Map<String, dynamic> json) =>
      _$ChallengeDocumentFromJson(json);
}