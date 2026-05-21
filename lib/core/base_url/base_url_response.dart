// import 'package:freezed_annotation/freezed_annotation.dart';
//
// part 'base_url_response.freezed.dart';
// part 'base_url_response.g.dart';
//
// /// Response model for [BaseUrlRepository.getBaseUrl].
// ///
// /// Update the [JsonKey] name to match the actual field returned by
// /// `UpxgenProd.php`.
// @freezed
// class BaseUrlResponse with _$BaseUrlResponse {
//   const factory BaseUrlResponse({
//     @JsonKey(name: 'base_url') required String baseUrl,
//   }) = _BaseUrlResponse;
//
//   factory BaseUrlResponse.fromJson(Map<String, dynamic> json) =>
//       _$BaseUrlResponseFromJson(json);
// }

import 'package:freezed_annotation/freezed_annotation.dart';

part 'base_url_response.freezed.dart';
part 'base_url_response.g.dart';

/// Response model for [BaseUrlRepository.getBaseUrl].
///
/// The endpoint returns a plain string URL (not JSON),
/// so we wrap it manually via [fromPlainString].
@freezed
class BaseUrlResponse with _$BaseUrlResponse {
  const factory BaseUrlResponse({
    required String baseUrl,
  }) = _BaseUrlResponse;

  /// Use this instead of [fromJson] —
  /// endpoint returns a raw String, not a JSON object.
  factory BaseUrlResponse.fromPlainString(String url) =>
      BaseUrlResponse(baseUrl: url);

  /// Keep for compatibility but not used for this endpoint.
  factory BaseUrlResponse.fromJson(Map<String, dynamic> json) =>
      _$BaseUrlResponseFromJson(json);
}