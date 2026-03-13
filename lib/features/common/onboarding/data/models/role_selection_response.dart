import 'package:freezed_annotation/freezed_annotation.dart';

part 'role_selection_response.freezed.dart';
part 'role_selection_response.g.dart';

/// Safely converts any server value to String.
String _toString(dynamic value) {
  if (value == null) return '';
  if (value is bool) return value ? '1' : '0';
  if (value is String) return value;
  return value.toString();
}

/// Safely converts any server value to int.
int _toInt(dynamic value) {
  if (value == null) return 0;
  if (value is bool) return value ? 1 : 0;
  if (value is int) return value;
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

class _StringConverter implements JsonConverter<String, dynamic> {
  const _StringConverter();
  @override
  String fromJson(dynamic json) => _toString(json);
  @override
  dynamic toJson(String value) => value;
}

class _IntConverter implements JsonConverter<int, dynamic> {
  const _IntConverter();
  @override
  int fromJson(dynamic json) => _toInt(json);
  @override
  dynamic toJson(int value) => value;
}

/// Response model for [RoleRepository.checkRoleSelection].
///
/// Returned when a new user logs in and the backend doesn't know the role yet.
/// Use [RoleSelectionResponse.isRoleSelected] to decide whether to show the
/// role-selection dialog.
@freezed
class RoleSelectionResponse with _$RoleSelectionResponse {
  const factory RoleSelectionResponse({
    @_StringConverter() @Default('') String status,
    @_StringConverter() @Default('') String message,
    @_IntConverter() @Default(0) int code,
    @JsonKey(name: 'is_role_selected')
    @_IntConverter()
    @Default(0)
    int isRoleSelected,
    @Default([]) List<RoleData> data,
  }) = _RoleSelectionResponse;

  factory RoleSelectionResponse.fromJson(Map<String, dynamic> json) =>
      _$RoleSelectionResponseFromJson(json);
}

@freezed
class RoleData with _$RoleData {
  const factory RoleData({
    @_StringConverter() @Default('') String id,
    @_StringConverter() @Default('') String role,
    @JsonKey(name: 'role_id') @_StringConverter() @Default('') String roleId,
  }) = _RoleData;

  factory RoleData.fromJson(Map<String, dynamic> json) =>
      _$RoleDataFromJson(json);
}