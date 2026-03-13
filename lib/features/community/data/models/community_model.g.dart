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
      (json['communityData'] as List<dynamic>?)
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
  'communityData': instance.communityData,
  'data': instance.data,
};

_$CommunityDataImpl _$$CommunityDataImplFromJson(Map<String, dynamic> json) =>
    _$CommunityDataImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      joinCount: (json['joinCount'] as num?)?.toInt() ?? 0,
      isCommunityJoin: (json['isCommunityJoin'] as num?)?.toInt() ?? 0,
      image: json['image'] as String,
      isActive: json['isActive'] as String,
    );

Map<String, dynamic> _$$CommunityDataImplToJson(_$CommunityDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'joinCount': instance.joinCount,
      'isCommunityJoin': instance.isCommunityJoin,
      'image': instance.image,
      'isActive': instance.isActive,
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
  id: json['id'] as String,
  image: json['image'] as String,
  communityId: json['communityId'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  isActive: json['isActive'] as String,
);

Map<String, dynamic> _$$SubCommunityDataImplToJson(
  _$SubCommunityDataImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'image': instance.image,
  'communityId': instance.communityId,
  'title': instance.title,
  'description': instance.description,
  'isActive': instance.isActive,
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

_$QuestionDataImpl _$$QuestionDataImplFromJson(Map<String, dynamic> json) =>
    _$QuestionDataImpl(
      id: json['id'] as String,
      communityId: json['communityId'] as String,
      subCommunityId: json['subCommunityId'] as String,
      subCommunityImage: json['subCommunityImage'] as String,
      question: json['question'] as String,
      description: json['description'] as String,
      answerCount: (json['answerCount'] as num?)?.toInt() ?? 0,
      likeCount: (json['likeCount'] as num?)?.toInt() ?? 0,
      isLike: json['isLike'] as String? ?? '0',
      lastAnswer: json['lastAnswer'] as String? ?? '',
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      userImage: json['userImage'] as String,
      designation: json['designation'] as String,
      questionAddedTime: json['questionAddedTime'] as String,
    );

Map<String, dynamic> _$$QuestionDataImplToJson(_$QuestionDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'communityId': instance.communityId,
      'subCommunityId': instance.subCommunityId,
      'subCommunityImage': instance.subCommunityImage,
      'question': instance.question,
      'description': instance.description,
      'answerCount': instance.answerCount,
      'likeCount': instance.likeCount,
      'isLike': instance.isLike,
      'lastAnswer': instance.lastAnswer,
      'userId': instance.userId,
      'userName': instance.userName,
      'userImage': instance.userImage,
      'designation': instance.designation,
      'questionAddedTime': instance.questionAddedTime,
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

_$AnswerDataImpl _$$AnswerDataImplFromJson(Map<String, dynamic> json) =>
    _$AnswerDataImpl(
      id: json['id'] as String,
      questionId: json['questionId'] as String,
      communityId: json['communityId'] as String,
      subCommunityId: json['subCommunityId'] as String,
      content: json['content'] as String,
      designation: json['designation'] as String,
      answerAddedTime: json['answerAddedTime'] as String,
      commentCount: json['commentCount'] as String? ?? '0',
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      userImage: json['userImage'] as String,
      isExpanded: json['isExpanded'] as bool? ?? false,
    );

Map<String, dynamic> _$$AnswerDataImplToJson(_$AnswerDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'questionId': instance.questionId,
      'communityId': instance.communityId,
      'subCommunityId': instance.subCommunityId,
      'content': instance.content,
      'designation': instance.designation,
      'answerAddedTime': instance.answerAddedTime,
      'commentCount': instance.commentCount,
      'userId': instance.userId,
      'userName': instance.userName,
      'userImage': instance.userImage,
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

_$QCommentImpl _$$QCommentImplFromJson(Map<String, dynamic> json) =>
    _$QCommentImpl(
      id: json['id'] as String,
      questionId: json['questionId'] as String,
      answerId: json['answerId'] as String,
      communityId: json['communityId'] as String,
      subCommunityId: json['subCommunityId'] as String,
      question: json['question'] as String,
      answer: json['answer'] as String,
      content: json['content'] as String,
      likeCount: json['likeCount'] as String,
      replyCount: json['replyCount'] as String,
      commentTime: json['commentTime'] as String,
      isLike: json['isLike'] as bool,
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      userImage: json['userImage'] as String,
      profileImage: json['profileImage'] as String,
      createdAt: json['createdAt'] as String,
      replies:
          (json['replies'] as List<dynamic>?)
              ?.map((e) => QCommentReply.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$QCommentImplToJson(_$QCommentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'questionId': instance.questionId,
      'answerId': instance.answerId,
      'communityId': instance.communityId,
      'subCommunityId': instance.subCommunityId,
      'question': instance.question,
      'answer': instance.answer,
      'content': instance.content,
      'likeCount': instance.likeCount,
      'replyCount': instance.replyCount,
      'commentTime': instance.commentTime,
      'isLike': instance.isLike,
      'userId': instance.userId,
      'userName': instance.userName,
      'userImage': instance.userImage,
      'profileImage': instance.profileImage,
      'createdAt': instance.createdAt,
      'replies': instance.replies,
    };

_$QCommentReplyImpl _$$QCommentReplyImplFromJson(Map<String, dynamic> json) =>
    _$QCommentReplyImpl(
      id: json['id'] as String,
      parentId: json['parentId'] as String,
      content: json['content'] as String,
      replyTime: json['replyTime'] as String,
      userId: json['userId'] as String,
      userName: json['userName'] as String,
      userImage: json['userImage'] as String,
      createdAt: json['createdAt'] as String,
    );

Map<String, dynamic> _$$QCommentReplyImplToJson(_$QCommentReplyImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'parentId': instance.parentId,
      'content': instance.content,
      'replyTime': instance.replyTime,
      'userId': instance.userId,
      'userName': instance.userName,
      'userImage': instance.userImage,
      'createdAt': instance.createdAt,
    };
