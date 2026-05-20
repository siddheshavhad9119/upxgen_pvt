// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'main_category_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MainCategoryResponseImpl _$$MainCategoryResponseImplFromJson(
  Map<String, dynamic> json,
) => _$MainCategoryResponseImpl(
  code: (json['code'] as num?)?.toInt() ?? 0,
  status: json['status'] as String? ?? '',
  message: json['message'] as String? ?? '',
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => MainCategory.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$MainCategoryResponseImplToJson(
  _$MainCategoryResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$MainCategoryImpl _$$MainCategoryImplFromJson(Map<String, dynamic> json) =>
    _$MainCategoryImpl(
      id: json['id'] == null
          ? ''
          : const _StringConverter().fromJson(json['id']),
      main_category_id: json['main_category_id'] == null
          ? ''
          : const _StringConverter().fromJson(json['main_category_id']),
      name: json['main_category_name'] as String? ?? '',
      image: json['image'] as String? ?? '',
    );

Map<String, dynamic> _$$MainCategoryImplToJson(_$MainCategoryImpl instance) =>
    <String, dynamic>{
      'id': const _StringConverter().toJson(instance.id),
      'main_category_id': const _StringConverter().toJson(
        instance.main_category_id,
      ),
      'main_category_name': instance.name,
      'image': instance.image,
    };
