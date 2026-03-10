import 'dart:io';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/challenge/data/challenge_repository/challenge_remote_datasource.dart';

import '../challengeModels/challenge_models.dart';


part 'challenge_repository.g.dart';

class ChallengeRepository {
  final ChallengeRemoteDatasource _remote;

  const ChallengeRepository(this._remote);

  Future<T> _guard<T>(Future<T> Function() fn) async {
    try {
      return await fn();
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?['message'] ?? e.message ?? 'Network error',
      );
    }
  }

  Future<ChallengeResponse> getChallengeTypeList() =>
      _guard(_remote.getChallengeTypeList);

  Future<ChallengeResponse> addChallenge(ChallengeRequest request) =>
      _guard(() => _remote.addChallenge(request));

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
  }) =>
      _guard(() => _remote.addChallengeMultipart(
        userId: userId,
        challengeTypeId: challengeTypeId,
        title: title,
        problemStatement: problemStatement,
        problemDescription: problemDescription,
        reward: reward,
        startDate: startDate,
        endDate: endDate,
        duration: duration,
        documents: documents,
      ));

  Future<ChallengeResponse> editChallenge(EditChallengeRequest request) =>
      _guard(() => _remote.editChallenge(request));

  Future<ChallengeResponse> deleteDocChallenge({
    required String documentId,
    required String userId,
    required String challengeId,
  }) =>
      _guard(() => _remote.deleteDocChallenge(
        documentId: documentId,
        userId: userId,
        challengeId: challengeId,
      ));

  Future<ChallengeResponse> addApplyChallenge(
      ApplyChallengeRequest request) =>
      _guard(() => _remote.addApplyChallenge(request));

  Future<ChallengeResponse> addApplyChallengeMultipart({
    required String userId,
    required String challengeId,
    required String solution,
    required String description,
    required List<File> documents,
  }) =>
      _guard(() => _remote.addApplyChallengeMultipart(
        userId: userId,
        challengeId: challengeId,
        solution: solution,
        description: description,
        documents: documents,
      ));
}

@riverpod
ChallengeRepository challengeRepository(ChallengeRepositoryRef ref) {
  return ChallengeRepository(ref.watch(challengeRemoteDatasourceProvider));
}