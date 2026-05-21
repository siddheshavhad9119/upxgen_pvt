// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'district_api_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DistrictApiResponseImpl _$$DistrictApiResponseImplFromJson(
  Map<String, dynamic> json,
) => _$DistrictApiResponseImpl(
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => DistrictData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  status: json['status'] as String? ?? '',
  code: json['code'] as String? ?? '',
);

Map<String, dynamic> _$$DistrictApiResponseImplToJson(
  _$DistrictApiResponseImpl instance,
) => <String, dynamic>{
  'data': instance.data,
  'status': instance.status,
  'code': instance.code,
};

_$DistrictDataImpl _$$DistrictDataImplFromJson(Map<String, dynamic> json) =>
    _$DistrictDataImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      district: json['district'] as String? ?? '',
      district_name: json['district_name'] as String? ?? '',
      isSelected: json['isSelected'] as bool? ?? false,
    );

Map<String, dynamic> _$$DistrictDataImplToJson(_$DistrictDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'district': instance.district,
      'district_name': instance.district_name,
      'isSelected': instance.isSelected,
    };
