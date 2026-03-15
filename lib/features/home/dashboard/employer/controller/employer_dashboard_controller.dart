import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/home/dashboard/employer/data/repository/employer_dashboard_repository.dart';
import 'package:upxgen/features/home/dashboard/employer/data/model/home_response.dart';

part 'employer_dashboard_controller.g.dart';

/// State controller for the Employer Dashboard API.
///
/// Covers:
///   - [fetchDashboard] → GET CatalogController/manage_employer_dashboard_data
@riverpod
class EmployerDashboardController extends _$EmployerDashboardController {
  @override
  AsyncValue<HomeResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch employer dashboard
  // ---------------------------------------------------------------------------

  /// Fetches the full employer dashboard data.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(employerDashboardControllerProvider.notifier).fetchDashboard(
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
      final repo = ref.read(employerDashboardRepositoryProvider);
      return await repo.fetchEmprDashData(
        userId: userId,
        mainCategoryId: mainCategoryId,
        languageCode: languageCode,
      );
    });
  }
}