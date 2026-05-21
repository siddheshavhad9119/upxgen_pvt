// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NotificationResponseImpl _$$NotificationResponseImplFromJson(
  Map<String, dynamic> json,
) => _$NotificationResponseImpl(
  status: json['status'] as bool? ?? false,
  message: json['message'] as String? ?? '',
  code: json['code'] as String? ?? '',
  count: (json['count'] as num?)?.toInt() ?? 0,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => NotificationData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$NotificationResponseImplToJson(
  _$NotificationResponseImpl instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'code': instance.code,
  'count': instance.count,
  'data': instance.data,
};

_$NotificationDataImpl _$$NotificationDataImplFromJson(
  Map<String, dynamic> json,
) => _$NotificationDataImpl(
  user_id: json['user_id'] as String? ?? '',
  id: json['id'] as String? ?? '',
  jobId: json['jobId'] as String? ?? '',
  job_id: json['job_id'] as String? ?? '',
  title: json['title'] as String? ?? '',
  message: json['message'] as String? ?? '',
  notification_type: json['notification_type'] as String? ?? '',
  is_read: json['is_read'] as String? ?? '',
  latitude: json['latitude'] as String? ?? '',
  created_at: json['created_at'] as String? ?? '',
  receiver_id: json['receiver_id'] as String? ?? '',
  sender_id: json['sender_id'] as String? ?? '',
  name: json['name'] as String? ?? '',
  profile_image: json['profile_image'] as String? ?? '',
  version_code: json['version_code'] as String? ?? '',
  challenge_type: json['challenge_type'] as String? ?? '',
  challenge_type_id: json['challenge_type_id'] as String? ?? '',
  challenge_id: json['challenge_id'] as String? ?? '',
  apply_challenge_id: json['apply_challenge_id'] as String? ?? '',
  community_id: json['community_id'] as String? ?? '',
  sub_community_id: json['sub_community_id'] as String? ?? '',
  current_status: json['current_status'] as String? ?? '',
  action: json['action'] as String? ?? '',
  question: json['question'] as String? ?? '',
  question_id: json['question_id'] as String? ?? '',
);

Map<String, dynamic> _$$NotificationDataImplToJson(
  _$NotificationDataImpl instance,
) => <String, dynamic>{
  'user_id': instance.user_id,
  'id': instance.id,
  'jobId': instance.jobId,
  'job_id': instance.job_id,
  'title': instance.title,
  'message': instance.message,
  'notification_type': instance.notification_type,
  'is_read': instance.is_read,
  'latitude': instance.latitude,
  'created_at': instance.created_at,
  'receiver_id': instance.receiver_id,
  'sender_id': instance.sender_id,
  'name': instance.name,
  'profile_image': instance.profile_image,
  'version_code': instance.version_code,
  'challenge_type': instance.challenge_type,
  'challenge_type_id': instance.challenge_type_id,
  'challenge_id': instance.challenge_id,
  'apply_challenge_id': instance.apply_challenge_id,
  'community_id': instance.community_id,
  'sub_community_id': instance.sub_community_id,
  'current_status': instance.current_status,
  'action': instance.action,
  'question': instance.question,
  'question_id': instance.question_id,
};
