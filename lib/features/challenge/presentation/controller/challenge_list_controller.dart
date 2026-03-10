import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/challenge/data/challengeModels/challenge_list_models.dart';
import '../../data/challenge_repository/challenge_list_repository.dart';


part 'challenge_list_controller.g.dart';

// ---------------------------------------------------------------------------
// Challenge list
// ---------------------------------------------------------------------------

@riverpod
class ChallengeListController extends _$ChallengeListController {
  @override
  FutureOr<ChallengeListResponse?> build() => null;

  Future<void> load({
    required String challengeTypeId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(challengeListRepositoryProvider).getChallengeList(
        challengeTypeId: challengeTypeId,
        userId: userId,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Delete challenge
// Separate controller so delete state doesn't affect list state.
// After a successful delete, call ChallengeListController.load() to refresh.
// ---------------------------------------------------------------------------

@riverpod
class DeleteChallengeController extends _$DeleteChallengeController {
  @override
  FutureOr<ChallengeListResponse?> build() => null;

  Future<void> delete({
    required String challengeId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(challengeListRepositoryProvider).deleteChallenge(
        challengeId: challengeId,
        userId: userId,
      ),
    );
  }
}