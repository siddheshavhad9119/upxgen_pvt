import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/challenge_flow_models.dart';
import '../../data/repository/challenge_flow_repository.dart';

part 'challenge_flow_controller.g.dart';

// ---------------------------------------------------------------------------
// Employer – posted / applied list & details
// ---------------------------------------------------------------------------

@riverpod
class EmployerAppliedListController extends _$EmployerAppliedListController {
  @override
  FutureOr<AppliedResponse?> build() => null;

  Future<void> load({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .getEmployerAppliedChallengeList(userId: userId),
    );
  }
}

@riverpod
class EmployerAppliedDetailsController
    extends _$EmployerAppliedDetailsController {
  @override
  FutureOr<AppliedResponse?> build() => null;

  Future<void> load({
    required String challengeId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .getAppliedChallengeDetails(challengeId: challengeId, userId: userId),
    );
  }
}

@riverpod
class AppliedApplicantDetailsController
    extends _$AppliedApplicantDetailsController {
  @override
  FutureOr<ApplicantResponse?> build() => null;

  Future<void> load({
    required String applicantUserId,
    required String challengeId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .getAppliedApplicantDetails(
            applicantUserId: applicantUserId,
            challengeId: challengeId,
          ),
    );
  }
}

// ---------------------------------------------------------------------------
// Employee – applied challenges list & details
// ---------------------------------------------------------------------------

@riverpod
class EmployeeAppliedListController extends _$EmployeeAppliedListController {
  @override
  FutureOr<AppliedResponse?> build() => null;

  Future<void> load({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .getEmployeeAppliedChallengeList(userId: userId),
    );
  }
}

@riverpod
class EmployeeAppliedDetailsController
    extends _$EmployeeAppliedDetailsController {
  @override
  FutureOr<AppliedResponse?> build() => null;

  Future<void> load({
    required String challengeId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .getEmployeeAppliedChallengeDetails(
            challengeId: challengeId,
            userId: userId,
          ),
    );
  }
}

@riverpod
class EmployeeAppliedApplicantController
    extends _$EmployeeAppliedApplicantController {
  @override
  FutureOr<ApplicantResponse?> build() => null;

  Future<void> load({
    required String challengeId,
    required String applicantUserId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .getAppliedChallengeApplicantDetails(
            challengeId: challengeId,
            applicantUserId: applicantUserId,
          ),
    );
  }
}

// ---------------------------------------------------------------------------
// Employer – ongoing challenges
// ---------------------------------------------------------------------------

@riverpod
class EmployerOngoingListController extends _$EmployerOngoingListController {
  @override
  FutureOr<AppliedResponse?> build() => null;

  Future<void> load({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .getOngoingChallengeList(userId: userId),
    );
  }
}

@riverpod
class EmployerOngoingDetailsController
    extends _$EmployerOngoingDetailsController {
  @override
  FutureOr<AppliedResponse?> build() => null;

  Future<void> load({
    required String challengeId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .getOngoingChallengeDetails(challengeId: challengeId, userId: userId),
    );
  }
}

@riverpod
class EmployerOngoingApplicantController
    extends _$EmployerOngoingApplicantController {
  @override
  FutureOr<ApplicantResponse?> build() => null;

  Future<void> load({
    required String challengeId,
    required String applicantUserId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .getOngoingChallengeApplicantDetails(
            challengeId: challengeId,
            applicantUserId: applicantUserId,
          ),
    );
  }
}

// ---------------------------------------------------------------------------
// Employee – ongoing challenges
// ---------------------------------------------------------------------------

@riverpod
class EmployeeOngoingListController extends _$EmployeeOngoingListController {
  @override
  FutureOr<OngoingChallengeResponse?> build() => null;

  Future<void> load({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .getEmployeeOngoingChallengeList(userId: userId),
    );
  }
}

@riverpod
class EmployeeOngoingDetailsController
    extends _$EmployeeOngoingDetailsController {
  @override
  FutureOr<OngoingChallengeResponse?> build() => null;

  Future<void> load({
    required String userId,
    required String challengeId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .getEmployeeOngoingChallengeDetails(
            userId: userId,
            challengeId: challengeId,
          ),
    );
  }
}

