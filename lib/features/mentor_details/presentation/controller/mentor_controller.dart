import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../common/chat/data/models/chat_models.dart';
import '../../data/models/mentor_models.dart';
import '../../data/repository/mentor_repository.dart';

part 'mentor_controller.g.dart';

// ---------------------------------------------------------------------------
// Mentor List
// ---------------------------------------------------------------------------

@riverpod
class MentorListController extends _$MentorListController {
  @override
  FutureOr<List<MentorDatas>> build() => [];

  Future<void> fetchMentorList({
    required String key,
    required String iv,
    required String userId,
    required String mainCategoryId,
    required String stateId,
    required String districtId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(mentorRepositoryProvider);
      final res = await repo.getMentorList(
        key: key,
        iv: iv,
        userId: userId,
        mainCategoryId: mainCategoryId,
        stateId: stateId,
        districtId: districtId,
      );
      return res.data;
    });
  }
}

// ---------------------------------------------------------------------------
// Mentor Details
// ---------------------------------------------------------------------------

@riverpod
class MentorDetailsController extends _$MentorDetailsController {
  @override
  FutureOr<MentorDatas?> build() => null;

  Future<void> fetchMentorDetails({
    required String key,
    required String iv,
    required String mentorId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(mentorRepositoryProvider);
      final res = await repo.getMentorDetails(
        key: key,
        iv: iv,
        mentorId: mentorId,
        userId: userId,
      );
      return res.data.isNotEmpty ? res.data.first : null;
    });
  }
}

// ---------------------------------------------------------------------------
// Send Mentor Request
// ---------------------------------------------------------------------------

@riverpod
class SendMentorRequestController extends _$SendMentorRequestController {
  @override
  FutureOr<MentorResponse?> build() => null;

  Future<void> sendRequest({
    required String key,
    required String iv,
    required String mentorId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return ref.read(mentorRepositoryProvider).sendMentorRequest(
        key: key,
        iv: iv,
        mentorId: mentorId,
        userId: userId,
      );
    });
  }
}

// ---------------------------------------------------------------------------
// Cancel Mentor Request
// ---------------------------------------------------------------------------

@riverpod
class CancelMentorRequestController extends _$CancelMentorRequestController {
  @override
  FutureOr<MentorResponse?> build() => null;

  Future<void> cancelRequest({
    required String key,
    required String iv,
    required String mentorId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return ref.read(mentorRepositoryProvider).cancelMentorRequest(
        key: key,
        iv: iv,
        mentorId: mentorId,
        userId: userId,
      );
    });
  }
}

// ---------------------------------------------------------------------------
// Remove Mentorship
// ---------------------------------------------------------------------------

@riverpod
class RemoveMentorshipController extends _$RemoveMentorshipController {
  @override
  FutureOr<MentorResponse?> build() => null;

  Future<void> removeMentorship({
    required String key,
    required String iv,
    required String mentorId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return ref.read(mentorRepositoryProvider).removeMentorship(
        key: key,
        iv: iv,
        mentorId: mentorId,
        userId: userId,
      );
    });
  }
}

// ---------------------------------------------------------------------------
// Mentor Rating List
// ---------------------------------------------------------------------------

@riverpod
class MentorRatingListController extends _$MentorRatingListController {
  @override
  FutureOr<List<RatingData>> build() => [];

  Future<void> fetchRatingList({
    required String key,
    required String iv,
    required String mentorId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final res = await ref.read(mentorRepositoryProvider).getMentorRatingList(
        key: key,
        iv: iv,
        mentorId: mentorId,
      );
      return res.data;
    });
  }
}

// ---------------------------------------------------------------------------
// Mentor Accept Request  (mentor side)
// ---------------------------------------------------------------------------

@riverpod
class MentorAcceptController extends _$MentorAcceptController {
  @override
  FutureOr<MentorHomeResponse?> build() => null;

  Future<void> acceptRequest({
    required String token,
    required String key,
    required String iv,
    required String joinMentorshipId,
    required String mentorId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return ref.read(mentorRepositoryProvider).mentorAcceptRequest(
        token: token,
        key: key,
        iv: iv,
        joinMentorshipId: joinMentorshipId,
        mentorId: mentorId,
        userId: userId,
      );
    });
  }
}

// ---------------------------------------------------------------------------
// Mentor Reject Request  (mentor side)
// ---------------------------------------------------------------------------

@riverpod
class MentorRejectController extends _$MentorRejectController {
  @override
  FutureOr<MentorHomeResponse?> build() => null;

  Future<void> rejectRequest({
    required String token,
    required String key,
    required String iv,
    required String joinMentorshipId,
    required String mentorId,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return ref.read(mentorRepositoryProvider).mentorRejectRequest(
        token: token,
        key: key,
        iv: iv,
        joinMentorshipId: joinMentorshipId,
        mentorId: mentorId,
        userId: userId,
      );
    });
  }
}

// ---------------------------------------------------------------------------
// Add Rating  (user side)
// ---------------------------------------------------------------------------

@riverpod
class AddMentorRatingController extends _$AddMentorRatingController {
  @override
  FutureOr<MentorHomeResponse?> build() => null;

  Future<void> addRating({
    required String token,
    required String key,
    required String iv,
    required String mentorId,
    required String userId,
    required String rating,
    required String comment,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return ref.read(mentorRepositoryProvider).mentorsAddRating(
        token: token,
        key: key,
        iv: iv,
        mentorId: mentorId,
        userId: userId,
        rating: rating,
        comment: comment,
      );
    });
  }
}

// ---------------------------------------------------------------------------
// Mentor See-All Mentees
// ---------------------------------------------------------------------------

@riverpod
class MentorSeeAllController extends _$MentorSeeAllController {
  @override
  FutureOr<List<MentiesData>> build() => [];

  Future<void> fetchMenteesList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final res = await ref.read(mentorRepositoryProvider).mentorSeeAll(
        key: key,
        iv: iv,
        userId: userId,
      );
      return res.data;
    });
  }
}

// ---------------------------------------------------------------------------
// Mentor Message List  (mentor's chat conversations)
// ---------------------------------------------------------------------------

@riverpod
class MentorMessageListController extends _$MentorMessageListController {
  @override
  FutureOr<List<MessageData>> build() => [];

  Future<void> fetchMessageList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final res = await ref.read(mentorRepositoryProvider).getMentorMessageList(
        key: key,
        iv: iv,
        userId: userId,
      );
      return res.data;
    });
  }
}

// ---------------------------------------------------------------------------
// Mentees Message List  (mentee's chat conversations)
// ---------------------------------------------------------------------------

@riverpod
class MenteesMessageListController extends _$MenteesMessageListController {
  @override
  FutureOr<List<MessageData>> build() => [];

  Future<void> fetchMessageList({
    required String key,
    required String iv,
    required String userId,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final res = await ref
          .read(mentorRepositoryProvider)
          .getMenteesMessageList(
        key: key,
        iv: iv,
        userId: userId,
      );
      return res.data;
    });
  }
}