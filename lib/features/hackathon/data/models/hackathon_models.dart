import 'package:freezed_annotation/freezed_annotation.dart';

part 'hackathon_models.freezed.dart';
part 'hackathon_models.g.dart';

@freezed
class HackathonResponse with _$HackathonResponse {
  const factory HackathonResponse({
    required int code,
    required String status,
    required String message,
    @Default([]) List<HackathonData> data,
  }) = _HackathonResponse;

  factory HackathonResponse.fromJson(Map<String, dynamic> json) =>
      _$HackathonResponseFromJson(json);
}

@freezed
class HackathonData with _$HackathonData {
  const factory HackathonData({
    required int id,
    required String name,
    required String description,
    required String status,
    required String url,
    required String image,
  }) = _HackathonData;

  factory HackathonData.fromJson(Map<String, dynamic> json) =>
      _$HackathonDataFromJson(json);
}