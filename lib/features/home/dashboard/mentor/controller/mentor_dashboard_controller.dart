import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/home/dashboard/mentor/data/model/mentor_home_response.dart';
import 'package:upxgen/features/home/dashboard/mentor/data/repository/mentor_dashboard_repository.dart';

part 'mentor_dashboard_controller.g.dart';

/// State controller for the Mentor Dashboard API.
///
/// Covers:
///   - [fetchDashboard] → GET MentorController/manage_mentor_dashboard_data
@riverpod
class MentorDashboardController extends _$MentorDashboardController {
  @override
  AsyncValue<MentorHomeResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch mentor dashboard
  // ---------------------------------------------------------------------------

  /// Fetches the full mentor dashboard data.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(mentorDashboardControllerProvider.notifier).fetchDashboard(
  ///   userId: loginData.id,
  ///   mainCategoryId: '1',
  ///   languageCode: 'en',
  /// );
  /// ```
  Future<void> fetchDashboard({
    required String userId,
    required String mainCategoryId,
    required String languageCode,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(mentorDashboardRepositoryProvider);
      return await repo.fetchMentorDashData(
        userId: userId,
        mainCategoryId: mainCategoryId,
        languageCode: languageCode,
      );
    });
  }
}