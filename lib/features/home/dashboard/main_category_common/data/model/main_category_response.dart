import 'package:freezed_annotation/freezed_annotation.dart';

part 'main_category_response.freezed.dart';
part 'main_category_response.g.dart';

/// Flutter/Freezed equivalent of Kotlin [MainCategoryResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class MainCategoryResponse(
///     val code: Int,
///     val status: String,
///     val data: List<MainCategory>,
///     val message: String
/// )
/// ```
///

String _toString(dynamic value) {
  if (value == null) return '';
  return value.toString();
}

class _StringConverter implements JsonConverter<String, dynamic> {
  const _StringConverter();
  @override
  String fromJson(dynamic json) => _toString(json);
  @override
  dynamic toJson(String value) => value;
}

@freezed
class MainCategoryResponse with _$MainCategoryResponse {
  const factory MainCategoryResponse({
    @Default(0) int code,
    @Default('') String status,
    @Default('') String message,
    @Default([]) List<MainCategory> data,
  }) = _MainCategoryResponse;

  factory MainCategoryResponse.fromJson(Map<String, dynamic> json) =>
      _$MainCategoryResponseFromJson(json);
}

@freezed
class MainCategory with _$MainCategory {
  const factory MainCategory({
    @_StringConverter() @Default('') String id,
    @_StringConverter() @Default('') String main_category_id,
    @JsonKey(name: 'main_category_name') @Default('') String name,
    @Default('') String image,
  }) = _MainCategory;

  factory MainCategory.fromJson(Map<String, dynamic> json) =>
      _$MainCategoryFromJson(json);
}

//
// @freezed
// class MainCategoryResponse with _$MainCategoryResponse {
//   const factory MainCategoryResponse({
//     @Default(0) int code,
//     @Default('') String status,
//     @Default([]) List<MainCategory> data,
//     @Default('') String message,
//   }) = _MainCategoryResponse;
//
//   factory MainCategoryResponse.fromJson(Map<String, dynamic> json) =>
//       _$MainCategoryResponseFromJson(json);
// }

/// Flutter/Freezed equivalent of Kotlin [MainCategory].
///
/// Kotlin original:
/// ```kotlin
/// data class MainCategory(
///     val id: Int,
///     val name: String,
///     val main_category_id: Int,
///     val main_category_name: String?,  // nullable
///     val image: String,
///     var isSelected: Boolean = false
/// )
/// ```
///
/// Note: [isSelected] is a UI-state field (not from server JSON).
/// It defaults to [false] exactly as Kotlin's default parameter.
/// [main_category_name] is nullable, matching Kotlin's [String?].
// @freezed
// class MainCategory with _$MainCategory {
//   const factory MainCategory({
//     @Default(0) int id,
//     //@Default('') String name,
//     @Default(0) int main_category_id,
//     //String? main_category_name, // nullable — matches Kotlin String?
//     @JsonKey(name: 'main_category_name') @Default('') String name,
//     @Default('') String image,
//     // UI-state field — not from server; default false (mirrors Kotlin)
//     // var isSelected: Boolean = false
//     @Default(false) bool isSelected,
//   }) = _MainCategory;
//
//   factory MainCategory.fromJson(Map<String, dynamic> json) =>
//       _$MainCategoryFromJson(json);
// }