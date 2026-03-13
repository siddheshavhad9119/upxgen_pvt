// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'challenge_flow_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChallengePostedByImpl _$$ChallengePostedByImplFromJson(
  Map<String, dynamic> json,
) => _$ChallengePostedByImpl(
  userId: json['user_id'] as String?,
  name: json['name'] as String?,
  email: json['email'] as String?,
  mobile: json['mobile'] as String?,
  image: json['image'] as String?,
  averageRating: json['average_rating'] as String?,
);

Map<String, dynamic> _$$ChallengePostedByImplToJson(
  _$ChallengePostedByImpl instance,
) => <String, dynamic>{
  'user_id': instance.userId,
  'name': instance.name,
  'email': instance.email,
  'mobile': instance.mobile,
  'image': instance.image,
  'average_rating': instance.averageRating,
};

_$ChallengeFileDocumentImpl _$$ChallengeFileDocumentImplFromJson(
  Map<String, dynamic> json,
) => _$ChallengeFileDocumentImpl(
  documentId: json['document_id'] as String?,
  fileName: json['file_name'] as String?,
  fileUrl: json['file_url'] as String?,
);

Map<String, dynamic> _$$ChallengeFileDocumentImplToJson(
  _$ChallengeFileDocumentImpl instance,
) => <String, dynamic>{
  'document_id': instance.documentId,
  'file_name': instance.fileName,
  'file_url': instance.fileUrl,
};

_$ChallengeApplicantDocumentImpl _$$ChallengeApplicantDocumentImplFromJson(
  Map<String, dynamic> json,
) => _$ChallengeApplicantDocumentImpl(
  docId: json['document_id'] as String?,
  fileName: json['file_name'] as String?,
  fileUrl: json['file_url'] as String?,
);

Map<String, dynamic> _$$ChallengeApplicantDocumentImplToJson(
  _$ChallengeApplicantDocumentImpl instance,
) => <String, dynamic>{
  'document_id': instance.docId,
  'file_name': instance.fileName,
  'file_url': instance.fileUrl,
};

