import 'package:freezed_annotation/freezed_annotation.dart';

part 'challenge_details_models.freezed.dart';
part 'challenge_details_models.g.dart';

int? _parseSafeInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is double) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

String? _parseSafeString(dynamic value) {
  if (value == null) return null;
  return value.toString();
}

// ---------------------------------------------------------------------------
// ChallengeDetailsResponse
// ---------------------------------------------------------------------------

@freezed
class ChallengeDetailsResponse with _$ChallengeDetailsResponse {
  const factory ChallengeDetailsResponse({
    @JsonKey(fromJson: _parseSafeInt) int? code,
    String? status,
    String? message,
    @Default([]) List<ChallengeDetailsData> data,
  }) = _ChallengeDetailsResponse;

  factory ChallengeDetailsResponse.fromJson(Map<String, dynamic> json) =>
      _$ChallengeDetailsResponseFromJson(json);
}

@freezed
class ChallengeDetailsData with _$ChallengeDetailsData {
  const factory ChallengeDetailsData({
    @JsonKey(name: 'challenge_id', fromJson: _parseSafeString) String? challengeId,
    @JsonKey(name: 'challenge_type') ChallengeType? challengeType,
    String? title,
    @JsonKey(name: 'proposed_problem_statement') String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description') String? proposedProblemDescription,
    String? reward,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    String? duration,
    String? status,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @Default([]) List<ChallengeDocumentDetail> documents,
    @JsonKey(name: 'applied_users') @Default([]) List<AppliedUser> appliedUsers,
    @JsonKey(name: 'posted_by') @Default([]) List<PostedBy> postedBy,
  }) = _ChallengeDetailsData;

  factory ChallengeDetailsData.fromJson(Map<String, dynamic> json) =>
      _$ChallengeDetailsDataFromJson(json);
}

// ---------------------------------------------------------------------------
// Nested models
// ---------------------------------------------------------------------------

@freezed
class ChallengeType with _$ChallengeType {
  const factory ChallengeType({
    @JsonKey(fromJson: _parseSafeInt) int? id,
    String? name,
    String? image,
  }) = _ChallengeType;

  factory ChallengeType.fromJson(Map<String, dynamic> json) =>
      _$ChallengeTypeFromJson(json);
}

@freezed
class ChallengeDocumentDetail with _$ChallengeDocumentDetail {
  const factory ChallengeDocumentDetail({
    @JsonKey(name: 'document_id', fromJson: _parseSafeString) String? documentId,
    @JsonKey(name: 'file_name') String? fileName,
    @JsonKey(name: 'file_url') String? fileUrl,
  }) = _ChallengeDocumentDetail;

  factory ChallengeDocumentDetail.fromJson(Map<String, dynamic> json) =>
      _$ChallengeDocumentDetailFromJson(json);
}

@freezed
class AppliedUser with _$AppliedUser {
  const factory AppliedUser({
    @JsonKey(name: 'apply_id', fromJson: _parseSafeString) String? applyId,
    @JsonKey(name: 'applicant_user_id', fromJson: _parseSafeString) String? applicantUserId,
    @JsonKey(name: 'challenge_id', fromJson: _parseSafeString) String? challengeId,
    @JsonKey(name: 'user_id', fromJson: _parseSafeString) String? userId,
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'user_email') String? userEmail,
    String? designation,
    @JsonKey(name: 'user_mobile', fromJson: _parseSafeString) String? userMobile,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @JsonKey(name: 'accepted_date') String? acceptedDate,
    @JsonKey(name: 'proposed_problem_solution') String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description') String? proposedProblemDescription,
    @JsonKey(name: 'applied_documents') @Default([]) List<ApplicantDocument> appliedDocuments,
    @JsonKey(name: 'applicant_documents') @Default([]) List<ApplicantDocument> applicantDocuments,
  }) = _AppliedUser;

  factory AppliedUser.fromJson(Map<String, dynamic> json) =>
      _$AppliedUserFromJson(json);
}

@freezed
class PostedBy with _$PostedBy {
  const factory PostedBy({
    @JsonKey(name: 'user_id', fromJson: _parseSafeString) String? userId,
    String? name,
    String? email,
    String? mobile,
    String? image,
    @JsonKey(name: 'average_rating', fromJson: _parseSafeString) String? averageRating,
  }) = _PostedBy;

  factory PostedBy.fromJson(Map<String, dynamic> json) =>
      _$PostedByFromJson(json);
}

// ---------------------------------------------------------------------------
// ApplicantResponse
// ---------------------------------------------------------------------------

@freezed
class ApplicantResponse with _$ApplicantResponse {
  const factory ApplicantResponse({
    @JsonKey(fromJson: _parseSafeInt) int? code,
    String? status,
    String? message,
    @Default([]) List<ApplicantData> data,
  }) = _ApplicantResponse;

  factory ApplicantResponse.fromJson(Map<String, dynamic> json) =>
      _$ApplicantResponseFromJson(json);
}

@freezed
class ApplicantData with _$ApplicantData {
  const factory ApplicantData({
    @JsonKey(name: 'apply_id', fromJson: _parseSafeString) String? applyId,
    @JsonKey(name: 'challenge_id', fromJson: _parseSafeString) String? challengeId,
    @JsonKey(name: 'applicant_user_id', fromJson: _parseSafeString) String? applicantUserId,
    @JsonKey(name: 'applicant_name') String? applicantName,
    @JsonKey(name: 'average_rating', fromJson: _parseSafeString) String? averageRating,
    @JsonKey(name: 'applicant_email') String? applicantEmail,
    @JsonKey(name: 'applicant_mobile', fromJson: _parseSafeString) String? applicantMobile,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'applicant_profile_image') String? applicantProfileImage,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'proposed_problem_solution') String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description') String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @JsonKey(name: 'applicant_documents') @Default([]) List<ApplicantDocument> applicantDocuments,
  }) = _ApplicantData;

  factory ApplicantData.fromJson(Map<String, dynamic> json) =>
      _$ApplicantDataFromJson(json);
}

@freezed
class ApplicantDocument with _$ApplicantDocument {
  const factory ApplicantDocument({
    @JsonKey(name: 'document_id', fromJson: _parseSafeString) String? docId,
    @JsonKey(name: 'file_name') String? fileName,
    @JsonKey(name: 'file_url') String? fileUrl,
  }) = _ApplicantDocument;

  factory ApplicantDocument.fromJson(Map<String, dynamic> json) =>
      _$ApplicantDocumentFromJson(json);
}

// ---------------------------------------------------------------------------
// Local-only models  (never serialised to API)
// ---------------------------------------------------------------------------

/// Holds a picked file in app state before upload.
/// [fileId] is non-null for existing API documents, null for newly picked files.
class LocalChallengeDocument {
  final String? fileId;
  final String fileName;
  final String base64;
  final String mimeType;
  final bool isNew;

  const LocalChallengeDocument({
    required this.fileId,
    required this.fileName,
    required this.base64,
    required this.mimeType,
    required this.isNew,
  });

  LocalChallengeDocument copyWith({
    String? fileId,
    String? fileName,
    String? base64,
    String? mimeType,
    bool? isNew,
  }) {
    return LocalChallengeDocument(
      fileId: fileId ?? this.fileId,
      fileName: fileName ?? this.fileName,
      base64: base64 ?? this.base64,
      mimeType: mimeType ?? this.mimeType,
      isNew: isNew ?? this.isNew,
    );
  }
}