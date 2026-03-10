import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/challenge/data/challengeModels/challenge_list_models.dart';
import 'package:upxgen/features/challenge/data/challenge_repository/challenge_list_remote_datasource.dart';


part 'challenge_list_repository.g.dart';

class ChallengeListRepository {
  final ChallengeListRemoteDatasource _remote;

  const ChallengeListRepository(this._remote);

  Future<T> _guard<T>(Future<T> Function() fn) async {
    try {
      return await fn();
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?['message'] ?? e.message ?? 'Network error',
      );
    }
  }

  Future<ChallengeListResponse> getChallengeList({
    required String challengeTypeId,
    required String userId,
  }) =>
      _guard(() => _remote.getChallengeList(
        challengeTypeId: challengeTypeId,
        userId: userId,
      ));

  Future<ChallengeListResponse> deleteChallenge({
    required String challengeId,
    required String userId,
  }) =>
      _guard(() => _remote.deleteChallenge(
        challengeId: challengeId,
        userId: userId,
      ));
}

@riverpod
ChallengeListRepository challengeListRepository(
    ChallengeListRepositoryRef ref,
    ) {
  return ChallengeListRepository(
    ref.watch(challengeListRemoteDatasourceProvider),
  );
}