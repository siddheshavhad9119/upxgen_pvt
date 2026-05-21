// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'walkthrough_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WalkthroughResponseImpl _$$WalkthroughResponseImplFromJson(
  Map<String, dynamic> json,
) => _$WalkthroughResponseImpl(
  code: (json['code'] as num?)?.toInt() ?? 0,
  status: json['status'] as bool? ?? false,
  message: json['message'] as String? ?? '',
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => WalkthroughItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$WalkthroughResponseImplToJson(
  _$WalkthroughResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$WalkthroughItemImpl _$$WalkthroughItemImplFromJson(
  Map<String, dynamic> json,
) => _$WalkthroughItemImpl(
  id: json['id'] as String? ?? '',
  title: json['title'] as String? ?? '',
  image: json['image'] as String? ?? '',
  description: json['description'] as String? ?? '',
  language: json['language'] as String? ?? '',
);

Map<String, dynamic> _$$WalkthroughItemImplToJson(
  _$WalkthroughItemImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'image': instance.image,
  'description': instance.description,
  'language': instance.language,
};
