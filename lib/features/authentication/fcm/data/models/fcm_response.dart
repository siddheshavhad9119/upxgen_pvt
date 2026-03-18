import 'package:freezed_annotation/freezed_annotation.dart';

part 'fcm_response.freezed.dart';
part 'fcm_response.g.dart';

/// Flutter/Freezed equivalent of Kotlin [FcmResponse].
///
/// Kotlin original:
/// ```kotlin
/// data class FcmResponse(
///     val status: Boolean,
///     val message: String,
///     val code: String
/// )
/// ```
@freezed
class FcmResponse with _$FcmResponse {
  const factory FcmResponse({
    @Default(false) bool status,
    @Default('') String message,
    @Default('') String code,
  }) = _FcmResponse;

  factory FcmResponse.fromJson(Map<String, dynamic> json) =>
      _$FcmResponseFromJson(json);
}