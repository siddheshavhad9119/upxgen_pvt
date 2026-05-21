import 'package:freezed_annotation/freezed_annotation.dart';

part 'job_response.freezed.dart';
part 'job_response.g.dart';

// =============================================================================
// JobResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [JobResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class JobResponse(
///     val code: Int,
///     val status: String,
///     val data: List<JobType>,
///     val message: String
/// )
/// ```
@freezed
class JobResponse with _$JobResponse {
  const factory JobResponse({
    @Default(0) int code,
    @Default('') String status,
    @Default([]) List<JobType> data,
    @Default('') String message,
  }) = _JobResponse;

  factory JobResponse.fromJson(Map<String, dynamic> json) =>
      _$JobResponseFromJson(json);
}

// =============================================================================
// JobType
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [JobType].
///
/// Kotlin original:
/// ```kotlin
/// data class JobType(
///     val id: Int,
///     val job_type: String,
///     val name: String
/// )
/// ```
@freezed
class JobType with _$JobType {
  const factory JobType({
    @Default(0) int id,
    @Default('') String job_type,
    @Default('') String name,
  }) = _JobType;

  factory JobType.fromJson(Map<String, dynamic> json) =>
      _$JobTypeFromJson(json);
}

// =============================================================================
// ExperienceResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [ExperienceResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class ExperienceResponse(
///     val code: Int,
///     val status: String,
///     val data: List<Experience>,
///     val message: String
/// )
/// ```
@freezed
class ExperienceResponse with _$ExperienceResponse {
  const factory ExperienceResponse({
    @Default(0) int code,
    @Default('') String status,
    @Default([]) List<Experience> data,
    @Default('') String message,
  }) = _ExperienceResponse;

  factory ExperienceResponse.fromJson(Map<String, dynamic> json) =>
      _$ExperienceResponseFromJson(json);
}

// =============================================================================
// Experience
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [Experience].
///
/// Kotlin original:
/// ```kotlin
/// data class Experience(
///     val id: Int,
///     val experience: String
/// )
/// ```
@freezed
class Experience with _$Experience {
  const factory Experience({
    @Default(0) int id,
    @Default('') String experience,
  }) = _Experience;

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);
}

// =============================================================================
// CurrentYearResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [CurrentYearResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class CurrentYearResponse(
///     val code: Int,
///     val status: String,
///     val data: List<CurrentYear>,
///     val message: String
/// )
/// ```
@freezed
class CurrentYearResponse with _$CurrentYearResponse {
  const factory CurrentYearResponse({
    @Default(0) int code,
    @Default('') String status,
    @Default([]) List<CurrentYear> data,
    @Default('') String message,
  }) = _CurrentYearResponse;

  factory CurrentYearResponse.fromJson(Map<String, dynamic> json) =>
      _$CurrentYearResponseFromJson(json);
}

// =============================================================================
// CurrentYear
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [CurrentYear].
///
/// Kotlin original:
/// ```kotlin
/// data class CurrentYear(
///     val id: Int,
///     val year: String
/// )
/// ```
@freezed
class CurrentYear with _$CurrentYear {
  const factory CurrentYear({
    @Default(0) int id,
    @Default('') String year,
  }) = _CurrentYear;

  factory CurrentYear.fromJson(Map<String, dynamic> json) =>
      _$CurrentYearFromJson(json);
}

// =============================================================================
// GenderResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [GenderResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class GenderResponse(
///     val code: Int,
///     val status: String,
///     val data: List<GenderType>,
///     val message: String
/// )
/// ```
@freezed
class GenderResponse with _$GenderResponse {
  const factory GenderResponse({
    @Default(0) int code,
    @Default('') String status,
    @Default([]) List<GenderType> data,
    @Default('') String message,
  }) = _GenderResponse;

  factory GenderResponse.fromJson(Map<String, dynamic> json) =>
      _$GenderResponseFromJson(json);
}

// =============================================================================
// GenderType
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [GenderType].
///
/// Kotlin original:
/// ```kotlin
/// data class GenderType(
///     val id: Int,
///     val gender: String
/// )
/// ```
@freezed
class GenderType with _$GenderType {
  const factory GenderType({
    @Default(0) int id,
    @Default('') String gender,
  }) = _GenderType;

  factory GenderType.fromJson(Map<String, dynamic> json) =>
      _$GenderTypeFromJson(json);
}

// =============================================================================
// EducationResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [EducationResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class EducationResponse(
///     val code: Int,
///     val status: String,
///     val data: List<Education>,
///     val message: String
/// )
/// ```
@freezed
class EducationResponse with _$EducationResponse {
  const factory EducationResponse({
    @Default(0) int code,
    @Default('') String status,
    @Default([]) List<Education> data,
    @Default('') String message,
  }) = _EducationResponse;

  factory EducationResponse.fromJson(Map<String, dynamic> json) =>
      _$EducationResponseFromJson(json);
}

// =============================================================================
// Education
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [Education].
///
/// Kotlin original:
/// ```kotlin
/// data class Education(
///     val id: Int,
///     val education: String
/// )
/// ```
@freezed
class Education with _$Education {
  const factory Education({
    @Default(0) int id,
    @Default('') String education,
  }) = _Education;

  factory Education.fromJson(Map<String, dynamic> json) =>
      _$EducationFromJson(json);
}

// =============================================================================
// SalaryResponse
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [SalaryResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class SalaryResponse(
///     val code: Int,
///     val status: String,
///     val data: List<SalaryRange>,
///     val message: String
/// )
/// ```
@freezed
class SalaryResponse with _$SalaryResponse {
  const factory SalaryResponse({
    @Default(0) int code,
    @Default('') String status,
    @Default([]) List<SalaryRange> data,
    @Default('') String message,
  }) = _SalaryResponse;

  factory SalaryResponse.fromJson(Map<String, dynamic> json) =>
      _$SalaryResponseFromJson(json);
}

// =============================================================================
// SalaryRange
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [SalaryRange].
///
/// Kotlin original:
/// ```kotlin
/// data class SalaryRange(
///     val id: Int,
///     val salary: String,
///     val salary_type: String
/// )
/// ```
@freezed
class SalaryRange with _$SalaryRange {
  const factory SalaryRange({
    @Default(0) int id,
    @Default('') String salary,
    @Default('') String salary_type,
  }) = _SalaryRange;

  factory SalaryRange.fromJson(Map<String, dynamic> json) =>
      _$SalaryRangeFromJson(json);
}