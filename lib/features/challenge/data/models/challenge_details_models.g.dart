// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'challenge_details_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChallengeDetailsResponseImpl _$$ChallengeDetailsResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ChallengeDetailsResponseImpl(
  code: _parseSafeInt(json['code']),
  status: json['status'] as String?,
  message: json['message'] as String?,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => ChallengeDetailsData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ChallengeDetailsResponseImplToJson(
  _$ChallengeDetailsResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$ChallengeDetailsDataImpl _$$ChallengeDetailsDataImplFromJson(
  Map<String, dynamic> json,
) => _$ChallengeDetailsDataImpl(
  challengeId: _parseSafeString(json['challenge_id']),
  challengeType: json['challenge_type'] == null
      ? null
      : ChallengeType.fromJson(json['challenge_type'] as Map<String, dynamic>),
  title: json['title'] as String?,
  proposedProblemStatement: json['proposed_problem_statement'] as String?,
  proposedProblemDescription: json['proposed_problem_description'] as String?,
  reward: json['reward'] as String?,
  startDate: json['start_date'] as String?,
  endDate: json['end_date'] as String?,
  duration: json['duration'] as String?,
  status: json['status'] as String?,
  appliedStatus: json['applied_status'] as String?,
  documents:
      (json['documents'] as List<dynamic>?)
          ?.map(
            (e) => ChallengeDocumentDetail.fromJson(e as Map<String, dynamic>),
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
          ?.map((e) => PostedBy.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ChallengeDetailsDataImplToJson(
  _$ChallengeDetailsDataImpl instance,
) => <String, dynamic>{
  'challenge_id': instance.challengeId,
  'challenge_type': instance.challengeType,
  'title': instance.title,
  'proposed_problem_statement': instance.proposedProblemStatement,
  'proposed_problem_description': instance.proposedProblemDescription,
  'reward': instance.reward,
  'start_date': instance.startDate,
  'end_date': instance.endDate,
  'duration': instance.duration,
  'status': instance.status,
  'applied_status': instance.appliedStatus,
  'documents': instance.documents,
  'applied_users': instance.appliedUsers,
  'posted_by': instance.postedBy,
};

_$ChallengeTypeImpl _$$ChallengeTypeImplFromJson(Map<String, dynamic> json) =>
    _$ChallengeTypeImpl(
      id: _parseSafeInt(json['id']),
      name: json['name'] as String?,
      image: json['image'] as String?,
    );

Map<String, dynamic> _$$ChallengeTypeImplToJson(_$ChallengeTypeImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image': instance.image,
    };

_$ChallengeDocumentDetailImpl _$$ChallengeDocumentDetailImplFromJson(
  Map<String, dynamic> json,
) => _$ChallengeDocumentDetailImpl(
  documentId: _parseSafeString(json['document_id']),
  fileName: json['file_name'] as String?,
  fileUrl: json['file_url'] as String?,
);

Map<String, dynamic> _$$ChallengeDocumentDetailImplToJson(
  _$ChallengeDocumentDetailImpl instance,
) => <String, dynamic>{
  'document_id': instance.documentId,
  'file_name': instance.fileName,
  'file_url': instance.fileUrl,
};

_$AppliedUserImpl _$$AppliedUserImplFromJson(
  Map<String, dynamic> json,
) => _$AppliedUserImpl(
  applyId: _parseSafeString(json['apply_id']),
  applicantUserId: _parseSafeString(json['applicant_user_id']),
  challengeId: _parseSafeString(json['challenge_id']),
  userId: _parseSafeString(json['user_id']),
  userName: json['user_name'] as String?,
  userEmail: json['user_email'] as String?,
  designation: json['designation'] as String?,
  userMobile: _parseSafeString(json['user_mobile']),
  userImage: json['user_image'] as String?,
  applyDate: json['apply_date'] as String?,
  appliedStatus: json['applied_status'] as String?,
  acceptedDate: json['accepted_date'] as String?,
  proposedProblemSolution: json['proposed_problem_solution'] as String?,
  proposedProblemDescription: json['proposed_problem_description'] as String?,
  appliedDocuments:
      (json['applied_documents'] as List<dynamic>?)
          ?.map((e) => ApplicantDocument.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  applicantDocuments:
      (json['applicant_documents'] as List<dynamic>?)
          ?.map((e) => ApplicantDocument.fromJson(e as Map<String, dynamic>))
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
      'designation': instance.designation,
      'user_mobile': instance.userMobile,
      'user_image': instance.userImage,
      'apply_date': instance.applyDate,
      'applied_status': instance.appliedStatus,
      'accepted_date': instance.acceptedDate,
      'proposed_problem_solution': instance.proposedProblemSolution,
      'proposed_problem_description': instance.proposedProblemDescription,
      'applied_documents': instance.appliedDocuments,
      'applicant_documents': instance.applicantDocuments,
    };

_$PostedByImpl _$$PostedByImplFromJson(Map<String, dynamic> json) =>
    _$PostedByImpl(
      userId: _parseSafeString(json['user_id']),
      name: json['name'] as String?,
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      image: json['image'] as String?,
      averageRating: _parseSafeString(json['average_rating']),
    );

Map<String, dynamic> _$$PostedByImplToJson(_$PostedByImpl instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'name': instance.name,
      'email': instance.email,
      'mobile': instance.mobile,
      'image': instance.image,
      'average_rating': instance.averageRating,
    };

_$ApplicantResponseImpl _$$ApplicantResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ApplicantResponseImpl(
  code: _parseSafeInt(json['code']),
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
  applyId: _parseSafeString(json['apply_id']),
  challengeId: _parseSafeString(json['challenge_id']),
  applicantUserId: _parseSafeString(json['applicant_user_id']),
  applicantName: json['applicant_name'] as String?,
  averageRating: _parseSafeString(json['average_rating']),
  applicantEmail: json['applicant_email'] as String?,
  applicantMobile: _parseSafeString(json['applicant_mobile']),
  userImage: json['user_image'] as String?,
  applicantProfileImage: json['applicant_profile_image'] as String?,
  applyDate: json['apply_date'] as String?,
  proposedProblemSolution: json['proposed_problem_solution'] as String?,
  proposedProblemDescription: json['proposed_problem_description'] as String?,
  appliedStatus: json['applied_status'] as String?,
  applicantDocuments:
      (json['applicant_documents'] as List<dynamic>?)
          ?.map((e) => ApplicantDocument.fromJson(e as Map<String, dynamic>))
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

_$ApplicantDocumentImpl _$$ApplicantDocumentImplFromJson(
  Map<String, dynamic> json,
) => _$ApplicantDocumentImpl(
  docId: _parseSafeString(json['document_id']),
  fileName: json['file_name'] as String?,
  fileUrl: json['file_url'] as String?,
);

Map<String, dynamic> _$$ApplicantDocumentImplToJson(
  _$ApplicantDocumentImpl instance,
) => <String, dynamic>{
  'document_id': instance.docId,
  'file_name': instance.fileName,
  'file_url': instance.fileUrl,
};
