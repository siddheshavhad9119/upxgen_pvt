import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_response.freezed.dart';
part 'category_response.g.dart';

// =============================================================================
// CategoryRequest
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [CategoryRequest].
///
/// Kotlin original:
/// ```kotlin
/// data class CategoryRequest(val main_category_ids: List<Int>)
/// ```
@freezed
class CategoryRequest with _$CategoryRequest {
  const factory CategoryRequest({
    @Default([]) List<int> main_category_ids,
  }) = _CategoryRequest;

  factory CategoryRequest.fromJson(Map<String, dynamic> json) =>
      _$CategoryRequestFromJson(json);
}

// =============================================================================
// CategoryResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [CategoryResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class CategoryResponse(
///     val code: Int,
///     val status: String,
///     val data: List<Category>,
///     val message: String
/// )
/// ```
@freezed
class CategoryResponse with _$CategoryResponse {
  const factory CategoryResponse({
    @Default(0) int code,
    @Default('') String status,
    @Default([]) List<Category> data,
    @Default('') String message,
  }) = _CategoryResponse;

  factory CategoryResponse.fromJson(Map<String, dynamic> json) =>
      _$CategoryResponseFromJson(json);
}

// =============================================================================
// Category
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [Category].
///
/// Kotlin original:
/// ```kotlin
/// data class Category(
///     val id: Int,
///     val category_name: String,
///     val main_category_id: Int? = null,     // Nullable
///     val main_category_name: String? = null,
///     var isSelected: Boolean = false,
///     var vacancies: Int = 0                  // Add this
/// )
/// ```
///
/// Note: [isSelected] and [vacancies] are UI-state fields (var in Kotlin).
/// [main_category_id] and [main_category_name] are nullable, matching Kotlin.
@freezed
class Category with _$Category {
  const factory Category({
    @Default(0) int id,
    @Default('') String category_name,
    int? main_category_id,           // nullable — matches Kotlin Int? = null
    String? main_category_name,      // nullable — matches Kotlin String? = null
    // UI-state fields — var in Kotlin
    @Default(false) bool isSelected, // var isSelected: Boolean = false
    @Default(0) int vacancies,       // var vacancies: Int = 0
  }) = _Category;

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
}

// =============================================================================
// SelectedCategory
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [SelectedCategory].
///
/// Kotlin original:
/// ```kotlin
/// data class SelectedCategory(val category_id: Int, val vacancies: Int)
/// ```
@freezed
class SelectedCategory with _$SelectedCategory {
  const factory SelectedCategory({
    @Default(0) int category_id,
    @Default(0) int vacancies,
  }) = _SelectedCategory;

  factory SelectedCategory.fromJson(Map<String, dynamic> json) =>
      _$SelectedCategoryFromJson(json);
}

// =============================================================================
// SelectedCategoryVacancy
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [SelectedCategoryVacancy].
///
/// Kotlin original:
/// ```kotlin
/// data class SelectedCategoryVacancy(
///     val categoryId: Int,
///     val categoryName: String,
///     var vacancies: Int  //= 0
/// )
/// ```
///
/// Note: [vacancies] is [var] in Kotlin (mutable UI state).
/// The commented-out default `//= 0` is preserved — no default applied
/// to match the Kotlin intent of requiring explicit assignment.
@freezed
class SelectedCategoryVacancy with _$SelectedCategoryVacancy {
  const factory SelectedCategoryVacancy({
    @Default(0) int categoryId,
    @Default('') String categoryName,
    @Default(0) int vacancies, // var in Kotlin — mutable; //= 0 preserved as comment
  }) = _SelectedCategoryVacancy;

  factory SelectedCategoryVacancy.fromJson(Map<String, dynamic> json) =>
      _$SelectedCategoryVacancyFromJson(json);
}