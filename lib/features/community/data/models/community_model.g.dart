// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CommunityResponseImpl _$$CommunityResponseImplFromJson(
  Map<String, dynamic> json,
) => _$CommunityResponseImpl(
  code: (json['code'] as num).toInt(),
  status: json['status'] as String,
  message: json['message'] as String,
  communityData:
      (json['community_data'] as List<dynamic>?)
          ?.map((e) => CommunityData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => CommunityData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$CommunityResponseImplToJson(
  _$CommunityResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'community_data': instance.communityData,
  'data': instance.data,
};

_$CommunityDataImpl _$$CommunityDataImplFromJson(
  Map<String, dynamic> json,
) => _$CommunityDataImpl(
  id: json['id'] == null ? '' : _strFromJson(json['id']),
  title: json['title'] == null ? '' : _strFromJson(json['title']),
  description: json['description'] == null
      ? ''
      : _strFromJson(json['description']),
  image: json['image'] == null ? '' : _strFromJson(json['image']),
  joinCount: json['join_count'] == null ? 0 : _intFromJson(json['join_count']),
  isCommunityJoin: json['is_community_join'] == null
      ? 0
      : _intFromJson(json['is_community_join']),
  isActive: json['is_active'] == null ? '' : _strFromJson(json['is_active']),
);

Map<String, dynamic> _$$CommunityDataImplToJson(_$CommunityDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'image': instance.image,
      'join_count': instance.joinCount,
      'is_community_join': instance.isCommunityJoin,
      'is_active': instance.isActive,
    };

_$SubCommunityResponseImpl _$$SubCommunityResponseImplFromJson(
  Map<String, dynamic> json,
) => _$SubCommunityResponseImpl(
  code: (json['code'] as num).toInt(),
  status: json['status'] as String,
  message: json['message'] as String,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => SubCommunityData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$SubCommunityResponseImplToJson(
  _$SubCommunityResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$SubCommunityDataImpl _$$SubCommunityDataImplFromJson(
  Map<String, dynamic> json,
) => _$SubCommunityDataImpl(
  id: json['id'] == null ? '' : _strFromJson(json['id']),
  image: json['image'] == null ? '' : _strFromJson(json['image']),
  communityId: json['community_id'] == null
      ? ''
      : _strFromJson(json['community_id']),
  title: json['title'] == null ? '' : _strFromJson(json['title']),
  description: json['description'] == null
      ? ''
      : _strFromJson(json['description']),
  isActive: json['is_active'] == null ? '' : _strFromJson(json['is_active']),
);

Map<String, dynamic> _$$SubCommunityDataImplToJson(
  _$SubCommunityDataImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'image': instance.image,
  'community_id': instance.communityId,
  'title': instance.title,
  'description': instance.description,
  'is_active': instance.isActive,
};

_$QuestionResponseImpl _$$QuestionResponseImplFromJson(
  Map<String, dynamic> json,
) => _$QuestionResponseImpl(
  code: (json['code'] as num).toInt(),
  status: json['status'] as String,
  message: json['message'] as String,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => QuestionData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$QuestionResponseImplToJson(
  _$QuestionResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$QuestionDataImpl _$$QuestionDataImplFromJson(
  Map<String, dynamic> json,
) => _$QuestionDataImpl(
  id: json['id'] == null ? '' : _strFromJson(json['id']),
  communityId: json['community_id'] == null
      ? ''
      : _strFromJson(json['community_id']),
  subCommunityId: json['sub_community_id'] == null
      ? ''
      : _strFromJson(json['sub_community_id']),
  subCommunityImage: json['sub_community_image'] == null
      ? ''
      : _strFromJson(json['sub_community_image']),
  question: json['question'] == null ? '' : _strFromJson(json['question']),
  description: json['description'] == null
      ? ''
      : _strFromJson(json['description']),
  answerCount: json['answer_count'] == null
      ? 0
      : _intFromJson(json['answer_count']),
  likeCount: json['like_count'] == null ? 0 : _intFromJson(json['like_count']),
  isLike: json['is_like'] == null ? '0' : _strFromJson(json['is_like']),
  lastAnswer: json['last_answer'] == null
      ? ''
      : _strFromJson(json['last_answer']),
  userId: json['user_id'] == null ? '' : _strFromJson(json['user_id']),
  userName: json['user_name'] == null ? '' : _strFromJson(json['user_name']),
  userImage: json['user_image'] == null ? '' : _strFromJson(json['user_image']),
  designation: json['designation'] == null
      ? ''
      : _strFromJson(json['designation']),
  questionAddedTime: json['question_added_time'] == null
      ? ''
      : _strFromJson(json['question_added_time']),
);

Map<String, dynamic> _$$QuestionDataImplToJson(_$QuestionDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'community_id': instance.communityId,
      'sub_community_id': instance.subCommunityId,
      'sub_community_image': instance.subCommunityImage,
      'question': instance.question,
      'description': instance.description,
      'answer_count': instance.answerCount,
      'like_count': instance.likeCount,
      'is_like': instance.isLike,
      'last_answer': instance.lastAnswer,
      'user_id': instance.userId,
      'user_name': instance.userName,
      'user_image': instance.userImage,
      'designation': instance.designation,
      'question_added_time': instance.questionAddedTime,
    };

_$AnswerResponseImpl _$$AnswerResponseImplFromJson(Map<String, dynamic> json) =>
    _$AnswerResponseImpl(
      code: (json['code'] as num).toInt(),
      status: json['status'] as String,
      message: json['message'] as String,
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => AnswerData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$AnswerResponseImplToJson(
  _$AnswerResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$AnswerDataImpl _$$AnswerDataImplFromJson(
  Map<String, dynamic> json,
) => _$AnswerDataImpl(
  id: json['id'] == null ? '' : _strFromJson(json['id']),
  questionId: json['question_id'] == null
      ? ''
      : _strFromJson(json['question_id']),
  communityId: json['community_id'] == null
      ? ''
      : _strFromJson(json['community_id']),
  subCommunityId: json['sub_community_id'] == null
      ? ''
      : _strFromJson(json['sub_community_id']),
  content: json['content'] == null ? '' : _strFromJson(json['content']),
  designation: json['designation'] == null
      ? ''
      : _strFromJson(json['designation']),
  answerAddedTime: json['answer_added_time'] == null
      ? ''
      : _strFromJson(json['answer_added_time']),
  commentCount: json['comment_count'] == null
      ? '0'
      : _strFromJson(json['comment_count']),
  userId: json['user_id'] == null ? '' : _strFromJson(json['user_id']),
  userName: json['user_name'] == null ? '' : _strFromJson(json['user_name']),
  userImage: json['user_image'] == null ? '' : _strFromJson(json['user_image']),
  isExpanded: json['isExpanded'] as bool? ?? false,
);

Map<String, dynamic> _$$AnswerDataImplToJson(_$AnswerDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'question_id': instance.questionId,
      'community_id': instance.communityId,
      'sub_community_id': instance.subCommunityId,
      'content': instance.content,
      'designation': instance.designation,
      'answer_added_time': instance.answerAddedTime,
      'comment_count': instance.commentCount,
      'user_id': instance.userId,
      'user_name': instance.userName,
      'user_image': instance.userImage,
      'isExpanded': instance.isExpanded,
    };

_$QCommentResponseImpl _$$QCommentResponseImplFromJson(
  Map<String, dynamic> json,
) => _$QCommentResponseImpl(
  code: (json['code'] as num).toInt(),
  status: json['status'] as String,
  message: json['message'] as String,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => QComment.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$QCommentResponseImplToJson(
  _$QCommentResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$QCommentImpl _$$QCommentImplFromJson(
  Map<String, dynamic> json,
) => _$QCommentImpl(
  id: json['id'] == null ? '' : _strFromJson(json['id']),
  questionId: json['question_id'] == null
      ? ''
      : _strFromJson(json['question_id']),
  answerId: json['answer_id'] == null ? '' : _strFromJson(json['answer_id']),
  communityId: json['community_id'] == null
      ? ''
      : _strFromJson(json['community_id']),
  subCommunityId: json['sub_community_id'] == null
      ? ''
      : _strFromJson(json['sub_community_id']),
  question: json['question'] == null ? '' : _strFromJson(json['question']),
  answer: json['answer'] == null ? '' : _strFromJson(json['answer']),
  content: json['content'] == null ? '' : _strFromJson(json['content']),
  likeCount: json['like_count'] == null
      ? '0'
      : _strFromJson(json['like_count']),
  replyCount: json['reply_count'] == null
      ? '0'
      : _strFromJson(json['reply_count']),
  commentTime: json['comment_time'] == null
      ? ''
      : _strFromJson(json['comment_time']),
  isLike: json['is_like'] as bool? ?? false,
  userId: json['user_id'] == null ? '' : _strFromJson(json['user_id']),
  userName: json['user_name'] == null ? '' : _strFromJson(json['user_name']),
  userImage: json['user_image'] == null ? '' : _strFromJson(json['user_image']),
  profileImage: json['profile_image'] == null
      ? ''
      : _strFromJson(json['profile_image']),
  createdAt: json['created_at'] == null ? '' : _strFromJson(json['created_at']),
  replies:
      (json['replies'] as List<dynamic>?)
          ?.map((e) => QCommentReply.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$QCommentImplToJson(_$QCommentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'question_id': instance.questionId,
      'answer_id': instance.answerId,
      'community_id': instance.communityId,
      'sub_community_id': instance.subCommunityId,
      'question': instance.question,
      'answer': instance.answer,
      'content': instance.content,
      'like_count': instance.likeCount,
      'reply_count': instance.replyCount,
      'comment_time': instance.commentTime,
      'is_like': instance.isLike,
      'user_id': instance.userId,
      'user_name': instance.userName,
      'user_image': instance.userImage,
      'profile_image': instance.profileImage,
      'created_at': instance.createdAt,
      'replies': instance.replies,
    };

_$QCommentReplyImpl _$$QCommentReplyImplFromJson(
  Map<String, dynamic> json,
) => _$QCommentReplyImpl(
  id: json['id'] == null ? '' : _strFromJson(json['id']),
  parentId: json['parent_id'] == null ? '' : _strFromJson(json['parent_id']),
  content: json['content'] == null ? '' : _strFromJson(json['content']),
  replyTime: json['reply_time'] == null ? '' : _strFromJson(json['reply_time']),
  userId: json['user_id'] == null ? '' : _strFromJson(json['user_id']),
  userName: json['user_name'] == null ? '' : _strFromJson(json['user_name']),
  userImage: json['user_image'] == null ? '' : _strFromJson(json['user_image']),
  createdAt: json['created_at'] == null ? '' : _strFromJson(json['created_at']),
);

Map<String, dynamic> _$$QCommentReplyImplToJson(_$QCommentReplyImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'parent_id': instance.parentId,
      'content': instance.content,
      'reply_time': instance.replyTime,
      'user_id': instance.userId,
      'user_name': instance.userName,
      'user_image': instance.userImage,
      'created_at': instance.createdAt,
    };
