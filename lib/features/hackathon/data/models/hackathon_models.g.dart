// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hackathon_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HackathonResponseImpl _$$HackathonResponseImplFromJson(
  Map<String, dynamic> json,
) => _$HackathonResponseImpl(
  code: (json['code'] as num).toInt(),
  status: json['status'] as String,
  message: json['message'] as String,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => HackathonData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$HackathonResponseImplToJson(
  _$HackathonResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$HackathonDataImpl _$$HackathonDataImplFromJson(Map<String, dynamic> json) =>
    _$HackathonDataImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String,
      status: json['status'] as String,
      url: json['url'] as String,
      image: json['image'] as String,
    );

Map<String, dynamic> _$$HackathonDataImplToJson(_$HackathonDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'status': instance.status,
      'url': instance.url,
      'image': instance.image,
    };