_$AppliedResponseImpl _$$AppliedResponseImplFromJson(
  Map<String, dynamic> json,
) => _$AppliedResponseImpl(
  code: (json['code'] as num?)?.toInt(),
  status: json['status'] as String?,
  message: json['message'] as String?,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => AppliedData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$AppliedResponseImplToJson(
  _$AppliedResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$AppliedDataImpl _$$AppliedDataImplFromJson(
  Map<String, dynamic> json,
) => _$AppliedDataImpl(
  challengeId: json['challenge_id'] as String?,
  challengeUserId: json['challenge_user_id'] as String?,
  challengeUserImage: json['challenge_user_image'] as String?,
  challengeUserName: json['challenge_user_name'] as String?,
  challengeType: json['challenge_type'] as String?,
  challengeTypeId: json['challenge_type_id'] as String?,
  challengeTitle: json['challenge_title'] as String?,
  proposedProblemStatement: json['proposed_problem_statement'] as String?,
  proposedProblemDescription: json['proposed_problem_description'] as String?,
  reward: json['reward'] as String?,
  startDate: json['start_date'] as String?,
  endDate: json['end_date'] as String?,
  applyDate: json['apply_date'] as String?,
  editStatus: json['edit_status'] as bool?,
  appliedStatus: json['applied_status'] as String?,
  documents:
      (json['documents'] as List<dynamic>?)
          ?.map(
            (e) => ChallengeFileDocument.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  challengeDocuments:
      (json['challenge_documents'] as List<dynamic>?)
          ?.map(
            (e) => ChallengeFileDocument.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  appliedUsers:
      (json['applied_users'] as List<dynamic>?)
          ?.map((e) => AppliedUser.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  postedBy:
      (json['posted_by'] as List<dynamic>?)
          ?.map((e) => ChallengePostedBy.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$AppliedDataImplToJson(_$AppliedDataImpl instance) =>
    <String, dynamic>{
      'challenge_id': instance.challengeId,
      'challenge_user_id': instance.challengeUserId,
      'challenge_user_image': instance.challengeUserImage,
      'challenge_user_name': instance.challengeUserName,
      'challenge_type': instance.challengeType,
      'challenge_type_id': instance.challengeTypeId,
      'challenge_title': instance.challengeTitle,
      'proposed_problem_statement': instance.proposedProblemStatement,
      'proposed_problem_description': instance.proposedProblemDescription,
      'reward': instance.reward,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'apply_date': instance.applyDate,
      'edit_status': instance.editStatus,
      'applied_status': instance.appliedStatus,
      'documents': instance.documents,
      'challenge_documents': instance.challengeDocuments,
      'applied_users': instance.appliedUsers,
      'posted_by': instance.postedBy,
    };

_$AppliedUserImpl _$$AppliedUserImplFromJson(
  Map<String, dynamic> json,
) => _$AppliedUserImpl(
  applyId: json['apply_id'] as String?,
  applicantUserId: json['applicant_user_id'] as String?,
  challengeId: json['challenge_id'] as String?,
  userId: json['user_id'] as String?,
  userName: json['user_name'] as String?,
  userEmail: json['user_email'] as String?,
  userMobile: json['user_mobile'] as String?,
  acceptedDate: json['accepted_date'] as String?,
  applicantName: json['applicant_name'] as String?,
  applicantEmail: json['applicant_email'] as String?,
  designation: json['designation'] as String?,
  applicantMobile: json['applicant_mobile'] as String?,
  userImage: json['user_image'] as String?,
  applyDate: json['apply_date'] as String?,
  proposedProblemSolution: json['proposed_problem_solution'] as String?,
  proposedProblemDescription: json['proposed_problem_description'] as String?,
  appliedStatus: json['applied_status'] as String?,
  applicantDocuments:
      (json['applicant_documents'] as List<dynamic>?)
          ?.map(
            (e) =>
                ChallengeApplicantDocument.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
);

Map<String, dynamic> _$$AppliedUserImplToJson(_$AppliedUserImpl instance) =>
    <String, dynamic>{
      'apply_id': instance.applyId,
      'applicant_user_id': instance.applicantUserId,
      'challenge_id': instance.challengeId,
      'user_id': instance.userId,
      'user_name': instance.userName,
      'user_email': instance.userEmail,
      'user_mobile': instance.userMobile,
      'accepted_date': instance.acceptedDate,
      'applicant_name': instance.applicantName,
      'applicant_email': instance.applicantEmail,
      'designation': instance.designation,
      'applicant_mobile': instance.applicantMobile,
      'user_image': instance.userImage,
      'apply_date': instance.applyDate,
      'proposed_problem_solution': instance.proposedProblemSolution,
      'proposed_problem_description': instance.proposedProblemDescription,
      'applied_status': instance.appliedStatus,
      'applicant_documents': instance.applicantDocuments,
    };

_$ApplicantResponseImpl _$$ApplicantResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ApplicantResponseImpl(
  code: (json['code'] as num?)?.toInt(),
  status: json['status'] as String?,
  message: json['message'] as String?,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => ApplicantData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ApplicantResponseImplToJson(
  _$ApplicantResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$ApplicantDataImpl _$$ApplicantDataImplFromJson(
  Map<String, dynamic> json,
) => _$ApplicantDataImpl(
  applyId: json['apply_id'] as String?,
  challengeId: json['challenge_id'] as String?,
  applicantUserId: json['applicant_user_id'] as String?,
  applicantName: json['applicant_name'] as String?,
  averageRating: json['average_rating'] as String?,
  applicantEmail: json['applicant_email'] as String?,
  applicantMobile: json['applicant_mobile'] as String?,
  userImage: json['user_image'] as String?,
  applicantProfileImage: json['applicant_profile_image'] as String?,
  applyDate: json['apply_date'] as String?,
  proposedProblemSolution: json['proposed_problem_solution'] as String?,
  proposedProblemDescription: json['proposed_problem_description'] as String?,
  appliedStatus: json['applied_status'] as String?,
  applicantDocuments:
      (json['applicant_documents'] as List<dynamic>?)
          ?.map(
            (e) =>
                ChallengeApplicantDocument.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ApplicantDataImplToJson(_$ApplicantDataImpl instance) =>
    <String, dynamic>{
      'apply_id': instance.applyId,
      'challenge_id': instance.challengeId,
      'applicant_user_id': instance.applicantUserId,
      'applicant_name': instance.applicantName,
      'average_rating': instance.averageRating,
      'applicant_email': instance.applicantEmail,
      'applicant_mobile': instance.applicantMobile,
      'user_image': instance.userImage,
      'applicant_profile_image': instance.applicantProfileImage,
      'apply_date': instance.applyDate,
      'proposed_problem_solution': instance.proposedProblemSolution,
      'proposed_problem_description': instance.proposedProblemDescription,
      'applied_status': instance.appliedStatus,
      'applicant_documents': instance.applicantDocuments,
    };

_$OngoingChallengeResponseImpl _$$OngoingChallengeResponseImplFromJson(
  Map<String, dynamic> json,
) => _$OngoingChallengeResponseImpl(
  code: (json['code'] as num?)?.toInt(),
  status: json['status'] as String?,
  message: json['message'] as String?,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => OngoingChallengeData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$OngoingChallengeResponseImplToJson(
  _$OngoingChallengeResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$OngoingChallengeDataImpl _$$OngoingChallengeDataImplFromJson(
  Map<String, dynamic> json,
) => _$OngoingChallengeDataImpl(
  challengeId: json['challenge_id'] as String?,
  challengeUserId: json['challenge_user_id'] as String?,
  challengeUserName: json['challenge_user_name'] as String?,
  challengeUserEmail: json['challenge_user_email'] as String?,
  challengeUserMobile: json['challenge_user_mobile'] as String?,
  challengeUserImage: json['challenge_user_image'] as String?,
  challengeType: json['challenge_type'] as String?,
  challengeTitle: json['challenge_title'] as String?,
  proposedProblemStatement: json['proposed_problem_statement'] as String?,
  proposedProblemDescription: json['proposed_problem_description'] as String?,
  reward: json['reward'] as String?,
  startDate: json['start_date'] as String?,
  endDate: json['end_date'] as String?,
  challengeDocuments:
      (json['challenge_documents'] as List<dynamic>?)
          ?.map(
            (e) => ChallengeFileDocument.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  applicantApplyInfo:
      (json['applicant_apply_info'] as List<dynamic>?)
          ?.map((e) => ApplicantApplyInfo.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  postedBy:
      (json['posted_by'] as List<dynamic>?)
          ?.map((e) => ChallengePostedBy.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$OngoingChallengeDataImplToJson(
  _$OngoingChallengeDataImpl instance,
) => <String, dynamic>{
  'challenge_id': instance.challengeId,
  'challenge_user_id': instance.challengeUserId,
  'challenge_user_name': instance.challengeUserName,
  'challenge_user_email': instance.challengeUserEmail,
  'challenge_user_mobile': instance.challengeUserMobile,
  'challenge_user_image': instance.challengeUserImage,
  'challenge_type': instance.challengeType,
  'challenge_title': instance.challengeTitle,
  'proposed_problem_statement': instance.proposedProblemStatement,
  'proposed_problem_description': instance.proposedProblemDescription,
  'reward': instance.reward,
  'start_date': instance.startDate,
  'end_date': instance.endDate,
  'challenge_documents': instance.challengeDocuments,
  'applicant_apply_info': instance.applicantApplyInfo,
  'posted_by': instance.postedBy,
};

_$ApplicantApplyInfoImpl _$$ApplicantApplyInfoImplFromJson(
  Map<String, dynamic> json,
) => _$ApplicantApplyInfoImpl(
  applyId: json['apply_id'] as String?,
  challengeId: json['challenge_id'] as String?,
  applicantUserId: json['applicant_user_id'] as String?,
  applicantName: json['applicant_name'] as String?,
  applicantEmail: json['applicant_email'] as String?,
  applicantMobile: json['applicant_mobile'] as String?,
  applicantProfileImage: json['applicant_profile_image'] as String?,
  applyDate: json['apply_date'] as String?,
  proposedProblemSolution: json['proposed_problem_solution'] as String?,
  proposedProblemDescription: json['proposed_problem_description'] as String?,
  appliedStatus: json['applied_status'] as String?,
  designation: json['designation'] as String?,
  applicantDocuments:
      (json['applicant_documents'] as List<dynamic>?)
          ?.map(
            (e) =>
                ChallengeApplicantDocument.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ApplicantApplyInfoImplToJson(
  _$ApplicantApplyInfoImpl instance,
) => <String, dynamic>{
  'apply_id': instance.applyId,
  'challenge_id': instance.challengeId,
  'applicant_user_id': instance.applicantUserId,
  'applicant_name': instance.applicantName,
  'applicant_email': instance.applicantEmail,
  'applicant_mobile': instance.applicantMobile,
  'applicant_profile_image': instance.applicantProfileImage,
  'apply_date': instance.applyDate,
  'proposed_problem_solution': instance.proposedProblemSolution,
  'proposed_problem_description': instance.proposedProblemDescription,
  'applied_status': instance.appliedStatus,
  'designation': instance.designation,
  'applicant_documents': instance.applicantDocuments,
};

_$ClosedChallengeResponseImpl _$$ClosedChallengeResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ClosedChallengeResponseImpl(
  code: (json['code'] as num?)?.toInt(),
  status: json['status'] as String?,
  message: json['message'] as String?,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => ClosedChallengeData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ClosedChallengeResponseImplToJson(
  _$ClosedChallengeResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$ClosedChallengeDataImpl _$$ClosedChallengeDataImplFromJson(
  Map<String, dynamic> json,
) => _$ClosedChallengeDataImpl(
  challengeId: json['challenge_id'] as String?,
  challengeUserId: json['challenge_user_id'] as String?,
  challengeUserName: json['challenge_user_name'] as String?,
  challengeType: json['challenge_type'] as String?,
  challengeTitle: json['challenge_title'] as String?,
  userImage: json['user_image'] as String?,
  proposedProblemStatement: json['proposed_problem_statement'] as String?,
  proposedProblemDescription: json['proposed_problem_description'] as String?,
  reward: json['reward'] as String?,
  startDate: json['start_date'] as String?,
  endDate: json['end_date'] as String?,
  closeDate: json['close_date'] as String?,
  challengeRating: json['challenge_rating'] as String?,
  challengeComment: json['challenge_comment'] as String?,
  challengeDocuments:
      (json['challenge_documents'] as List<dynamic>?)
          ?.map(
            (e) => ChallengeFileDocument.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  appliedUsers:
      (json['applied_users'] as List<dynamic>?)
          ?.map((e) => ClosedAppliedUser.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ClosedChallengeDataImplToJson(
  _$ClosedChallengeDataImpl instance,
) => <String, dynamic>{
  'challenge_id': instance.challengeId,
  'challenge_user_id': instance.challengeUserId,
  'challenge_user_name': instance.challengeUserName,
  'challenge_type': instance.challengeType,
  'challenge_title': instance.challengeTitle,
  'user_image': instance.userImage,
  'proposed_problem_statement': instance.proposedProblemStatement,
  'proposed_problem_description': instance.proposedProblemDescription,
  'reward': instance.reward,
  'start_date': instance.startDate,
  'end_date': instance.endDate,
  'close_date': instance.closeDate,
  'challenge_rating': instance.challengeRating,
  'challenge_comment': instance.challengeComment,
  'challenge_documents': instance.challengeDocuments,
  'applied_users': instance.appliedUsers,
};

_$ClosedAppliedUserImpl _$$ClosedAppliedUserImplFromJson(
  Map<String, dynamic> json,
) => _$ClosedAppliedUserImpl(
  applyId: json['apply_id'] as String?,
  challengeId: json['challenge_id'] as String?,
  applicantUserId: json['applicant_user_id'] as String?,
  applicantName: json['applicant_name'] as String?,
  applicantEmail: json['applicant_email'] as String?,
  applicantMobile: json['applicant_mobile'] as String?,
  userImage: json['user_image'] as String?,
  applyDate: json['apply_date'] as String?,
  proposedProblemSolution: json['proposed_problem_solution'] as String?,
  proposedProblemDescription: json['proposed_problem_description'] as String?,
  appliedStatus: json['applied_status'] as String?,
  applicantRating: json['applicant_rating'] as String?,
  applicantComment: json['applicant_comment'] as String?,
  applicantDocuments:
      (json['applicant_documents'] as List<dynamic>?)
          ?.map(
            (e) =>
                ChallengeApplicantDocument.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ClosedAppliedUserImplToJson(
  _$ClosedAppliedUserImpl instance,
) => <String, dynamic>{
  'apply_id': instance.applyId,
  'challenge_id': instance.challengeId,
  'applicant_user_id': instance.applicantUserId,
  'applicant_name': instance.applicantName,
  'applicant_email': instance.applicantEmail,
  'applicant_mobile': instance.applicantMobile,
  'user_image': instance.userImage,
  'apply_date': instance.applyDate,
  'proposed_problem_solution': instance.proposedProblemSolution,
  'proposed_problem_description': instance.proposedProblemDescription,
  'applied_status': instance.appliedStatus,
  'applicant_rating': instance.applicantRating,
  'applicant_comment': instance.applicantComment,
  'applicant_documents': instance.applicantDocuments,
};
