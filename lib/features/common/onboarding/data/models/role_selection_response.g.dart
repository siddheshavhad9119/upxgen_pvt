// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'role_selection_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RoleSelectionResponseImpl _$$RoleSelectionResponseImplFromJson(
  Map<String, dynamic> json,
) => _$RoleSelectionResponseImpl(
  status: json['status'] == null
      ? ''
      : const _StringConverter().fromJson(json['status']),
  message: json['message'] == null
      ? ''
      : const _StringConverter().fromJson(json['message']),
  code: json['code'] == null ? 0 : const _IntConverter().fromJson(json['code']),
  isRoleSelected: json['is_role_selected'] == null
      ? 0
      : const _IntConverter().fromJson(json['is_role_selected']),
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => RoleData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$RoleSelectionResponseImplToJson(
  _$RoleSelectionResponseImpl instance,
) => <String, dynamic>{
  'status': const _StringConverter().toJson(instance.status),
  'message': const _StringConverter().toJson(instance.message),
  'code': const _IntConverter().toJson(instance.code),
  'is_role_selected': const _IntConverter().toJson(instance.isRoleSelected),
  'data': instance.data,
};

_$RoleDataImpl _$$RoleDataImplFromJson(Map<String, dynamic> json) =>
    _$RoleDataImpl(
      id: json['id'] == null
          ? ''
          : const _StringConverter().fromJson(json['id']),
      role: json['role'] == null
          ? ''
          : const _StringConverter().fromJson(json['role']),
      roleId: json['role_id'] == null
          ? ''
          : const _StringConverter().fromJson(json['role_id']),
    );

Map<String, dynamic> _$$RoleDataImplToJson(_$RoleDataImpl instance) =>
    <String, dynamic>{
      'id': const _StringConverter().toJson(instance.id),
      'role': const _StringConverter().toJson(instance.role),
      'role_id': const _StringConverter().toJson(instance.roleId),
    };
