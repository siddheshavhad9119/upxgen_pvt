// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tab_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TabResponseImpl _$$TabResponseImplFromJson(Map<String, dynamic> json) =>
    _$TabResponseImpl(
      code: (json['code'] as num?)?.toInt() ?? 0,
      status: json['status'] as String? ?? '',
      data:
          (json['data'] as List<dynamic>?)
              ?.map((e) => TabData.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      message: json['message'] as String? ?? '',
    );

Map<String, dynamic> _$$TabResponseImplToJson(_$TabResponseImpl instance) =>
    <String, dynamic>{
      'code': instance.code,
      'status': instance.status,
      'data': instance.data,
      'message': instance.message,
    };

_$TabDataImpl _$$TabDataImplFromJson(Map<String, dynamic> json) =>
    _$TabDataImpl(
      id: json['id'] as String?,
      title_name: json['title'] as String?,
    );

Map<String, dynamic> _$$TabDataImplToJson(_$TabDataImpl instance) =>
    <String, dynamic>{'id': instance.id, 'title': instance.title_name};
