import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import '../challengeModels/challenge_flow_models.dart';

part 'challenge_flow_repository.g.dart';

class ChallengeFlowRepository {
  final Dio _dio;

  const ChallengeFlowRepository(this._dio);

  Future<T> _guard<T>(Future<T> Function() fn) async {
    try {
      return await fn();
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?['message'] ?? e.message ?? 'Network error',
      );
    }
  }

  // -------------------------------------------------------------------------
  // Employer – posted challenges (applied users list & details)
  // -------------------------------------------------------------------------

  /// GET ChallengesController/get_my_challenge_applied_users
  Future<AppliedResponse> getEmployerAppliedChallengeList({
    required String userId,
  }) =>
      _guard(() async {
        final res = await _dio.get<Map<String, dynamic>>(
          'ChallengesController/get_my_challenge_applied_users',
          queryParameters: {'user_id': userId},
        );
        return AppliedResponse.fromJson(res.data!);
      });

  /// GET ChallengesController/get_my_challenge_applied_users_details
  Future<AppliedResponse> getAppliedChallengeDetails({
    required String challengeId,
    required String userId,
  }) =>
      _guard(() async {
        final res = await _dio.get<Map<String, dynamic>>(
          'ChallengesController/get_my_challenge_applied_users_details',
          queryParameters: {
            'challenge_id': challengeId,
            'user_id': userId,
          },
        );
        return AppliedResponse.fromJson(res.data!);
      });

  /// GET ChallengesController/challenge_applicant_details
  Future<ApplicantResponse> getAppliedApplicantDetails({
    required String applicantUserId,
    required String challengeId,
  }) =>
      _guard(() async {
        final res = await _dio.get<Map<String, dynamic>>(
          'ChallengesController/challenge_applicant_details',
          queryParameters: {
            'applicant_user_id': applicantUserId,
            'challenge_id': challengeId,
          },
        );
        return ApplicantResponse.fromJson(res.data!);
      });

  // -------------------------------------------------------------------------
  // Employee – applied challenges list & details
  // -------------------------------------------------------------------------

  /// GET ChallengesController/get_employee_applied_challenges
  Future<AppliedResponse> getEmployeeAppliedChallengeList({
    required String userId,
  }) =>
      _guard(() async {
        final res = await _dio.get<Map<String, dynamic>>(
          'ChallengesController/get_employee_applied_challenges',
          queryParameters: {'user_id': userId},
        );
        return AppliedResponse.fromJson(res.data!);
      });

  /// GET ChallengesController/get_employee_applied_challenges_details
  Future<AppliedResponse> getEmployeeAppliedChallengeDetails({
    required String challengeId,
    required String userId,
  }) =>
      _guard(() async {
        final res = await _dio.get<Map<String, dynamic>>(
          'ChallengesController/get_employee_applied_challenges_details',
          queryParameters: {
            'challenge_id': challengeId,
            'user_id': userId,
          },
        );
        return AppliedResponse.fromJson(res.data!);
      });

  /// GET ChallengesController/get_applicant_apply_info_by_challenge
  Future<ApplicantResponse> getAppliedChallengeApplicantDetails({
    required String challengeId,
    required String applicantUserId,
  }) =>
      _guard(() async {
        final res = await _dio.get<Map<String, dynamic>>(
          'ChallengesController/get_applicant_apply_info_by_challenge',
          queryParameters: {
            'challenge_id': challengeId,
            'applicant_user_id': applicantUserId,
          },
        );
        return ApplicantResponse.fromJson(res.data!);
      });

  // -------------------------------------------------------------------------
  // Employer – ongoing challenges
  // -------------------------------------------------------------------------

  /// GET ChallengesController/ongoing_challenges_list
  Future<AppliedResponse> getOngoingChallengeList({
    required String userId,
  }) =>
      _guard(() async {
        final res = await _dio.get<Map<String, dynamic>>(
          'ChallengesController/ongoing_challenges_list',
          queryParameters: {'user_id': userId},
        );
        return AppliedResponse.fromJson(res.data!);
      });

  /// GET ChallengesController/ongoing_challenges_list_details
  Future<AppliedResponse> getOngoingChallengeDetails({
    required String challengeId,
    required String userId,
  }) =>
      _guard(() async {
        final res = await _dio.get<Map<String, dynamic>>(
          'ChallengesController/ongoing_challenges_list_details',
          queryParameters: {
            'challenge_id': challengeId,
            'user_id': userId,
          },
        );
        return AppliedResponse.fromJson(res.data!);
      });

  /// GET ChallengesController/ongoing_challenge_applied_users
  Future<ApplicantResponse> getOngoingChallengeApplicantDetails({
    required String challengeId,
    required String applicantUserId,
  }) =>
      _guard(() async {
        final res = await _dio.get<Map<String, dynamic>>(
          'ChallengesController/ongoing_challenge_applied_users',
          queryParameters: {
            'challenge_id': challengeId,
            'applicant_user_id': applicantUserId,
          },
        );
        return ApplicantResponse.fromJson(res.data!);
      });

  // -------------------------------------------------------------------------
  // Employee – ongoing challenges
  // -------------------------------------------------------------------------

  /// GET ChallengesController/applicant_challenges
  Future<OngoingChallengeResponse> getEmployeeOngoingChallengeList({
    required String userId,
  }) =>
      _guard(() async {
        final res = await _dio.get<Map<String, dynamic>>(
          'ChallengesController/applicant_challenges',
          queryParameters: {'user_id': userId},
        );
        return OngoingChallengeResponse.fromJson(res.data!);
      });

  /// GET ChallengesController/applicant_challenges_details
  Future<OngoingChallengeResponse> getEmployeeOngoingChallengeDetails({
    required String userId,
    required String challengeId,
  }) =>
      _guard(() async {
        final res = await _dio.get<Map<String, dynamic>>(
          'ChallengesController/applicant_challenges_details',
          queryParameters: {
            'user_id': userId,
            'challenge_id': challengeId,
          },
        );
        return OngoingChallengeResponse.fromJson(res.data!);
      });

  /// GET ChallengesController/get_applicant_apply_info_by_challenge
  Future<ApplicantResponse> getEmployeeOngoingApplicantDetails({
    required String applicantUserId,
    required String challengeId,
  }) =>
      _guard(() async {
        final res = await _dio.get<Map<String, dynamic>>(
          'ChallengesController/get_applicant_apply_info_by_challenge',
          queryParameters: {
            'applicant_user_id': applicantUserId,
            'challenge_id': challengeId,
          },
        );
        return ApplicantResponse.fromJson(res.data!);
      });

  // -------------------------------------------------------------------------
  // Actions – accept / reject / review / final submit / rating
  // -------------------------------------------------------------------------

  /// POST ChallengesController/reject_challenge
  Future<AppliedResponse> rejectChallenge({
    required String applyChallengeId,
    required String appliedUserId,
    required String userId,
    required String challengeId,
  }) =>
      _guard(() async {
        final res = await _dio.post<Map<String, dynamic>>(
          'ChallengesController/reject_challenge',
          data: FormData.fromMap({
            'apply_challenge_id': applyChallengeId,
            'user_id': appliedUserId,
            'employer_id': userId,
            'challenge_id': challengeId,
          }),
        );
        return AppliedResponse.fromJson(res.data!);
      });

  /// POST ChallengesController/accept_challenge
  Future<AppliedResponse> acceptChallenge({
    required String applyChallengeId,
    required String appliedUserId,
    required String userId,
    required String challengeId,
  }) =>
      _guard(() async {
        final res = await _dio.post<Map<String, dynamic>>(
          'ChallengesController/accept_challenge',
          data: FormData.fromMap({
            'apply_challenge_id': applyChallengeId,
            'user_id': appliedUserId,
            'employer_id': userId,
            'challenge_id': challengeId,
          }),
        );
        return AppliedResponse.fromJson(res.data!);
      });

  /// POST ChallengesController/document_review
  Future<AppliedResponse> reviewDocument({
    required String applyChallengeId,
    required String appliedUserId,
    required String userId,
    required String challengeId,
    required String documentId,
  }) =>
      _guard(() async {
        final res = await _dio.post<Map<String, dynamic>>(
          'ChallengesController/document_review',
          data: FormData.fromMap({
            'apply_challenge_id': applyChallengeId,
            'user_id': appliedUserId,
            'employer_id': userId,
            'challenge_id': challengeId,
            'document_id': documentId,
          }),
        );
        return AppliedResponse.fromJson(res.data!);
      });

  /// POST ChallengesController/final_submit_challenge  (employee side)
  Future<OngoingChallengeResponse> finalSubmitChallenge({
    required String userId,
    required String employerId,
    required String challengeId,
    required String applyChallengeId,
  }) =>
      _guard(() async {
        final res = await _dio.post<Map<String, dynamic>>(
          'ChallengesController/final_submit_challenge',
          data: FormData.fromMap({
            'user_id': userId,
            'employer_id': employerId,
            'challenge_id': challengeId,
            'apply_challenge_id': applyChallengeId,
          }),
        );
        return OngoingChallengeResponse.fromJson(res.data!);
      });

  /// POST ChallengesController/final_accept_challenge  (employer side)
  Future<OngoingChallengeResponse> finalAcceptChallenge({
    required String applicantId,
    required String userId,
    required String challengeId,
    required String applyChallengeId,
  }) =>
      _guard(() async {
        final res = await _dio.post<Map<String, dynamic>>(
          'ChallengesController/final_accept_challenge',
          data: FormData.fromMap({
            'user_id': applicantId,
            'employer_id': userId,
            'challenge_id': challengeId,
            'apply_challenge_id': applyChallengeId,
          }),
        );
        return OngoingChallengeResponse.fromJson(res.data!);
      });

  /// POST ChallengesController/final_reject_challenge  (employer side)
  Future<OngoingChallengeResponse> finalRejectChallenge({
    required String applicantId,
    required String userId,
    required String challengeId,
    required String applyChallengeId,
  }) =>
      _guard(() async {
        final res = await _dio.post<Map<String, dynamic>>(
          'ChallengesController/final_reject_challenge',
          data: FormData.fromMap({
            'user_id': applicantId,
            'employer_id': userId,
            'challenge_id': challengeId,
            'apply_challenge_id': applyChallengeId,
          }),
        );
        return OngoingChallengeResponse.fromJson(res.data!);
      });

  /// POST ChallengesController/add_rating  (both sides)
  Future<OngoingChallengeResponse> addRating({
    required String ratedTo,
    required String userId,
    required String challengeId,
    required String applyChallengeId,
    required int rating,
    required String comment,
  }) =>
      _guard(() async {
        final res = await _dio.post<Map<String, dynamic>>(
          'ChallengesController/add_rating',
          data: FormData.fromMap({
            'rated_to': ratedTo,
            'rated_by': userId,
            'challenge_id': challengeId,
            'apply_challenge_id': applyChallengeId,
            'rating': rating,
            'comment': comment,
          }),
        );
        return OngoingChallengeResponse.fromJson(res.data!);
      });

  // -------------------------------------------------------------------------
  // Closed / completed challenges
  // -------------------------------------------------------------------------

  /// GET ChallengesController/completed_challenges_list
  Future<ClosedChallengeResponse> getClosedChallengeList({
    required String userId,
  }) =>
      _guard(() async {
        final res = await _dio.get<Map<String, dynamic>>(
          'ChallengesController/completed_challenges_list',
          queryParameters: {'user_id': userId},
        );
        return ClosedChallengeResponse.fromJson(res.data!);
      });

  /// GET ChallengesController/completed_challenge_details
  Future<ClosedChallengeResponse> getClosedChallengeDetails({
    required String challengeId,
    required String userId,
  }) =>
      _guard(() async {
        final res = await _dio.get<Map<String, dynamic>>(
          'ChallengesController/completed_challenge_details',
          queryParameters: {
            'challenge_id': challengeId,
            'user_id': userId,
          },
        );
        return ClosedChallengeResponse.fromJson(res.data!);
      });
}

@riverpod
ChallengeFlowRepository challengeFlowRepository(
    ChallengeFlowRepositoryRef ref,
    ) {
  return ChallengeFlowRepository(ref.watch(dioClientProvider));
}