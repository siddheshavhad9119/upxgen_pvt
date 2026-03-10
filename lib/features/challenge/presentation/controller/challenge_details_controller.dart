import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/challengeModels/challenge_details_models.dart';
import '../../data/challenge_repository/challenge_details_repository.dart';

part 'challenge_details_controller.g.dart';

@riverpod
class ChallengeDetailsController extends _$ChallengeDetailsController {
  @override
  FutureOr<ChallengeDetailsResponse?> build() => null;

  Future<void> load({
    required String challengeId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
          () => ref.read(challengeDetailsRepositoryProvider).getChallengeDetails(
        challengeId: challengeId,
        userId: userId,
      ),
    );
  }
}