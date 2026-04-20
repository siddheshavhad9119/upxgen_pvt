// lib/core/utils/role_utils.dart
//
// Single source of truth for role resolution.
// Translates Kotlin AppRole strings ↔ Flutter enum ↔ GoRouter path.
//
// Kotlin stores these exact strings in SharedPrefs (key: 'app_role'):
//   "Find Job"        → intern
//   "Hire Top Talent" → employer
//   "Mentor"          → mentor

// ignore_for_file: constant_identifier_names

enum AppUserRole { intern, employer, mentor }

class RoleUtils {
  RoleUtils._();

  // ── Exact Kotlin AppRole string values stored in SharedPrefs ──────────────
  static const String ROLE_INTERN   = 'Find Job';
  static const String ROLE_EMPLOYER = 'Hire Top Talent';
  static const String ROLE_MENTOR   = 'Mentor';

  // ── Backend roleId values (matches RoleSelectedActivity.setupRoles()) ─────
  static const int ROLE_ID_INTERN    = 1;
  static const int ROLE_ID_EMPLOYER  = 2;
  static const int ROLE_ID_MENTOR    = 3;
  static const int ROLE_ID_VOLUNTEER = 4;

  /// Converts ANY appRole string → AppUserRole enum.
  /// Handles Kotlin raw values, lowercase Flutter values, API response values.
  static AppUserRole fromString(String raw) {
    switch (raw.trim().toLowerCase()) {
      case 'hire top talent':
      case 'employer':
        return AppUserRole.employer;
      case 'mentor':
        return AppUserRole.mentor;
      case 'find job':
      case 'intern':
      case 'intern/fresher/trainee':
      case 'volunteer':          // Volunteer → intern shell
      default:
        return AppUserRole.intern;
    }
  }

  /// Returns the GoRouter home path for a given role.
  static String homeRouteFor(AppUserRole role) {
    switch (role) {
      case AppUserRole.employer: return '/employer';
      case AppUserRole.mentor:   return '/intern';   // mentor reuses intern shell
      case AppUserRole.intern:   return '/intern';
    }
  }

  /// Human-readable role label.
  static String label(AppUserRole role) {
    switch (role) {
      case AppUserRole.employer: return 'Employer';
      case AppUserRole.mentor:   return 'Mentor';
      case AppUserRole.intern:   return 'Intern';
    }
  }

  static bool isEmployer(String raw) => fromString(raw) == AppUserRole.employer;
  static bool isMentor(String raw)   => fromString(raw) == AppUserRole.mentor;
  static bool isIntern(String raw)   => fromString(raw) == AppUserRole.intern;
}