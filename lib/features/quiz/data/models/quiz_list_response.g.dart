// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_list_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QuizListResponseImpl _$$QuizListResponseImplFromJson(
  Map<String, dynamic> json,
) => _$QuizListResponseImpl(
  code: (json['code'] as num?)?.toInt(),
  status: json['status'] as String?,
  message: json['message'] as String?,
  data: (json['data'] as List<dynamic>?)
      ?.map((e) => QuizData.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$QuizListResponseImplToJson(
  _$QuizListResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$QuizDataImpl _$$QuizDataImplFromJson(Map<String, dynamic> json) =>
    _$QuizDataImpl(
      id: json['id'] as String?,
      title: json['title'] as String?,
      image: json['image'] as String?,
      url: json['url'] as String?,
    );

Map<String, dynamic> _$$QuizDataImplToJson(_$QuizDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'image': instance.image,
      'url': instance.url,
    };
