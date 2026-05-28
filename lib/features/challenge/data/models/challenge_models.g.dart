// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'challenge_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChallengeResponseImpl _$$ChallengeResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ChallengeResponseImpl(
  code: _parseSafeInt(json['code']),
  status: json['status'] as String?,
  message: json['message'] as String?,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => ChallengeData.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ChallengeResponseImplToJson(
  _$ChallengeResponseImpl instance,
) => <String, dynamic>{
  'code': instance.code,
  'status': instance.status,
  'message': instance.message,
  'data': instance.data,
};

_$ChallengeDataImpl _$$ChallengeDataImplFromJson(Map<String, dynamic> json) =>
    _$ChallengeDataImpl(
      id: _parseSafeString(json['id']),
      typeName: json['type_name'] as String?,
      description: json['description'] as String?,
      image: json['image'] as String?,
    );

Map<String, dynamic> _$$ChallengeDataImplToJson(_$ChallengeDataImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type_name': instance.typeName,
      'description': instance.description,
      'image': instance.image,
    };

_$ChallengeRequestImpl _$$ChallengeRequestImplFromJson(
  Map<String, dynamic> json,
) => _$ChallengeRequestImpl(
  userId: json['userId'] as String,
  challengeTypeId: json['challengeTypeId'] as String,
  title: json['title'] as String,
  proposedProblemStatement: json['proposedProblemStatement'] as String,
  proposedProblemDescription: json['proposedProblemDescription'] as String,
  reward: json['reward'] as String,
  startDate: json['startDate'] as String,
  endDate: json['endDate'] as String,
  duration: json['duration'] as String,
  documents:
      (json['documents'] as List<dynamic>?)
          ?.map((e) => DocumentRequest.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ChallengeRequestImplToJson(
  _$ChallengeRequestImpl instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'challengeTypeId': instance.challengeTypeId,
  'title': instance.title,
  'proposedProblemStatement': instance.proposedProblemStatement,
  'proposedProblemDescription': instance.proposedProblemDescription,
  'reward': instance.reward,
  'startDate': instance.startDate,
  'endDate': instance.endDate,
  'duration': instance.duration,
  'documents': instance.documents,
};

_$EditChallengeRequestImpl _$$EditChallengeRequestImplFromJson(
  Map<String, dynamic> json,
) => _$EditChallengeRequestImpl(
  id: json['id'] as String,
  userId: json['userId'] as String,
  challengeTypeId: json['challengeTypeId'] as String,
  title: json['title'] as String,
  proposedProblemStatement: json['proposedProblemStatement'] as String,
  proposedProblemDescription: json['proposedProblemDescription'] as String,
  reward: json['reward'] as String,
  startDate: json['startDate'] as String,
  endDate: json['endDate'] as String,
  duration: json['duration'] as String,
  documents:
      (json['documents'] as List<dynamic>?)
          ?.map((e) => DocumentRequest.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$EditChallengeRequestImplToJson(
  _$EditChallengeRequestImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'challengeTypeId': instance.challengeTypeId,
  'title': instance.title,
  'proposedProblemStatement': instance.proposedProblemStatement,
  'proposedProblemDescription': instance.proposedProblemDescription,
  'reward': instance.reward,
  'startDate': instance.startDate,
  'endDate': instance.endDate,
  'duration': instance.duration,
  'documents': instance.documents,
};

_$ApplyChallengeRequestImpl _$$ApplyChallengeRequestImplFromJson(
  Map<String, dynamic> json,
) => _$ApplyChallengeRequestImpl(
  userId: json['userId'] as String,
  challengeId: json['challengeId'] as String,
  proposedProblemSolution: json['proposedProblemSolution'] as String,
  proposedProblemDescription: json['proposedProblemDescription'] as String,
  documents:
      (json['documents'] as List<dynamic>?)
          ?.map((e) => DocumentRequest.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ApplyChallengeRequestImplToJson(
  _$ApplyChallengeRequestImpl instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'challengeId': instance.challengeId,
  'proposedProblemSolution': instance.proposedProblemSolution,
  'proposedProblemDescription': instance.proposedProblemDescription,
  'documents': instance.documents,
};

_$DocumentRequestImpl _$$DocumentRequestImplFromJson(
  Map<String, dynamic> json,
) => _$DocumentRequestImpl(
  fileName: json['fileName'] as String,
  base64File: json['base64File'] as String,
);

Map<String, dynamic> _$$DocumentRequestImplToJson(
  _$DocumentRequestImpl instance,
) => <String, dynamic>{
  'fileName': instance.fileName,
  'base64File': instance.base64File,
};

_$LocalDocumentImpl _$$LocalDocumentImplFromJson(Map<String, dynamic> json) =>
    _$LocalDocumentImpl(
      fileName: json['fileName'] as String,
      base64File: json['base64File'] as String,
      mimeType: json['mimeType'] as String,
    );

Map<String, dynamic> _$$LocalDocumentImplToJson(_$LocalDocumentImpl instance) =>
    <String, dynamic>{
      'fileName': instance.fileName,
      'base64File': instance.base64File,
      'mimeType': instance.mimeType,
    };
