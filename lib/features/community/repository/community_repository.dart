import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/community/data/community_model.dart';
import 'package:upxgen/features/community/data/community_remote_datasource.dart';


part 'community_repository.g.dart';

class CommunityRepository {
  final CommunityRemoteDatasource _remote;

  const CommunityRepository(this._remote);

  // -------------------------------------------------------------------------
  // Helper
  // -------------------------------------------------------------------------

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
  // Community
  // -------------------------------------------------------------------------

  Future<CommunityResponse> joinCommunity({
    required String userId,
    required String communityId,
  }) =>
      _guard(() => _remote.joinCommunity(
        userId: userId,
        communityId: communityId,
      ));

  Future<CommunityResponse> cancelCommunity({
    required String userId,
    required String communityId,
  }) =>
      _guard(() => _remote.cancelCommunity(
        userId: userId,
        communityId: communityId,
      ));

  Future<CommunityResponse> getCommunityList({required String userId}) =>
      _guard(() => _remote.getCommunityList(userId: userId));

  Future<SubCommunityResponse> getSubCommunityList({
    required String communityId,
  }) =>
      _guard(() => _remote.getSubCommunityList(communityId: communityId));

  // -------------------------------------------------------------------------
  // Questions
  // -------------------------------------------------------------------------

  Future<QuestionResponse> getQuestionList({
    required String communityId,
    required String subCommunityId,
  }) =>
      _guard(() => _remote.getQuestionList(
        communityId: communityId,
        subCommunityId: subCommunityId,
      ));

  Future<QuestionResponse> addQuestion({
    required String userId,
    required String title,
    required String content,
    required String communityId,
    required String subCommunityId,
  }) =>
      _guard(() => _remote.addQuestion(
        userId: userId,
        title: title,
        content: content,
        communityId: communityId,
        subCommunityId: subCommunityId,
      ));

  Future<QuestionResponse> updateQuestion({
    required String userId,
    required String questionId,
    required String communityId,
    required String subCommunityId,
    required String title,
    required String content,
  }) =>
      _guard(() => _remote.updateQuestion(
        userId: userId,
        questionId: questionId,
        communityId: communityId,
        subCommunityId: subCommunityId,
        title: title,
        content: content,
      ));

  Future<QuestionResponse> deleteQuestion({
    required String userId,
    required String questionId,
    required String communityId,
    required String subCommunityId,
  }) =>
      _guard(() => _remote.deleteQuestion(
        userId: userId,
        questionId: questionId,
        communityId: communityId,
        subCommunityId: subCommunityId,
      ));

  /// [action] – "1" like / "0" unlike.
  Future<QuestionResponse> questionLike({
    required String userId,
    required String action,
    required String questionId,
    required String communityId,
    required String subCommunityId,
  }) =>
      _guard(() => _remote.questionLike(
        userId: userId,
        action: action,
        questionId: questionId,
        communityId: communityId,
        subCommunityId: subCommunityId,
      ));

  // -------------------------------------------------------------------------
  // Answers
  // -------------------------------------------------------------------------

  Future<AnswerResponse> getAnswerList({
    required String questionId,
    required String communityId,
    required String subCommunityId,
  }) =>
      _guard(() => _remote.getAnswerList(
        questionId: questionId,
        communityId: communityId,
        subCommunityId: subCommunityId,
      ));

  Future<QuestionResponse> addAnswer({
    required String questionId,
    required String content,
    required String userId,
  }) =>
      _guard(() => _remote.addAnswer(
        questionId: questionId,
        content: content,
        userId: userId,
      ));

  Future<QuestionResponse> editAnswer({
    required String answerId,
    required String questionId,
    required String content,
    required String userId,
  }) =>
      _guard(() => _remote.editAnswer(
        answerId: answerId,
        questionId: questionId,
        content: content,
        userId: userId,
      ));

  Future<QuestionResponse> deleteAnswer({
    required String answerId,
    required String questionId,
    required String userId,
  }) =>
      _guard(() => _remote.deleteAnswer(
        answerId: answerId,
        questionId: questionId,
        userId: userId,
      ));

  // -------------------------------------------------------------------------
  // Comments
  // -------------------------------------------------------------------------

  Future<QCommentResponse> getCommentList({
    required String userId,
    required String questionId,
    required String answerId,
    required String communityId,
  }) =>
      _guard(() => _remote.getCommentList(
        userId: userId,
        questionId: questionId,
        answerId: answerId,
        communityId: communityId,
      ));

  Future<QCommentResponse> addComment({
    required String questionId,
    required String answerId,
    required String userId,
    required String content,
  }) =>
      _guard(() => _remote.addComment(
        questionId: questionId,
        answerId: answerId,
        userId: userId,
        content: content,
      ));

  Future<QCommentResponse> commentLike({
    required String commentId,
    required String questionId,
    required String answerId,
    required String userId,
    required String communityId,
    required String subCommunityId,
  }) =>
      _guard(() => _remote.commentLike(
        commentId: commentId,
        questionId: questionId,
        answerId: answerId,
        userId: userId,
        communityId: communityId,
        subCommunityId: subCommunityId,
      ));

  Future<QCommentResponse> commentReply({
    required String questionId,
    required String answerId,
    required String userId,
    required String parentCommentId,
    required String content,
  }) =>
      _guard(() => _remote.commentReply(
        questionId: questionId,
        answerId: answerId,
        userId: userId,
        parentCommentId: parentCommentId,
        content: content,
      ));

  Future<QCommentResponse> commentDelete({
    required String questionId,
    required String answerId,
    required String userId,
    required String commentId,
  }) =>
      _guard(() => _remote.commentDelete(
        questionId: questionId,
        answerId: answerId,
        userId: userId,
        commentId: commentId,
      ));
}

// ---------------------------------------------------------------------------
// Riverpod provider
// ---------------------------------------------------------------------------

@riverpod
CommunityRepository communityRepository(CommunityRepositoryRef ref) {
  return CommunityRepository(
    ref.watch(communityRemoteDatasourceProvider),
  );
}