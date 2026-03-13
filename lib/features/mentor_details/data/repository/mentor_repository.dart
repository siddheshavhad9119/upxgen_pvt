import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import '../../../common/chat/data/models/chat_models.dart';
import '../models/mentor_models.dart';

part 'mentor_repository.g.dart';

class MentorRepository {
  final Dio _dio;

  MentorRepository(this._dio);

  // -------------------------------------------------------------------------
  // GET  MentorController/new_mentor_list
  // -------------------------------------------------------------------------
  Future<MentorResponse> getMentorList({
    required String key,
    required String iv,
    required String userId,
    required String mainCategoryId,
    required String stateId,
    required String districtId,
  }) async {
    final response = await _dio.get(
      'MentorController/new_mentor_list',
      queryParameters: {
        'key': key,
        'iv': iv,
        'user_id': userId,
        'main_category_id': mainCategoryId,
        'state_id': stateId,
        'district_id': districtId,
      },
    );
    return MentorResponse.fromJson(response.data as Map<String, dynamic>);
  }

  // -------------------------------------------------------------------------
  // GET  MentorController/new_mentor_details
  // -------------------------------------------------------------------------
  Future<MentorResponse> getMentorDetails({
    required String key,
    required String iv,
    required String mentorId,
    required String userId,
  }) async {
    final response = await _dio.get(
      'MentorController/new_mentor_details',
      queryParameters: {
        'key': key,
        'iv': iv,
        'mentor_id': mentorId,
        'user_id': userId,
      },
    );
    return MentorResponse.fromJson(response.data as Map<String, dynamic>);
  }

  // -------------------------------------------------------------------------
  // POST  MentorController/join_mentorship
  // -------------------------------------------------------------------------
  Future<MentorResponse> sendMentorRequest({
    required String key,
    required String iv,
    required String mentorId,
    required String userId,
  }) async {
    final response = await _dio.post(
      'MentorController/join_mentorship',
      data: FormData.fromMap({
        'key': key,
        'iv': iv,
        'mentor_id': mentorId,
        'user_id': userId,
      }),
    );
    return MentorResponse.fromJson(response.data as Map<String, dynamic>);
  }

  // -------------------------------------------------------------------------
  // POST  MentorController/new_mentor_cancel_request
  // -------------------------------------------------------------------------
  Future<MentorResponse> cancelMentorRequest({
    required String key,
    required String iv,
    required String mentorId,
    required String userId,
  }) async {
    final response = await _dio.post(
      'MentorController/new_mentor_cancel_request',
      data: FormData.fromMap({
        'key': key,
        'iv': iv,
        'mentor_id': mentorId,
        'user_id': userId,
      }),
    );
    return MentorResponse.fromJson(response.data as Map<String, dynamic>);
  }

  // -------------------------------------------------------------------------
  // POST  MentorController/new_mentor_remove_request
  // -------------------------------------------------------------------------
  Future<MentorResponse> removeMentorship({
    required String key,
    required String iv,
    required String mentorId,
    required String userId,
  }) async {
    final response = await _dio.post(
      'MentorController/new_mentor_remove_request',
      data: FormData.fromMap({
        'key': key,
        'iv': iv,
        'mentor_id': mentorId,
        'user_id': userId,
      }),
    );
    return MentorResponse.fromJson(response.data as Map<String, dynamic>);
  }

  // -------------------------------------------------------------------------
  // GET  MentorController/new_rating_list
  // -------------------------------------------------------------------------
  Future<MentorRatingResponse> getMentorRatingList({
    required String key,
    required String iv,
    required String mentorId,
  }) async {
    final response = await _dio.get(
      'MentorController/new_rating_list',
      queryParameters: {
        'key': key,
        'iv': iv,
        'user_id': mentorId, // matches Kotlin: @Query("user_id") mentor_id
      },
    );
    return MentorRatingResponse.fromJson(response.data as Map<String, dynamic>);
  }