@riverpod
class EmployeeOngoingApplicantController
    extends _$EmployeeOngoingApplicantController {
  @override
  FutureOr<ApplicantResponse?> build() => null;

  Future<void> load({
    required String applicantUserId,
    required String challengeId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .getEmployeeOngoingApplicantDetails(
            applicantUserId: applicantUserId,
            challengeId: challengeId,
          ),
    );
  }
}

// ---------------------------------------------------------------------------
// Actions – accept / reject / review document
// ---------------------------------------------------------------------------

@riverpod
class ChallengeActionController extends _$ChallengeActionController {
  @override
  FutureOr<AppliedResponse?> build() => null;

  Future<void> accept({
    required String applyChallengeId,
    required String appliedUserId,
    required String userId,
    required String challengeId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .acceptChallenge(
            applyChallengeId: applyChallengeId,
            appliedUserId: appliedUserId,
            userId: userId,
            challengeId: challengeId,
          ),
    );
  }

  Future<void> reject({
    required String applyChallengeId,
    required String appliedUserId,
    required String userId,
    required String challengeId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .rejectChallenge(
            applyChallengeId: applyChallengeId,
            appliedUserId: appliedUserId,
            userId: userId,
            challengeId: challengeId,
          ),
    );
  }

  Future<void> reviewDocument({
    required String applyChallengeId,
    required String appliedUserId,
    required String userId,
    required String challengeId,
    required String documentId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .reviewDocument(
            applyChallengeId: applyChallengeId,
            appliedUserId: appliedUserId,
            userId: userId,
            challengeId: challengeId,
            documentId: documentId,
          ),
    );
  }
}

// ---------------------------------------------------------------------------
// Final submission actions – submit / accept / reject / rating
// ---------------------------------------------------------------------------

@riverpod
class ChallengeFinalActionController extends _$ChallengeFinalActionController {
  @override
  FutureOr<OngoingChallengeResponse?> build() => null;

  Future<void> finalSubmit({
    required String userId,
    required String employerId,
    required String challengeId,
    required String applyChallengeId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .finalSubmitChallenge(
            userId: userId,
            employerId: employerId,
            challengeId: challengeId,
            applyChallengeId: applyChallengeId,
          ),
    );
  }

  Future<void> finalAccept({
    required String applicantId,
    required String userId,
    required String challengeId,
    required String applyChallengeId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .finalAcceptChallenge(
            applicantId: applicantId,
            userId: userId,
            challengeId: challengeId,
            applyChallengeId: applyChallengeId,
          ),
    );
  }

  Future<void> finalReject({
    required String applicantId,
    required String userId,
    required String challengeId,
    required String applyChallengeId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .finalRejectChallenge(
            applicantId: applicantId,
            userId: userId,
            challengeId: challengeId,
            applyChallengeId: applyChallengeId,
          ),
    );
  }

  Future<void> addRating({
    required String ratedTo,
    required String userId,
    required String challengeId,
    required String applyChallengeId,
    required int rating,
    required String comment,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .addRating(
            ratedTo: ratedTo,
            userId: userId,
            challengeId: challengeId,
            applyChallengeId: applyChallengeId,
            rating: rating,
            comment: comment,
          ),
    );
  }
}

// ---------------------------------------------------------------------------
// Closed / completed challenges
// ---------------------------------------------------------------------------

@riverpod
class ClosedChallengeListController extends _$ClosedChallengeListController {
  @override
  FutureOr<ClosedChallengeResponse?> build() => null;

  Future<void> load({required String userId}) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .getClosedChallengeList(userId: userId),
    );
  }
}

@riverpod
class ClosedChallengeDetailsController
    extends _$ClosedChallengeDetailsController {
  @override
  FutureOr<ClosedChallengeResponse?> build() => null;

  Future<void> load({
    required String challengeId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(
      () => ref
          .read(challengeFlowRepositoryProvider)
          .getClosedChallengeDetails(challengeId: challengeId, userId: userId),
    );
  }
}
