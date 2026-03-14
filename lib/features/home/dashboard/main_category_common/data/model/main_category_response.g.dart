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
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => MainCategory.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  message: json['message'] as String? ?? '',
);

Map<String, dynamic> _$$MainCategoryResponseImplToJson(
  _$MainCategoryResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'data': instance.data,
  'message': instance.message,
};

_$MainCategoryImpl _$$MainCategoryImplFromJson(Map<String, dynamic> json) =>
    _$MainCategoryImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      main_category_id: (json['main_category_id'] as num?)?.toInt() ?? 0,
      main_category_name: json['main_category_name'] as String?,
      image: json['image'] as String? ?? '',
      isSelected: json['isSelected'] as bool? ?? false,
    );

Map<String, dynamic> _$$MainCategoryImplToJson(_$MainCategoryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'main_category_id': instance.main_category_id,
      'main_category_name': instance.main_category_name,
      'image': instance.image,
      'isSelected': instance.isSelected,
    };