  // -------------------------------------------------------------------------
  // POST  MentorController/new_accept_mentor   (mentor side)
  // -------------------------------------------------------------------------
  Future<MentorHomeResponse> mentorAcceptRequest({
    required String token,
    required String key,
    required String iv,
    required String joinMentorshipId,
    required String mentorId,
    required String userId,
  }) async {
    final response = await _dio.post(
      'MentorController/new_accept_mentor',
      options: Options(headers: {'Authorization': token}),
      data: FormData.fromMap({
        'key': key,
        'iv': iv,
        'join_mentorship_id': joinMentorshipId,
        'mentor_id': mentorId,
        'user_id': userId,
      }),
    );
    return MentorHomeResponse.fromJson(response.data as Map<String, dynamic>);
  }

  // -------------------------------------------------------------------------
  // POST  MentorController/new_reject_mentor   (mentor side)
  // -------------------------------------------------------------------------
  Future<MentorHomeResponse> mentorRejectRequest({
    required String token,
    required String key,
    required String iv,
    required String joinMentorshipId,
    required String mentorId,
    required String userId,
  }) async {
    final response = await _dio.post(
      'MentorController/new_reject_mentor',
      options: Options(headers: {'Authorization': token}),
      data: FormData.fromMap({
        'key': key,
        'iv': iv,
        'join_mentorship_id': joinMentorshipId,
        'mentor_id': mentorId,
        'user_id': userId,
      }),
    );
    return MentorHomeResponse.fromJson(response.data as Map<String, dynamic>);
  }

  // -------------------------------------------------------------------------
  // POST  MentorController/new_add_mentor_rating   (user side)
  // -------------------------------------------------------------------------
  Future<MentorHomeResponse> mentorsAddRating({
    required String token,
    required String key,
    required String iv,
    required String mentorId,
    required String userId,
    required String rating,
    required String comment,
  }) async {
    final response = await _dio.post(
      'MentorController/new_add_mentor_rating',
      options: Options(headers: {'Authorization': token}),
      data: FormData.fromMap({
        'key': key,
        'iv': iv,
        'mentor_id': mentorId,
        'user_id': userId,
        'rating': rating,
        'comment': comment,
      }),
    );
    return MentorHomeResponse.fromJson(response.data as Map<String, dynamic>);
  }

  // -------------------------------------------------------------------------
  // GET  MentorController/new_mentor_mentees_list   (mentor see-all)
  // -------------------------------------------------------------------------
  Future<MentiesResponse> mentorSeeAll({
    required String key,
    required String iv,
    required String userId,
  }) async {
    final response = await _dio.get(
      'MentorController/new_mentor_mentees_list',
      queryParameters: {
        'key': key,
        'iv': iv,
        'user_id': userId,
      },
    );
    return MentiesResponse.fromJson(response.data as Map<String, dynamic>);
  }

  // -------------------------------------------------------------------------
  // GET  MentorController/new_mentor_chat_list_with_unread_count
  // -------------------------------------------------------------------------
  Future<MessageResponse> getMentorMessageList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    final response = await _dio.get(
      'MentorController/new_mentor_chat_list_with_unread_count',
      queryParameters: {
        'key': key,
        'iv': iv,
        'user_id': userId,
      },
    );
    return MessageResponse.fromJson(response.data as Map<String, dynamic>);
  }

  // -------------------------------------------------------------------------
  // GET  MentorController/new_mentor_mentor_chat_list_with_unread_count
  // -------------------------------------------------------------------------
  Future<MessageResponse> getMenteesMessageList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    final response = await _dio.get(
      'MentorController/new_mentor_mentor_chat_list_with_unread_count',
      queryParameters: {
        'key': key,
        'iv': iv,
        'user_id': userId,
      },
    );
    return MessageResponse.fromJson(response.data as Map<String, dynamic>);
  }
}

// ---------------------------------------------------------------------------
// Riverpod provider
// ---------------------------------------------------------------------------

@riverpod
MentorRepository mentorRepository(MentorRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return MentorRepository(dio);
}