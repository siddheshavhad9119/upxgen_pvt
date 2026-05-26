import 'package:freezed_annotation/freezed_annotation.dart';

part 'challenge_models.freezed.dart';
part 'challenge_models.g.dart';

// ---------------------------------------------------------------------------
// Response models
// ---------------------------------------------------------------------------

int? _parseSafeInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is double) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

String? _parseSafeString(dynamic value) {
  if (value == null) return null;
  return value.toString();
}

@freezed
class ChallengeResponse with _$ChallengeResponse {
  const factory ChallengeResponse({
    @JsonKey(fromJson: _parseSafeInt) int? code,
    String? status,
    String? message,
    @Default([]) List<ChallengeData> data,
  }) = _ChallengeResponse;

  factory ChallengeResponse.fromJson(Map<String, dynamic> json) =>
      _$ChallengeResponseFromJson(json);
}

@freezed
class ChallengeData with _$ChallengeData {
  const factory ChallengeData({
    @JsonKey(fromJson: _parseSafeString) String? id,
    @JsonKey(name: 'type_name') String? typeName,
    String? description,
    String? image,
  }) = _ChallengeData;

  factory ChallengeData.fromJson(Map<String, dynamic> json) =>
      _$ChallengeDataFromJson(json);
}

// ---------------------------------------------------------------------------
// Request models  (sent as JSON @Body)
// ---------------------------------------------------------------------------

@freezed
class ChallengeRequest with _$ChallengeRequest {
  const factory ChallengeRequest({
    required String userId,
    required String challengeTypeId,
    required String title,
    required String proposedProblemStatement,
    required String proposedProblemDescription,
    required String reward,
    required String startDate,
    required String endDate,
    required String duration,
    @Default([]) List<DocumentRequest> documents,
  }) = _ChallengeRequest;

  factory ChallengeRequest.fromJson(Map<String, dynamic> json) =>
      _$ChallengeRequestFromJson(json);
}

@freezed
class EditChallengeRequest with _$EditChallengeRequest {
  const factory EditChallengeRequest({
    required String id,
    required String userId,
    required String challengeTypeId,
    required String title,
    required String proposedProblemStatement,
    required String proposedProblemDescription,
    required String reward,
    required String startDate,
    required String endDate,
    required String duration,
    @Default([]) List<DocumentRequest> documents,
  }) = _EditChallengeRequest;

  factory EditChallengeRequest.fromJson(Map<String, dynamic> json) =>
      _$EditChallengeRequestFromJson(json);
}

@freezed
class ApplyChallengeRequest with _$ApplyChallengeRequest {
  const factory ApplyChallengeRequest({
    required String userId,
    required String challengeId,
    required String proposedProblemSolution,
    required String proposedProblemDescription,
    @Default([]) List<DocumentRequest> documents,
  }) = _ApplyChallengeRequest;

  factory ApplyChallengeRequest.fromJson(Map<String, dynamic> json) =>
      _$ApplyChallengeRequestFromJson(json);
}

/// Embedded inside JSON body requests.
@freezed
class DocumentRequest with _$DocumentRequest {
  const factory DocumentRequest({
    required String fileName,
    required String base64File,
  }) = _DocumentRequest;

  factory DocumentRequest.fromJson(Map<String, dynamic> json) =>
      _$DocumentRequestFromJson(json);
}

// ---------------------------------------------------------------------------
// Local-only models  (never sent to API as-is)
// ---------------------------------------------------------------------------

/// Used when the user picks a file and it needs to be kept in app state
/// before uploading. [mimeType] is app-only and not serialised.
@freezed
class LocalDocument with _$LocalDocument {
  const factory LocalDocument({
    required String fileName,
    required String base64File,
    required String mimeType, // app-only, excluded from toJson
  }) = _LocalDocument;

  factory LocalDocument.fromJson(Map<String, dynamic> json) =>
      _$LocalDocumentFromJson(json);
}

/// Used when holding a file URI from the device picker before encoding.
/// Not serialisable — kept purely in-memory.
class LocalDocumentUri {
  final String fileName;
  final Uri uri;
  final String mimeType;

  const LocalDocumentUri({
    required this.fileName,
    required this.uri,
    required this.mimeType,
  });

  /// Convert to [DocumentRequest] after base64-encoding the file bytes.
  DocumentRequest toDocumentRequest(String base64File) {
    return DocumentRequest(fileName: fileName, base64File: base64File);
  }

  @override
  String toString() =>
      'LocalDocumentUri(fileName: $fileName, uri: $uri, mimeType: $mimeType)';
}