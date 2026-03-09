import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/community/data/community_model.dart';


part 'community_remote_datasource.g.dart';

/// Remote data-source for all CommunityController endpoints.
/// Mirrors the Kotlin Retrofit interface 1-to-1.
class CommunityRemoteDatasource {
  final Dio _dio;

  const CommunityRemoteDatasource(this._dio);

  // -------------------------------------------------------------------------
  // Join / Cancel community
  // -------------------------------------------------------------------------

  /// POST CommunityController/join_community
  Future<CommunityResponse> joinCommunity({
    required String userId,
    required String communityId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'CommunityController/join_community',
      data: FormData.fromMap({
        'user_id': userId,
        'community_id': communityId,
      }),
    );
    return CommunityResponse.fromJson(response.data!);
  }

  /// POST CommunityController/cancel_community
  Future<CommunityResponse> cancelCommunity({
    required String userId,
    required String communityId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'CommunityController/cancel_community',
      data: FormData.fromMap({
        'user_id': userId,
        'community_id': communityId,
      }),
    );
    return CommunityResponse.fromJson(response.data!);
  }

  // -------------------------------------------------------------------------
  // Community lists
  // -------------------------------------------------------------------------

  /// GET CommunityController/join_community_list?user_id=...
  Future<CommunityResponse> getCommunityList({required String userId}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'CommunityController/join_community_list',
      queryParameters: {'user_id': userId},
    );
    return CommunityResponse.fromJson(response.data!);
  }

  /// GET CommunityController/sub_community_list?community_id=...
  Future<SubCommunityResponse> getSubCommunityList({
    required String communityId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'CommunityController/sub_community_list',
      queryParameters: {'community_id': communityId},
    );
    return SubCommunityResponse.fromJson(response.data!);
  }

  // -------------------------------------------------------------------------
  // Questions
  // -------------------------------------------------------------------------

  /// GET CommunityController/question_list
  Future<QuestionResponse> getQuestionList({
    required String communityId,
    required String subCommunityId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'CommunityController/question_list',
      queryParameters: {
        'community_id': communityId,
        'sub_community_id': subCommunityId,
      },
    );
    return QuestionResponse.fromJson(response.data!);
  }

  /// POST CommunityController/add_question
  Future<QuestionResponse> addQuestion({
    required String userId,
    required String title,
    required String content,
    required String communityId,
    required String subCommunityId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'CommunityController/add_question',
      data: FormData.fromMap({
        'user_id': userId,
        'title': title,
        'content': content,
        'community_id': communityId,
        'sub_community_id': subCommunityId,
      }),
    );
    return QuestionResponse.fromJson(response.data!);
  }

  /// POST CommunityController/update_question
  Future<QuestionResponse> updateQuestion({
    required String userId,
    required String questionId,
    required String communityId,
    required String subCommunityId,
    required String title,
    required String content,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'CommunityController/update_question',
      data: FormData.fromMap({
        'user_id': userId,
        'question_id': questionId,
        'community_id': communityId,
        'sub_community_id': subCommunityId,
        'title': title,
        'content': content,
      }),
    );
    return QuestionResponse.fromJson(response.data!);
  }

  /// POST CommunityController/delete_question
  Future<QuestionResponse> deleteQuestion({
    required String userId,
    required String questionId,
    required String communityId,
    required String subCommunityId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'CommunityController/delete_question',
      data: FormData.fromMap({
        'user_id': userId,
        'question_id': questionId,
        'community_id': communityId,
        'sub_community_id': subCommunityId,
      }),
    );
    return QuestionResponse.fromJson(response.data!);
  }

  /// POST CommunityController/add_question_like
  ///
  /// [action] – "1" to like, "0" to unlike (mirrors Kotlin `is_like` field).
  Future<QuestionResponse> questionLike({
    required String userId,
    required String action,
    required String questionId,
    required String communityId,
    required String subCommunityId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'CommunityController/add_question_like',
      data: FormData.fromMap({
        'user_id': userId,
        'is_like': action,
        'question_id': questionId,
        'community_id': communityId,
        'sub_community_id': subCommunityId,
      }),
    );
    return QuestionResponse.fromJson(response.data!);
  }

  // -------------------------------------------------------------------------
  // Answers
  // -------------------------------------------------------------------------

  /// GET CommunityController/answer_list
  Future<AnswerResponse> getAnswerList({
    required String questionId,
    required String communityId,
    required String subCommunityId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'CommunityController/answer_list',
      queryParameters: {
        'question_id': questionId,
        'community_id': communityId,
        'sub_community_id': subCommunityId,
      },
    );
    return AnswerResponse.fromJson(response.data!);
  }

  /// POST CommunityController/add_answer
  Future<QuestionResponse> addAnswer({
    required String questionId,
    required String content,
    required String userId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'CommunityController/add_answer',
      data: FormData.fromMap({
        'question_id': questionId,
        'content': content,
        'user_id': userId,
      }),
    );
    return QuestionResponse.fromJson(response.data!);
  }

  /// POST CommunityController/update_answer
  Future<QuestionResponse> editAnswer({
    required String answerId,
    required String questionId,
    required String content,
    required String userId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'CommunityController/update_answer',
      data: FormData.fromMap({
        'answer_id': answerId,
        'question_id': questionId,
        'content': content,
        'user_id': userId,
      }),
    );
    return QuestionResponse.fromJson(response.data!);
  }

  /// POST CommunityController/delete_answer
  Future<QuestionResponse> deleteAnswer({
    required String answerId,
    required String questionId,
    required String userId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'CommunityController/delete_answer',
      data: FormData.fromMap({
        'answer_id': answerId,
        'question_id': questionId,
        'user_id': userId,
      }),
    );
    return QuestionResponse.fromJson(response.data!);
  }

  // -------------------------------------------------------------------------
  // Comments
  // -------------------------------------------------------------------------

  /// GET CommunityController/comment_list
  Future<QCommentResponse> getCommentList({
    required String userId,
    required String questionId,
    required String answerId,
    required String communityId,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'CommunityController/comment_list',
      queryParameters: {
        'user_id': userId,
        'question_id': questionId,
        'answer_id': answerId,
        'community_id': communityId,
      },
    );
    return QCommentResponse.fromJson(response.data!);
  }

  /// POST CommunityController/add_comment
  Future<QCommentResponse> addComment({
    required String questionId,
    required String answerId,
    required String userId,
    required String content,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'CommunityController/add_comment',
      data: FormData.fromMap({
        'question_id': questionId,
        'answer_id': answerId,
        'user_id': userId,
        'content': content,
      }),
    );
    return QCommentResponse.fromJson(response.data!);
  }

  /// POST CommunityController/add_comment_like
  Future<QCommentResponse> commentLike({
    required String commentId,
    required String questionId,
    required String answerId,
    required String userId,
    required String communityId,
    required String subCommunityId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'CommunityController/add_comment_like',
      data: FormData.fromMap({
        'comment_id': commentId,
        'question_id': questionId,
        'answer_id': answerId,
        'user_id': userId,
        'community_id': communityId,
        'sub_community_id': subCommunityId,
      }),
    );
    return QCommentResponse.fromJson(response.data!);
  }

  /// POST CommunityController/add_comment_reply
  Future<QCommentResponse> commentReply({
    required String questionId,
    required String answerId,
    required String userId,
    required String parentCommentId,
    required String content,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'CommunityController/add_comment_reply',
      data: FormData.fromMap({
        'question_id': questionId,
        'answer_id': answerId,
        'user_id': userId,
        'parent_comment_id': parentCommentId,
        'content': content,
      }),
    );
    return QCommentResponse.fromJson(response.data!);
  }

  /// POST CommunityController/delete_comment
  Future<QCommentResponse> commentDelete({
    required String questionId,
    required String answerId,
    required String userId,
    required String commentId,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      'CommunityController/delete_comment',
      data: FormData.fromMap({
        'question_id': questionId,
        'answer_id': answerId,
        'user_id': userId,
        'comment_id': commentId,
      }),
    );
    return QCommentResponse.fromJson(response.data!);
  }
}

// ---------------------------------------------------------------------------
// Riverpod provider
// ---------------------------------------------------------------------------

@riverpod
CommunityRemoteDatasource communityRemoteDatasource(
    CommunityRemoteDatasourceRef ref,
    ) {
  final dio = ref.watch(dioClientProvider);
  return CommunityRemoteDatasource(dio);
}