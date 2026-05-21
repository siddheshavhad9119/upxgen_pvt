import 'package:freezed_annotation/freezed_annotation.dart';

part 'total_strick_response.freezed.dart';
part 'total_strick_response.g.dart';

// =============================================================================
// TotalStrickResponse — root wrapper
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [TotalStrickResponse].
///
/// Kotlin original uses @SerializedName → Flutter uses @JsonKey.
///
/// Kotlin original:
/// ```kotlin
/// data class TotalStrickResponse(
///     @SerializedName("status")              var status: Boolean? = null,
///     @SerializedName("message")             var message: String? = null,
///     @SerializedName("total_count")         var totalCount: String? = null,
///     @SerializedName("total_strick_count")  var totalStrickCount: String? = null,
///     @SerializedName("data")                var data: ArrayList<StrickData> = arrayListOf(),
///     @SerializedName("streak_master")       var streakMaster: ArrayList<StreakMaster> = arrayListOf()
/// )
/// ```
@freezed
class TotalStrickResponse with _$TotalStrickResponse {
  const factory TotalStrickResponse({
    @JsonKey(name: 'status') bool? status,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'total_count') String? totalCount,
    @JsonKey(name: 'total_strick_count') String? totalStrickCount,
    @JsonKey(name: 'data') @Default([]) List<StrickData> data,
    @JsonKey(name: 'streak_master') @Default([]) List<StreakMaster> streakMaster,
  }) = _TotalStrickResponse;

  factory TotalStrickResponse.fromJson(Map<String, dynamic> json) =>
      _$TotalStrickResponseFromJson(json);
}

// =============================================================================
// DailyActivity
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [DailyActivity].
///
/// Kotlin original:
/// ```kotlin
/// data class DailyActivity(
///     @SerializedName("count")      var count: String? = null,
///     @SerializedName("percentage") var percentage: String? = null
/// )
/// ```
@freezed
class DailyActivity with _$DailyActivity {
  const factory DailyActivity({
    @JsonKey(name: 'count') String? count,
    @JsonKey(name: 'percentage') String? percentage,
  }) = _DailyActivity;

  factory DailyActivity.fromJson(Map<String, dynamic> json) =>
      _$DailyActivityFromJson(json);
}

// =============================================================================
// Networking
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [Networking].
///
/// Kotlin original:
/// ```kotlin
/// data class Networking(
///     @SerializedName("count")      var count: String? = null,
///     @SerializedName("percentage") var percentage: String? = null
/// )
/// ```
@freezed
class Networking with _$Networking {
  const factory Networking({
    @JsonKey(name: 'count') String? count,
    @JsonKey(name: 'percentage') String? percentage,
  }) = _Networking;

  factory Networking.fromJson(Map<String, dynamic> json) =>
      _$NetworkingFromJson(json);
}

// =============================================================================
// Quiz
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [Quiz].
///
/// Kotlin original:
/// ```kotlin
/// data class Quiz(
///     @SerializedName("count")      var count: String? = null,
///     @SerializedName("percentage") var percentage: String? = null
/// )
/// ```
@freezed
class Quiz with _$Quiz {
  const factory Quiz({
    @JsonKey(name: 'count') String? count,
    @JsonKey(name: 'percentage') String? percentage,
  }) = _Quiz;

  factory Quiz.fromJson(Map<String, dynamic> json) => _$QuizFromJson(json);
}

// =============================================================================
// StrickData  (active version — commented-out version preserved below)
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [StrickData] (active version).
///
/// Commented-out Kotlin version (kept for reference):
/// ```kotlin
/// /*data class StrickData(
///     @SerializedName("daily_activity") var dailyActivity: DailyActivity? = DailyActivity(),
///     @SerializedName("networking")     var networking: Networking? = Networking(),
///     @SerializedName("quiz")           var quiz: Quiz? = Quiz()
/// )*/
/// ```
///
/// Kotlin original (active):
/// ```kotlin
/// data class StrickData(
///     @SerializedName("daily_activity") val dailyActivity: ActivityData,
///     @SerializedName("networking")     val networking: ActivityData,
///     @SerializedName("quiz")           val quiz: ActivityData
/// )
/// ```
@freezed
class StrickData with _$StrickData {
  const factory StrickData({
    @JsonKey(name: 'daily_activity') required ActivityData dailyActivity,
    @JsonKey(name: 'networking') required ActivityData networking,
    @JsonKey(name: 'quiz') required ActivityData quiz,
  }) = _StrickData;

  factory StrickData.fromJson(Map<String, dynamic> json) =>
      _$StrickDataFromJson(json);
}

// =============================================================================
// ActivityData
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [ActivityData].
///
/// Kotlin original:
/// ```kotlin
/// data class ActivityData(
///     @SerializedName("count")      val count: String,
///     @SerializedName("percentage") val percentage: String
/// )
/// ```
@freezed
class ActivityData with _$ActivityData {
  const factory ActivityData({
    @JsonKey(name: 'count') @Default('') String count,
    @JsonKey(name: 'percentage') @Default('') String percentage,
  }) = _ActivityData;

  factory ActivityData.fromJson(Map<String, dynamic> json) =>
      _$ActivityDataFromJson(json);
}

// =============================================================================
// StreakMaster
// =============================================================================

/// Flutter/Freezed equivalent of Kotlin [StreakMaster].
///
/// Kotlin original:
/// ```kotlin
/// data class StreakMaster(
///     @SerializedName("id")           var id: String? = null,
///     @SerializedName("type")         var type: String? = null,
///     @SerializedName("task_name")    var taskName: String? = null,
///     @SerializedName("strick_value") var strickValue: String? = null,
///     @SerializedName("description")  var description: String? = null
/// )
/// ```
@freezed
class StreakMaster with _$StreakMaster {
  const factory StreakMaster({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'type') String? type,
    @JsonKey(name: 'task_name') String? taskName,
    @JsonKey(name: 'strick_value') String? strickValue,
    @JsonKey(name: 'description') String? description,
  }) = _StreakMaster;

  factory StreakMaster.fromJson(Map<String, dynamic> json) =>
      _$StreakMasterFromJson(json);
}