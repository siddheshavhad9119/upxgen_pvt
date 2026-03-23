// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_post_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PostModelImpl _$$PostModelImplFromJson(Map<String, dynamic> json) =>
    _$PostModelImpl(
      user_name: json['user_name'] as String? ?? '',
      comp_name: json['comp_name'] as String? ?? '',
      description: json['description'] as String? ?? '',
      imageUrl: json['imageUrl'],
    );

Map<String, dynamic> _$$PostModelImplToJson(_$PostModelImpl instance) =>
    <String, dynamic>{
      'user_name': instance.user_name,
      'comp_name': instance.comp_name,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
    };

_$StoryPostResponseImpl _$$StoryPostResponseImplFromJson(
  Map<String, dynamic> json,
) => _$StoryPostResponseImpl(
  code: json['code'] as String? ?? '',
  status: json['status'] as String? ?? '',
  message: json['message'] as String? ?? '',
  link: json['link'] as String? ?? '',
  type: json['type'] as String? ?? '',
  story_post_id: json['story_post_id'] as String? ?? '',
  like_count: (json['like_count'] as num?)?.toInt() ?? 0,
  is_like: json['is_like'] as bool? ?? false,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => StoryPostData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$StoryPostResponseImplToJson(
  _$StoryPostResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'link': instance.link,
  'type': instance.type,
  'story_post_id': instance.story_post_id,
  'like_count': instance.like_count,
  'is_like': instance.is_like,
  'data': instance.data,
};

_$StoryPostDataImpl _$$StoryPostDataImplFromJson(Map<String, dynamic> json) =>
    _$StoryPostDataImpl(
      id: json['id'] as String?,
      user_id: json['user_id'] as String?,
      name: json['name'] as String?,
      story_post_image: json['story_post_image'] as String?,
      location: json['location'] as String?,
      company_name: json['company_name'] as String?,
      description: json['description'] as String? ?? '',
      role: json['role'] as String?,
      user_name: json['user_name'] as String?,
      profile_image: json['profile_image'] as String?,
      is_like: json['is_like'] as bool?,
      save_status: json['save_status'] as bool?,
      like_count: json['like_count'] as String?,
      comment_count: json['comment_count'] as String?,
      created_at: json['created_at'] as String? ?? '',
      repost_status: json['repost_status'] as bool?,
      repost_id: json['repost_id'] as String?,
      repost_user_id: json['repost_user_id'] as String?,
      repost_user_name: json['repost_user_name'] as String?,
      repost_date: json['repost_date'] as String?,
      repost_comment: json['repost_comment'] as String?,
      isExpanded: json['isExpanded'] as bool? ?? false,
    );

Map<String, dynamic> _$$StoryPostDataImplToJson(_$StoryPostDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.user_id,
      'name': instance.name,
      'story_post_image': instance.story_post_image,
      'location': instance.location,
      'company_name': instance.company_name,
      'description': instance.description,
      'role': instance.role,
      'user_name': instance.user_name,
      'profile_image': instance.profile_image,
      'is_like': instance.is_like,
      'save_status': instance.save_status,
      'like_count': instance.like_count,
      'comment_count': instance.comment_count,
      'created_at': instance.created_at,
      'repost_status': instance.repost_status,
      'repost_id': instance.repost_id,
      'repost_user_id': instance.repost_user_id,
      'repost_user_name': instance.repost_user_name,
      'repost_date': instance.repost_date,
      'repost_comment': instance.repost_comment,
      'isExpanded': instance.isExpanded,
    };

_$StoryPostRequestBodyImpl _$$StoryPostRequestBodyImplFromJson(
  Map<String, dynamic> json,
) => _$StoryPostRequestBodyImpl(
  token: json['token'] as String? ?? '',
  user_id: json['user_id'] as String? ?? '',
  name: json['name'] as String? ?? '',
  location: json['location'] as String? ?? '',
  company_name: json['company_name'] as String? ?? '',
  role: json['role'] as String? ?? '',
  description: json['description'] as String? ?? '',
  story_post_image: json['story_post_image'] as String? ?? '',
);

Map<String, dynamic> _$$StoryPostRequestBodyImplToJson(
  _$StoryPostRequestBodyImpl instance,
) => <String, dynamic>{
  'token': instance.token,
  'user_id': instance.user_id,
  'name': instance.name,
  'location': instance.location,
  'company_name': instance.company_name,
  'role': instance.role,
  'description': instance.description,
  'story_post_image': instance.story_post_image,
};

_$CommentResponseImpl _$$CommentResponseImplFromJson(
  Map<String, dynamic> json,
) => _$CommentResponseImpl(
  code: (json['code'] as num?)?.toInt() ?? 0,
  status: json['status'] as String? ?? '',
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => Comment.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  message: json['message'] as String? ?? '',
);

Map<String, dynamic> _$$CommentResponseImplToJson(
  _$CommentResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'data': instance.data,
  'message': instance.message,
};

_$CommentImpl _$$CommentImplFromJson(Map<String, dynamic> json) =>
    _$CommentImpl(
      id: json['id'] as String? ?? '',
      commented_user_profile_image:
          json['commented_user_profile_image'] as String? ?? '',
      story_post_user_id: json['story_post_user_id'] as String? ?? '',
      story_post_id: json['story_post_id'] as String? ?? '',
      comment: json['comment'] as String? ?? '',
      parent_comment_id: json['parent_comment_id'] as String? ?? '',
      commented_user_name: json['commented_user_name'] as String? ?? '',
      story_post_name: json['story_post_name'] as String? ?? '',
      story_post_added_by: json['story_post_added_by'] as String? ?? '',
      is_like: json['is_like'] as String? ?? '',
      like_count: json['like_count'] as String? ?? '',
      comment_time: json['comment_time'] as String? ?? '',
      reply_count: json['reply_count'] as String? ?? '',
      repost_id: json['repost_id'] as String? ?? '',
      replies:
          (json['replies'] as List<dynamic>?)
              ?.map((e) => Reply.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$CommentImplToJson(_$CommentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'commented_user_profile_image': instance.commented_user_profile_image,
      'story_post_user_id': instance.story_post_user_id,
      'story_post_id': instance.story_post_id,
      'comment': instance.comment,
      'parent_comment_id': instance.parent_comment_id,
      'commented_user_name': instance.commented_user_name,
      'story_post_name': instance.story_post_name,
      'story_post_added_by': instance.story_post_added_by,
      'is_like': instance.is_like,
      'like_count': instance.like_count,
      'comment_time': instance.comment_time,
      'reply_count': instance.reply_count,
      'repost_id': instance.repost_id,
      'replies': instance.replies,
    };

_$ReplyImpl _$$ReplyImplFromJson(Map<String, dynamic> json) => _$ReplyImpl(
  id: json['id'] as String? ?? '',
  story_post_user_id: json['story_post_user_id'] as String? ?? '',
  story_post_id: json['story_post_id'] as String? ?? '',
  comment: json['comment'] as String? ?? '',
  reply_time: json['reply_time'] as String? ?? '',
  parent_comment_id: json['parent_comment_id'] as String? ?? '',
  commented_user_name: json['commented_user_name'] as String? ?? '',
  story_post_name: json['story_post_name'] as String? ?? '',
  story_post_added_by: json['story_post_added_by'] as String? ?? '',
);

Map<String, dynamic> _$$ReplyImplToJson(_$ReplyImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'story_post_user_id': instance.story_post_user_id,
      'story_post_id': instance.story_post_id,
      'comment': instance.comment,
      'reply_time': instance.reply_time,
      'parent_comment_id': instance.parent_comment_id,
      'commented_user_name': instance.commented_user_name,
      'story_post_name': instance.story_post_name,
      'story_post_added_by': instance.story_post_added_by,
    };
