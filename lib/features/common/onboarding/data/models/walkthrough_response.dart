import 'package:freezed_annotation/freezed_annotation.dart';

part 'walkthrough_response.freezed.dart';
part 'walkthrough_response.g.dart';

/// Flutter/Freezed equivalent of Kotlin [WalkthroughResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class WalkthroughResponse(
///     val code: Int,
///     val status: Boolean,
///     val message: String,
///     val data: List<WalkthroughItem>
/// )
/// ```
@freezed
class WalkthroughResponse with _$WalkthroughResponse {
  const factory WalkthroughResponse({
    @Default(0) int code,
    @Default(false) bool status,
    @Default('') String message,
    @Default([]) List<WalkthroughItem> data,
  }) = _WalkthroughResponse;

  factory WalkthroughResponse.fromJson(Map<String, dynamic> json) =>
      _$WalkthroughResponseFromJson(json);
}

/// Flutter/Freezed equivalent of Kotlin [WalkthroughItem].
///
/// Kotlin original:
/// ```kotlin
/// data class WalkthroughItem(
///     val id: String,
///     val title: String,
///     val image: String,
///     val description: String,
///     val language: String
/// )
/// ```
@freezed
class WalkthroughItem with _$WalkthroughItem {
  const factory WalkthroughItem({
    @Default('') String id,
    @Default('') String title,
    @Default('') String image,
    @Default('') String description,
    @Default('') String language,
  }) = _WalkthroughItem;

  factory WalkthroughItem.fromJson(Map<String, dynamic> json) =>
      _$WalkthroughItemFromJson(json);
}