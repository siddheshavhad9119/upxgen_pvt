// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fcm_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FcmResponseImpl _$$FcmResponseImplFromJson(Map<String, dynamic> json) =>
    _$FcmResponseImpl(
      status: json['status'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      code: json['code'] as String? ?? '',
    );

Map<String, dynamic> _$$FcmResponseImplToJson(_$FcmResponseImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'code': instance.code,
    };
