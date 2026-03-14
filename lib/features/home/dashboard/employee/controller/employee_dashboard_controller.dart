import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/home/dashboard/employee/data/repository/employee_dashboard_repository.dart';
import 'package:upxgen/features/home/dashboard/employee/data/model/emp_home_response.dart';

part 'employee_dashboard_controller.g.dart';

/// State controller for the Employee/Intern Dashboard API.
///
/// Covers:
///   - [fetchDashboard] → GET CatalogController/manage_employee_dashboard_data
@riverpod
class EmployeeDashboardController extends _$EmployeeDashboardController {
  @override
  AsyncValue<EmpHomeResponse?> build() => const AsyncValue.data(null);

  // ---------------------------------------------------------------------------
  // Fetch employee dashboard
  // ---------------------------------------------------------------------------

  /// Fetches the full employee/intern dashboard data.
  ///
  /// Usage in UI:
  /// ```dart
  /// await ref.read(employeeDashboardControllerProvider.notifier).fetchDashboard(
  ///   userId: loginData.id,
  ///   mainCategoryId: '1',
  ///   languageCode: 'en',
  ///   keyword: '',
  /// );
  /// ```
  Future<void> fetchDashboard({
    required String userId,
    required String mainCategoryId,
    required String languageCode,
    required String keyword,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final repo = ref.read(employeeDashboardRepositoryProvider);
      return await repo.fetchEmpDashData(
        userId: userId,
        mainCategoryId: mainCategoryId,
        languageCode: languageCode,
        keyword: keyword,
      );
    });
  }
}