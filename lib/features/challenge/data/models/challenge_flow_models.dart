import 'package:freezed_annotation/freezed_annotation.dart';

part 'challenge_flow_models.freezed.dart';
part 'challenge_flow_models.g.dart';

// ---------------------------------------------------------------------------
// Shared nested models (used across Applied / Ongoing / Closed responses)
// ---------------------------------------------------------------------------

@freezed
class ChallengePostedBy with _$ChallengePostedBy {
  const factory ChallengePostedBy({
    @JsonKey(name: 'user_id') String? userId,
    String? name,
    String? email,
    String? mobile,
    String? image,
    @JsonKey(name: 'average_rating') String? averageRating,
  }) = _ChallengePostedBy;

  factory ChallengePostedBy.fromJson(Map<String, dynamic> json) =>
      _$ChallengePostedByFromJson(json);
}

@freezed
class ChallengeFileDocument with _$ChallengeFileDocument {
  const factory ChallengeFileDocument({
    @JsonKey(name: 'document_id') String? documentId,
    @JsonKey(name: 'file_name') String? fileName,
    @JsonKey(name: 'file_url') String? fileUrl,
  }) = _ChallengeFileDocument;

  factory ChallengeFileDocument.fromJson(Map<String, dynamic> json) =>
      _$ChallengeFileDocumentFromJson(json);
}

@freezed
class ChallengeApplicantDocument with _$ChallengeApplicantDocument {
  const factory ChallengeApplicantDocument({
    @JsonKey(name: 'document_id') String? docId,
    @JsonKey(name: 'file_name') String? fileName,
    @JsonKey(name: 'file_url') String? fileUrl,
  }) = _ChallengeApplicantDocument;

  factory ChallengeApplicantDocument.fromJson(Map<String, dynamic> json) =>
      _$ChallengeApplicantDocumentFromJson(json);
}

// ---------------------------------------------------------------------------
// AppliedResponse  –  employer posted list / details, employee applied list
// ---------------------------------------------------------------------------

@freezed
class AppliedResponse with _$AppliedResponse {
  const factory AppliedResponse({
    int? code,
    String? status,
    String? message,
    @Default([]) List<AppliedData> data,
  }) = _AppliedResponse;

  factory AppliedResponse.fromJson(Map<String, dynamic> json) =>
      _$AppliedResponseFromJson(json);
}

@freezed
class AppliedData with _$AppliedData {
  const factory AppliedData({
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'challenge_user_id') String? challengeUserId,
    @JsonKey(name: 'challenge_user_image') String? challengeUserImage,
    @JsonKey(name: 'challenge_user_name') String? challengeUserName,
    @JsonKey(name: 'challenge_type') String? challengeType,
    @JsonKey(name: 'challenge_type_id') String? challengeTypeId,
    @JsonKey(name: 'challenge_title') String? challengeTitle,
    @JsonKey(name: 'proposed_problem_statement') String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description') String? proposedProblemDescription,
    String? reward,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'edit_status') bool? editStatus,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @Default([]) List<ChallengeFileDocument> documents,
    @JsonKey(name: 'challenge_documents') @Default([]) List<ChallengeFileDocument> challengeDocuments,
    @JsonKey(name: 'applied_users') @Default([]) List<AppliedUser> appliedUsers,
    @JsonKey(name: 'posted_by') @Default([]) List<ChallengePostedBy> postedBy,
  }) = _AppliedData;

  factory AppliedData.fromJson(Map<String, dynamic> json) =>
      _$AppliedDataFromJson(json);
}

@freezed
class AppliedUser with _$AppliedUser {
  const factory AppliedUser({
    @JsonKey(name: 'apply_id') String? applyId,
    @JsonKey(name: 'applicant_user_id') String? applicantUserId,
    @JsonKey(name: 'challenge_id') String? challengeId,
    // fields from posted package AppliedUsers
    @JsonKey(name: 'user_id') String? userId,
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'user_email') String? userEmail,
    @JsonKey(name: 'user_mobile') String? userMobile,
    @JsonKey(name: 'accepted_date') String? acceptedDate,
    // fields from both packages
    @JsonKey(name: 'applicant_name') String? applicantName,
    @JsonKey(name: 'applicant_email') String? applicantEmail,
    String? designation,
    @JsonKey(name: 'applicant_mobile') String? applicantMobile,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'proposed_problem_solution') String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description') String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @JsonKey(name: 'applicant_documents') @Default([]) List<ChallengeApplicantDocument> applicantDocuments,
  }) = _AppliedUser;

  factory AppliedUser.fromJson(Map<String, dynamic> json) =>
      _$AppliedUserFromJson(json);
}

// ---------------------------------------------------------------------------
// ApplicantResponse  –  applicant details (both employer & employee side)
// ---------------------------------------------------------------------------

@freezed
class ApplicantResponse with _$ApplicantResponse {
  const factory ApplicantResponse({
    int? code,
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
    @JsonKey(name: 'apply_id') String? applyId,
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'applicant_user_id') String? applicantUserId,
    @JsonKey(name: 'applicant_name') String? applicantName,
    @JsonKey(name: 'average_rating') String? averageRating,
    @JsonKey(name: 'applicant_email') String? applicantEmail,
    @JsonKey(name: 'applicant_mobile') String? applicantMobile,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'applicant_profile_image') String? applicantProfileImage,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'proposed_problem_solution') String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description') String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @JsonKey(name: 'applicant_documents') @Default([]) List<ChallengeApplicantDocument> applicantDocuments,
  }) = _ApplicantData;

  factory ApplicantData.fromJson(Map<String, dynamic> json) =>
      _$ApplicantDataFromJson(json);
}

