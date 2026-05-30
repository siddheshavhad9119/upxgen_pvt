// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_repository.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StoryPostDataImpl _$$StoryPostDataImplFromJson(Map<String, dynamic> json) =>
    _$StoryPostDataImpl(
      id: json['id'] == null ? '' : _toStr(json['id']),
      user_id: json['user_id'] == null ? '' : _toStr(json['user_id']),
      user_name: json['user_name'] == null ? '' : _toStr(json['user_name']),
      profile_image: json['profile_image'] == null
          ? ''
          : _toStr(json['profile_image']),
      post_description: json['description'] == null
          ? ''
          : _toStr(json['description']),
      post_image: json['story_post_image'] == null
          ? ''
          : _toStr(json['story_post_image']),
      post_video: json['post_video'] == null ? '' : _toStr(json['post_video']),
      like_count: json['like_count'] == null ? '' : _toStr(json['like_count']),
      comment_count: json['comment_count'] == null
          ? ''
          : _toStr(json['comment_count']),
      is_like: json['is_like'] == null ? false : _toBool(json['is_like']),
      save_status: _toBoolNull(json['save_status']),
      repost_id: _toStrNull(json['repost_id']),
      repost_status: json['repost_status'] == null
          ? false
          : _toBool(json['repost_status']),
      created_at: json['created_at'] == null ? '' : _toStr(json['created_at']),
    );

Map<String, dynamic> _$$StoryPostDataImplToJson(_$StoryPostDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.user_id,
      'user_name': instance.user_name,
      'profile_image': instance.profile_image,
      'description': instance.post_description,
      'story_post_image': instance.post_image,
      'post_video': instance.post_video,
      'like_count': instance.like_count,
      'comment_count': instance.comment_count,
      'is_like': instance.is_like,
      'save_status': instance.save_status,
      'repost_id': instance.repost_id,
      'repost_status': instance.repost_status,
      'created_at': instance.created_at,
    };

_$StoryPostResponseImpl _$$StoryPostResponseImplFromJson(
  Map<String, dynamic> json,
) => _$StoryPostResponseImpl(
  code: json['code'] == null ? '' : _toStr(json['code']),
  status: json['status'] == null ? '' : _toStr(json['status']),
  message: json['message'] == null ? '' : _toStr(json['message']),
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
  'data': instance.data,
};

_$NetworkDataImpl _$$NetworkDataImplFromJson(
  Map<String, dynamic> json,
) => _$NetworkDataImpl(
  network_connection_id: _toStrNull(json['network_connection_id']),
  connected_user_id: _toStrNull(json['connected_user_id']),
  connected_user_name: _toStrNull(json['connected_user_name']),
  connected_user_designation: _toStrNull(json['connected_user_designation']),
  connected_user_company_name: _toStrNull(json['connected_user_company_name']),
  profile_image: _toStrNull(json['profile_image']),
  designation: _toStrNull(json['designation']),
  block_status: _toStrNull(json['block_status']),
);

Map<String, dynamic> _$$NetworkDataImplToJson(_$NetworkDataImpl instance) =>
    <String, dynamic>{
      'network_connection_id': instance.network_connection_id,
      'connected_user_id': instance.connected_user_id,
      'connected_user_name': instance.connected_user_name,
      'connected_user_designation': instance.connected_user_designation,
      'connected_user_company_name': instance.connected_user_company_name,
      'profile_image': instance.profile_image,
      'designation': instance.designation,
      'block_status': instance.block_status,
    };

_$NetworkResponseImpl _$$NetworkResponseImplFromJson(
  Map<String, dynamic> json,
) => _$NetworkResponseImpl(
  code: json['code'] == null ? '' : _toStr(json['code']),
  status: json['status'] == null ? '' : _toStr(json['status']),
  message: json['message'] == null ? '' : _toStr(json['message']),
  count: json['count'] == null ? '' : _toStr(json['count']),
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => NetworkData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$NetworkResponseImplToJson(
  _$NetworkResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'count': instance.count,
  'data': instance.data,
};

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$profileRepositoryHash() => r'4666ab45b1abd6143ebc7dd240ac22c4660936b1';

/// See also [profileRepository].
@ProviderFor(profileRepository)
final profileRepositoryProvider =
    AutoDisposeProvider<ProfileRepository>.internal(
      profileRepository,
      name: r'profileRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$profileRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ProfileRepositoryRef = AutoDisposeProviderRef<ProfileRepository>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
