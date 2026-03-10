import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import '../challengeModels/challenge_list_models.dart';


part 'challenge_list_remote_datasource.g.dart';

class ChallengeListRemoteDatasource {
  final Dio _dio;

  const ChallengeListRemoteDatasource(this._dio);

  /// GET ChallengesController/challenges_list
  Future<ChallengeListResponse> getChallengeList({
    required String challengeTypeId,
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'ChallengesController/challenges_list',
      queryParameters: {
        'challenge_type_id': challengeTypeId,
        'user_id': userId,
      },
    );
    return ChallengeListResponse.fromJson(response.data!);
  }

  /// GET ChallengesController/challenge_delete
  Future<ChallengeListResponse> deleteChallenge({
    required String challengeId,
    required String userId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'ChallengesController/challenge_delete',
      queryParameters: {
        'challenge_id': challengeId,
        'user_id': userId,
      },
    );
    return ChallengeListResponse.fromJson(response.data!);
  }
}

@riverpod
ChallengeListRemoteDatasource challengeListRemoteDatasource(
    ChallengeListRemoteDatasourceRef ref,
    ) {
  return ChallengeListRemoteDatasource(ref.watch(dioClientProvider));
}