// ---------------------------------------------------------------------------
// OngoingChallengeResponse  –  ongoing list/details for both sides
// ---------------------------------------------------------------------------

@freezed
class OngoingChallengeResponse with _$OngoingChallengeResponse {
  const factory OngoingChallengeResponse({
    int? code,
    String? status,
    String? message,
    @Default([]) List<OngoingChallengeData> data,
  }) = _OngoingChallengeResponse;

  factory OngoingChallengeResponse.fromJson(Map<String, dynamic> json) =>
      _$OngoingChallengeResponseFromJson(json);
}

@freezed
class OngoingChallengeData with _$OngoingChallengeData {
  const factory OngoingChallengeData({
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'challenge_user_id') String? challengeUserId,
    @JsonKey(name: 'challenge_user_name') String? challengeUserName,
    @JsonKey(name: 'challenge_user_email') String? challengeUserEmail,
    @JsonKey(name: 'challenge_user_mobile') String? challengeUserMobile,
    @JsonKey(name: 'challenge_user_image') String? challengeUserImage,
    @JsonKey(name: 'challenge_type') String? challengeType,
    @JsonKey(name: 'challenge_title') String? challengeTitle,
    @JsonKey(name: 'proposed_problem_statement') String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description') String? proposedProblemDescription,
    String? reward,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'challenge_documents') @Default([]) List<ChallengeFileDocument> challengeDocuments,
    @JsonKey(name: 'applicant_apply_info') @Default([]) List<ApplicantApplyInfo> applicantApplyInfo,
    @JsonKey(name: 'posted_by') @Default([]) List<ChallengePostedBy> postedBy,
  }) = _OngoingChallengeData;

  factory OngoingChallengeData.fromJson(Map<String, dynamic> json) =>
      _$OngoingChallengeDataFromJson(json);
}

@freezed
class ApplicantApplyInfo with _$ApplicantApplyInfo {
  const factory ApplicantApplyInfo({
    @JsonKey(name: 'apply_id') String? applyId,
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'applicant_user_id') String? applicantUserId,
    @JsonKey(name: 'applicant_name') String? applicantName,
    @JsonKey(name: 'applicant_email') String? applicantEmail,
    @JsonKey(name: 'applicant_mobile') String? applicantMobile,
    @JsonKey(name: 'applicant_profile_image') String? applicantProfileImage,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'proposed_problem_solution') String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description') String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    String? designation,
    @JsonKey(name: 'applicant_documents') @Default([]) List<ChallengeApplicantDocument> applicantDocuments,
  }) = _ApplicantApplyInfo;

  factory ApplicantApplyInfo.fromJson(Map<String, dynamic> json) =>
      _$ApplicantApplyInfoFromJson(json);
}

// ---------------------------------------------------------------------------
// ClosedChallengeResponse
// ---------------------------------------------------------------------------

@freezed
class ClosedChallengeResponse with _$ClosedChallengeResponse {
  const factory ClosedChallengeResponse({
    int? code,
    String? status,
    String? message,
    @Default([]) List<ClosedChallengeData> data,
  }) = _ClosedChallengeResponse;

  factory ClosedChallengeResponse.fromJson(Map<String, dynamic> json) =>
      _$ClosedChallengeResponseFromJson(json);
}

@freezed
class ClosedChallengeData with _$ClosedChallengeData {
  const factory ClosedChallengeData({
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'challenge_user_id') String? challengeUserId,
    @JsonKey(name: 'challenge_user_name') String? challengeUserName,
    @JsonKey(name: 'challenge_type') String? challengeType,
    @JsonKey(name: 'challenge_title') String? challengeTitle,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'proposed_problem_statement') String? proposedProblemStatement,
    @JsonKey(name: 'proposed_problem_description') String? proposedProblemDescription,
    String? reward,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'close_date') String? closeDate,
    @JsonKey(name: 'challenge_rating') String? challengeRating,
    @JsonKey(name: 'challenge_comment') String? challengeComment,
    @JsonKey(name: 'challenge_documents') @Default([]) List<ChallengeFileDocument> challengeDocuments,
    @JsonKey(name: 'applied_users') @Default([]) List<ClosedAppliedUser> appliedUsers,
  }) = _ClosedChallengeData;

  factory ClosedChallengeData.fromJson(Map<String, dynamic> json) =>
      _$ClosedChallengeDataFromJson(json);
}

@freezed
class ClosedAppliedUser with _$ClosedAppliedUser {
  const factory ClosedAppliedUser({
    @JsonKey(name: 'apply_id') String? applyId,
    @JsonKey(name: 'challenge_id') String? challengeId,
    @JsonKey(name: 'applicant_user_id') String? applicantUserId,
    @JsonKey(name: 'applicant_name') String? applicantName,
    @JsonKey(name: 'applicant_email') String? applicantEmail,
    @JsonKey(name: 'applicant_mobile') String? applicantMobile,
    @JsonKey(name: 'user_image') String? userImage,
    @JsonKey(name: 'apply_date') String? applyDate,
    @JsonKey(name: 'proposed_problem_solution') String? proposedProblemSolution,
    @JsonKey(name: 'proposed_problem_description') String? proposedProblemDescription,
    @JsonKey(name: 'applied_status') String? appliedStatus,
    @JsonKey(name: 'applicant_rating') String? applicantRating,
    @JsonKey(name: 'applicant_comment') String? applicantComment,
    @JsonKey(name: 'applicant_documents') @Default([]) List<ChallengeApplicantDocument> applicantDocuments,
  }) = _ClosedAppliedUser;

  factory ClosedAppliedUser.fromJson(Map<String, dynamic> json) =>
      _$ClosedAppliedUserFromJson(json);
}