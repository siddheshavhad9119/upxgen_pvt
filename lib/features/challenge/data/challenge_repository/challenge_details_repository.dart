import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/challenge/data/challengeModels/challenge_details_models.dart';


part 'challenge_details_repository.g.dart';

class ChallengeDetailsRepository {
  final Dio _dio;

  const ChallengeDetailsRepository(this._dio);

  /// GET ChallengesController/challenge_details
  Future<ChallengeDetailsResponse> getChallengeDetails({
    required String challengeId,
    required String userId,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        'ChallengesController/challenge_details',
        queryParameters: {
          'challenge_id': challengeId,
          'user_id': userId,
        },
      );
      return ChallengeDetailsResponse.fromJson(response.data!);
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?['message'] ?? e.message ?? 'Network error',
      );
    }
  }
}

@riverpod
ChallengeDetailsRepository challengeDetailsRepository(
    ChallengeDetailsRepositoryRef ref,
    ) {
  return ChallengeDetailsRepository(ref.watch(dioClientProvider));
}