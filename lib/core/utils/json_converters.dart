// lib/core/utils/json_converters.dart
//
// The API sometimes returns numeric IDs as int instead of String.
// These helpers safely convert any JSON value to the expected Dart type.
// Use with @JsonKey(fromJson: intOrStringToString) in Freezed models.

// ignore_for_file: avoid_dynamic_calls

/// Converts int OR String → String.
/// Use when API may return: "123" or 123
/// Add to Freezed field: @JsonKey(fromJson: intOrStringToString)
String intOrStringToString(dynamic v) {
  if (v == null) return '';
  return v.toString();
}

/// Nullable version
String? intOrStringToStringNullable(dynamic v) {
  if (v == null) return null;
  return v.toString();
}

/// Converts int OR String → int.
/// Use when API may return: "5" or 5
int stringOrIntToInt(dynamic v) {
  if (v == null) return 0;
  if (v is int) return v;
  return int.tryParse(v.toString()) ?? 0;
}

/// Nullable version
int? stringOrIntToIntNullable(dynamic v) {
  if (v == null) return null;
  if (v is int) return v;
  return int.tryParse(v.toString());
}

/// Converts bool OR int OR String → bool.
/// Handles: true, false, 1, 0, "1", "0", "true", "false"
bool anyToBool(dynamic v) {
  if (v == null) return false;
  if (v is bool) return v;
  if (v is int) return v == 1;
  final s = v.toString().toLowerCase();
  return s == '1' || s == 'true';
}