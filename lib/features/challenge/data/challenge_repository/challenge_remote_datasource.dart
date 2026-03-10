import 'dart:io';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/challenge/data/challengeModels/challenge_models.dart';


part 'challenge_remote_datasource.g.dart';

class ChallengeRemoteDatasource {
  final Dio _dio;

  const ChallengeRemoteDatasource(this._dio);

  // -------------------------------------------------------------------------
  // Challenge types
  // -------------------------------------------------------------------------

  /// GET ChallengesController/challenge_types_list
  Future<ChallengeResponse> getChallengeTypeList() async {
    final response = await _dio.get<Map<String, dynamic>>(
      'ChallengesController/challenge_types_list',
    );
    return ChallengeResponse.fromJson(response.data!);
  }

  // -------------------------------------------------------------------------
  // Add challenge
  // -------------------------------------------------------------------------

  /// POST ChallengesController/add_challenge  (JSON body)
  ///
  /// Use this when documents are already base64-encoded inside [request].
  Future<ChallengeResponse> addChallenge(ChallengeRequest request) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'ChallengesController/add_challenge',
      data: request.toJson(),
    );
    return ChallengeResponse.fromJson(response.data!);
  }

  /// POST ChallengesController/multipart_add_challenge  (multipart/form-data)
  ///
  /// Use this when uploading raw [File] attachments.
  /// [documents] – list of files picked from device storage.
  Future<ChallengeResponse> addChallengeMultipart({
    required String userId,
    required String challengeTypeId,
    required String title,
    required String problemStatement,
    required String problemDescription,
    required String reward,
    required String startDate,
    required String endDate,
    required String duration,
    required List<File> documents,
  }) async {
    final formData = FormData.fromMap({
      'user_id': userId,
      'challenge_type_id': challengeTypeId,
      'title': title,
      'proposed_problem_statement': problemStatement,
      'proposed_problem_description': problemDescription,
      'reward': reward,
      'start_date': startDate,
      'end_date': endDate,
      'duration': duration,
      // mirrors Kotlin: @Part documents: List<MultipartBody.Part>
      'documents': [
        for (final file in documents)
          await MultipartFile.fromFile(
            file.path,
            filename: file.path.split('/').last,
          ),
      ],
    });

    final response = await _dio.post<Map<String, dynamic>>(
      'ChallengesController/multipart_add_challenge',
      data: formData,
    );
    return ChallengeResponse.fromJson(response.data!);
  }

  // -------------------------------------------------------------------------
  // Edit challenge
  // -------------------------------------------------------------------------

  /// POST ChallengesController/update_challenge  (JSON body)
  Future<ChallengeResponse> editChallenge(
      EditChallengeRequest request) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'ChallengesController/update_challenge',
      data: request.toJson(),
    );
    return ChallengeResponse.fromJson(response.data!);
  }

  // -------------------------------------------------------------------------
  // Delete challenge document
  // -------------------------------------------------------------------------

  /// POST ChallengesController/delete_challenge_document
  Future<ChallengeResponse> deleteDocChallenge({
    required String documentId,
    required String userId,
    required String challengeId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'ChallengesController/delete_challenge_document',
      data: FormData.fromMap({
        'document_id': documentId,
        'user_id': userId,
        'challenge_id': challengeId,
      }),
    );
    return ChallengeResponse.fromJson(response.data!);
  }

  // -------------------------------------------------------------------------
  // Apply to challenge
  // -------------------------------------------------------------------------

  /// POST ChallengesController/add_apply_challenge  (JSON body)
  Future<ChallengeResponse> addApplyChallenge(
      ApplyChallengeRequest request) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'ChallengesController/add_apply_challenge',
      data: request.toJson(),
    );
    return ChallengeResponse.fromJson(response.data!);
  }

  /// POST ChallengesController/multipart_add_apply_challenge  (multipart)
  Future<ChallengeResponse> addApplyChallengeMultipart({
    required String userId,
    required String challengeId,
    required String solution,
    required String description,
    required List<File> documents,
  }) async {
    final formData = FormData.fromMap({
      'user_id': userId,
      'challenge_id': challengeId,
      'proposed_problem_solution': solution,
      'proposed_problem_description': description,
      'documents': [
        for (final file in documents)
          await MultipartFile.fromFile(
            file.path,
            filename: file.path.split('/').last,
          ),
      ],
    });

    final response = await _dio.post<Map<String, dynamic>>(
      'ChallengesController/multipart_add_apply_challenge',
      data: formData,
    );
    return ChallengeResponse.fromJson(response.data!);
  }
}

// ---------------------------------------------------------------------------
// Riverpod provider
// ---------------------------------------------------------------------------

@riverpod
ChallengeRemoteDatasource challengeRemoteDatasource(
    ChallengeRemoteDatasourceRef ref,
    ) {
  return ChallengeRemoteDatasource(ref.watch(dioClientProvider));
}