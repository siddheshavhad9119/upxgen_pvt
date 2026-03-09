import 'package:freezed_annotation/freezed_annotation.dart';

part 'base_url_response.freezed.dart';
part 'base_url_response.g.dart';

/// Response model for [BaseUrlRepository.getBaseUrl].
///
/// Update the [JsonKey] name to match the actual field returned by
/// `UpxgenProd.php`.
@freezed
class BaseUrlResponse with _$BaseUrlResponse {
  const factory BaseUrlResponse({
    @JsonKey(name: 'base_url') required String baseUrl,
  }) = _BaseUrlResponse;

  factory BaseUrlResponse.fromJson(Map<String, dynamic> json) =>
      _$BaseUrlResponseFromJson(json);
}