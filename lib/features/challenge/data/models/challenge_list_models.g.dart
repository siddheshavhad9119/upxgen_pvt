// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'challenge_list_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChallengeListResponseImpl _$$ChallengeListResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ChallengeListResponseImpl(
  code: (json['code'] as num?)?.toInt(),
  status: json['status'] as String?,
  message: json['message'] as String?,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => ChallengeListData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ChallengeListResponseImplToJson(
  _$ChallengeListResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$ChallengeListDataImpl _$$ChallengeListDataImplFromJson(
  Map<String, dynamic> json,
) => _$ChallengeListDataImpl(
  typeId: _parseSafeString(json['type_id']),
  typeName: json['type_name'] as String?,
  image: json['image'] as String?,
  challenges:
      (json['challenges'] as List<dynamic>?)
          ?.map((e) => ChallengeItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ChallengeListDataImplToJson(
  _$ChallengeListDataImpl instance,
) => <String, dynamic>{
  'type_id': instance.typeId,
  'type_name': instance.typeName,
  'image': instance.image,
  'challenges': instance.challenges,
};

_$ChallengeItemImpl _$$ChallengeItemImplFromJson(
  Map<String, dynamic> json,
) => _$ChallengeItemImpl(
  id: _parseSafeString(json['id']),
  userId: _parseSafeString(json['user_id']),
  userName: json['user_name'] as String?,
  userImage: json['user_image'] as String?,
  averageRating: _parseSafeString(json['average_rating']),
  challengeTypeId: _parseSafeString(json['challenge_type_id']),
  title: json['title'] as String?,
  appliedStatus: json['applied_status'] as String?,
  editStatus: json['edit_status'] as bool?,
  proposedProblemStatement: json['proposed_problem_statement'] as String?,
  proposedProblemDescription: json['proposed_problem_description'] as String?,
  reward: json['reward'] as String?,
  startDate: json['start_date'] as String?,
  endDate: json['end_date'] as String?,
  duration: json['duration'] as String?,
  status: json['status'] as String?,
  appliedUsersCount: _parseSafeString(json['applied_users_count']),
  liveStatus: json['live_status'] as String?,
  documents:
      (json['documents'] as List<dynamic>?)
          ?.map((e) => ChallengeDocument.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ChallengeItemImplToJson(_$ChallengeItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'user_name': instance.userName,
      'user_image': instance.userImage,
      'average_rating': instance.averageRating,
      'challenge_type_id': instance.challengeTypeId,
      'title': instance.title,
      'applied_status': instance.appliedStatus,
      'edit_status': instance.editStatus,
      'proposed_problem_statement': instance.proposedProblemStatement,
      'proposed_problem_description': instance.proposedProblemDescription,
      'reward': instance.reward,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'duration': instance.duration,
      'status': instance.status,
      'applied_users_count': instance.appliedUsersCount,
      'live_status': instance.liveStatus,
      'documents': instance.documents,
    };

_$ChallengeDocumentImpl _$$ChallengeDocumentImplFromJson(
  Map<String, dynamic> json,
) => _$ChallengeDocumentImpl(
  name: json['file_name'] as String?,
  url: json['file_url'] as String?,
);

Map<String, dynamic> _$$ChallengeDocumentImplToJson(
  _$ChallengeDocumentImpl instance,
) => <String, dynamic>{'file_name': instance.name, 'file_url': instance.url};
