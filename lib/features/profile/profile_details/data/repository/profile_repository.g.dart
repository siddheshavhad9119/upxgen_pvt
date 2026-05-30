// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_repository.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StoryPostDataImpl _$$StoryPostDataImplFromJson(Map<String, dynamic> json) =>
    _$StoryPostDataImpl(
      id: json['id'] == null ? '' : _toStr(json['id']),
      user_id: json['user_id'] == null ? '' : _toStr(json['user_id']),
      user_name: json['user_name'] as String? ?? '',
      profile_image: json['profile_image'] as String? ?? '',
      post_description: json['description'] as String? ?? '',
      post_image: json['story_post_image'] as String? ?? '',
      post_video: json['post_video'] as String? ?? '',
      like_count: json['like_count'] == null ? '' : _toStr(json['like_count']),
      comment_count: json['comment_count'] == null
          ? ''
          : _toStr(json['comment_count']),
      is_like: json['is_like'] as bool? ?? false,
      save_status: json['save_status'] as bool?,
      repost_id: json['repost_id'] as String? ?? '',
      repost_status: json['repost_status'] as bool? ?? false,
      created_at: json['created_at'] as String? ?? '',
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
  code: json['code'] as String? ?? '',
  status: json['status'] as String? ?? '',
  message: json['message'] as String? ?? '',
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

_$NetworkDataImpl _$$NetworkDataImplFromJson(Map<String, dynamic> json) =>
    _$NetworkDataImpl(
      network_connection_id: json['network_connection_id'] as String?,
      connected_user_id: json['connected_user_id'] as String?,
      connected_user_name: json['connected_user_name'] as String?,
      connected_user_designation: json['connected_user_designation'] as String?,
      connected_user_company_name:
          json['connected_user_company_name'] as String?,
      profile_image: json['profile_image'] as String?,
      designation: json['designation'] as String?,
      block_status: json['block_status'] as String?,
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
  code: json['code'] as String? ?? '',
  status: json['status'] as String? ?? '',
  message: json['message'] as String? ?? '',
  count: json['count'] as String? ?? '',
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
