// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state_api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StateApiResponseImpl _$$StateApiResponseImplFromJson(
  Map<String, dynamic> json,
) => _$StateApiResponseImpl(
  code: (json['code'] as num?)?.toInt() ?? 0,
  status: json['status'] as String? ?? '',
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => StateData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$StateApiResponseImplToJson(
  _$StateApiResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'data': instance.data,
};

_$StateDataImpl _$$StateDataImplFromJson(Map<String, dynamic> json) =>
    _$StateDataImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      state: json['state'] as String? ?? '',
      state_name: json['state_name'] as String? ?? '',
      state_code: json['state_code'] as String? ?? '',
    );

Map<String, dynamic> _$$StateDataImplToJson(_$StateDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'state': instance.state,
      'state_name': instance.state_name,
      'state_code': instance.state_code,
    };
