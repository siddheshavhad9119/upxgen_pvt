import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/community/data/models/community_model.dart';
import 'package:upxgen/features/community/data/repository/community_repository.dart';

part 'community_controller.g.dart';

// ---------------------------------------------------------------------------
// Community list  (joined communities for a user)
// ---------------------------------------------------------------------------

@riverpod
class CommunityListController extends _$CommunityListController {
  @override
  FutureOr<CommunityResponse?> build() => null;

  Future<void> load({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(communityRepositoryProvider)
          .getCommunityList(userId: userId),
    );
  }

  Future<void> join({
    required String userId,
    required String communityId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(communityRepositoryProvider)
          .joinCommunity(userId: userId, communityId: communityId),
    );
  }

  Future<void> cancel({
    required String userId,
    required String communityId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(communityRepositoryProvider)
          .cancelCommunity(userId: userId, communityId: communityId),
    );
  }
}

// ---------------------------------------------------------------------------
// Sub-community list
// ---------------------------------------------------------------------------

@riverpod
class SubCommunityListController extends _$SubCommunityListController {
  @override
  FutureOr<SubCommunityResponse?> build() => null;

  Future<void> load({required String communityId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(communityRepositoryProvider)
          .getSubCommunityList(communityId: communityId),
    );
  }
}

// ---------------------------------------------------------------------------
// Question list
// ---------------------------------------------------------------------------

@riverpod
class QuestionListController extends _$QuestionListController {
  @override
  FutureOr<QuestionResponse?> build() => null;

  Future<void> load({
    required String communityId,
    required String subCommunityId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(communityRepositoryProvider)
          .getQuestionList(
            communityId: communityId,
            subCommunityId: subCommunityId,
          ),
    );
  }

  Future<void> addQuestion({
    required String userId,
    required String title,
    required String content,
    required String communityId,
    required String subCommunityId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(communityRepositoryProvider)
          .addQuestion(
            userId: userId,
            title: title,
            content: content,
            communityId: communityId,
            subCommunityId: subCommunityId,
          ),
    );
  }

  Future<void> updateQuestion({
    required String userId,
    required String questionId,
    required String communityId,
    required String subCommunityId,
    required String title,
    required String content,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(communityRepositoryProvider)
          .updateQuestion(
            userId: userId,
            questionId: questionId,
            communityId: communityId,
            subCommunityId: subCommunityId,
            title: title,
            content: content,
          ),
    );
  }

  Future<void> deleteQuestion({
    required String userId,
    required String questionId,
    required String communityId,
    required String subCommunityId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(communityRepositoryProvider)
          .deleteQuestion(
            userId: userId,
            questionId: questionId,
            communityId: communityId,
            subCommunityId: subCommunityId,
          ),
    );
  }

  /// [action] – "1" like / "0" unlike.
  Future<void> toggleLike({
    required String userId,
    required String action,
    required String questionId,
    required String communityId,
    required String subCommunityId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(communityRepositoryProvider)
          .questionLike(
            userId: userId,
            action: action,
            questionId: questionId,
            communityId: communityId,
            subCommunityId: subCommunityId,
          ),
    );
  }
}

// ---------------------------------------------------------------------------
// Answer list  – READ only (typed to AnswerResponse)
// ---------------------------------------------------------------------------

@riverpod
class AnswerListController extends _$AnswerListController {
  @override
  FutureOr<AnswerResponse?> build() => null;

  Future<void> load({
    required String questionId,
    required String communityId,
    required String subCommunityId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(communityRepositoryProvider)
          .getAnswerList(
            questionId: questionId,
            communityId: communityId,
            subCommunityId: subCommunityId,
          ),
    );
  }
}

// ---------------------------------------------------------------------------
// Answer mutation controller – ADD / EDIT / DELETE
// Server returns QuestionResponse for all three, so typed accordingly.
// ---------------------------------------------------------------------------

@riverpod
class AnswerMutationController extends _$AnswerMutationController {
  @override
  FutureOr<QuestionResponse?> build() => null;

  Future<void> addAnswer({
    required String questionId,
    required String content,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(communityRepositoryProvider)
          .addAnswer(questionId: questionId, content: content, userId: userId),
    );
  }

  Future<void> editAnswer({
    required String answerId,
    required String questionId,
    required String content,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(communityRepositoryProvider)
          .editAnswer(
            answerId: answerId,
            questionId: questionId,
            content: content,
            userId: userId,
          ),
    );
  }

  Future<void> deleteAnswer({
    required String answerId,
    required String questionId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(communityRepositoryProvider)
          .deleteAnswer(
            answerId: answerId,
            questionId: questionId,
            userId: userId,
          ),
    );
  }
}

// ---------------------------------------------------------------------------
// Comment list
// ---------------------------------------------------------------------------

@riverpod
class CommentListController extends _$CommentListController {
  @override
  FutureOr<QCommentResponse?> build() => null;

  Future<void> load({
    required String userId,
    required String questionId,
    required String answerId,
    required String communityId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(communityRepositoryProvider)
          .getCommentList(
            userId: userId,
            questionId: questionId,
            answerId: answerId,
            communityId: communityId,
          ),
    );
  }

  Future<void> addComment({
    required String questionId,
    required String answerId,
    required String userId,
    required String content,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(communityRepositoryProvider)
          .addComment(
            questionId: questionId,
            answerId: answerId,
            userId: userId,
            content: content,
          ),
    );
  }

  Future<void> toggleLike({
    required String commentId,
    required String questionId,
    required String answerId,
    required String userId,
    required String communityId,
    required String subCommunityId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(communityRepositoryProvider)
          .commentLike(
            commentId: commentId,
            questionId: questionId,
            answerId: answerId,
            userId: userId,
            communityId: communityId,
            subCommunityId: subCommunityId,
          ),
    );
  }

  Future<void> addReply({
    required String questionId,
    required String answerId,
    required String userId,
    required String parentCommentId,
    required String content,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(communityRepositoryProvider)
          .commentReply(
            questionId: questionId,
            answerId: answerId,
            userId: userId,
            parentCommentId: parentCommentId,
            content: content,
          ),
    );
  }

  Future<void> deleteComment({
    required String questionId,
    required String answerId,
    required String userId,
    required String commentId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(communityRepositoryProvider)
          .commentDelete(
            questionId: questionId,
            answerId: answerId,
            userId: userId,
            commentId: commentId,
          ),
    );
  }
}
