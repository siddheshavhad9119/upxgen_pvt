import 'dart:io';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/challenge/data/models/challenge_models.dart';

import '../../data/repository/challenge_repository.dart';

part 'challenge_controller.g.dart';

// ---------------------------------------------------------------------------
// Challenge types list
// ---------------------------------------------------------------------------

@riverpod
class ChallengeTypeController extends _$ChallengeTypeController {
  @override
  FutureOr<ChallengeResponse?> build() => null;

  Future<void> load() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref.read(challengeRepositoryProvider).getChallengeTypeList(),
    );
  }
}

// ---------------------------------------------------------------------------
// Add challenge  (JSON body)
// ---------------------------------------------------------------------------

@riverpod
class AddChallengeController extends _$AddChallengeController {
  @override
  FutureOr<ChallengeResponse?> build() => null;

  Future<void> submit(ChallengeRequest request) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref.read(challengeRepositoryProvider).addChallenge(request),
    );
  }
}

// ---------------------------------------------------------------------------
// Add challenge  (multipart – file attachments)
// ---------------------------------------------------------------------------

@riverpod
class AddChallengeMultipartController
    extends _$AddChallengeMultipartController {
  @override
  FutureOr<ChallengeResponse?> build() => null;

  Future<void> submit({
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
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeRepositoryProvider)
          .addChallengeMultipart(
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
          ),
    );
  }
}

// ---------------------------------------------------------------------------
// Edit challenge
// ---------------------------------------------------------------------------

@riverpod
class EditChallengeController extends _$EditChallengeController {
  @override
  FutureOr<ChallengeResponse?> build() => null;

  Future<void> submit(EditChallengeRequest request) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref.read(challengeRepositoryProvider).editChallenge(request),
    );
  }
}

// ---------------------------------------------------------------------------
// Delete challenge document
// ---------------------------------------------------------------------------

@riverpod
class DeleteChallengeDocController extends _$DeleteChallengeDocController {
  @override
  FutureOr<ChallengeResponse?> build() => null;

  Future<void> delete({
    required String documentId,
    required String userId,
    required String challengeId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeRepositoryProvider)
          .deleteDocChallenge(
            documentId: documentId,
            userId: userId,
            challengeId: challengeId,
          ),
    );
  }
}

// ---------------------------------------------------------------------------
// Apply to challenge  (JSON body)
// ---------------------------------------------------------------------------

@riverpod
class ApplyChallengeController extends _$ApplyChallengeController {
  @override
  FutureOr<ChallengeResponse?> build() => null;

  Future<void> submit(ApplyChallengeRequest request) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref.read(challengeRepositoryProvider).addApplyChallenge(request),
    );
  }
}

// ---------------------------------------------------------------------------
// Apply to challenge  (multipart – file attachments)
// ---------------------------------------------------------------------------

@riverpod
class ApplyChallengeMultipartController
    extends _$ApplyChallengeMultipartController {
  @override
  FutureOr<ChallengeResponse?> build() => null;

  Future<void> submit({
    required String userId,
    required String challengeId,
    required String solution,
    required String description,
    required List<File> documents,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeRepositoryProvider)
          .addApplyChallengeMultipart(
            userId: userId,
            challengeId: challengeId,
            solution: solution,
            description: description,
            documents: documents,
          ),
    );
  }
}
