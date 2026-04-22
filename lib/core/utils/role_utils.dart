// lib/core/utils/role_utils.dart
//
// ── Kotlin roleId mapping (from MainActivity.loadPreferences()) ──────────────
//   roleId "2" → "Hire Top Talent" → Employer
//   roleId "3" → "Find Job"        → Intern / Job Seeker
//   roleId "4" → "Mentor"          → Mentor
//
// ── Kotlin AppRole strings (from RoleSelectedActivity.saveRole()) ────────────
//   Intern/Fresher/Trainee → "Find Job"
//   Employer               → "Hire Top Talent"
//   Mentor                 → "Mentor"
//   Volunteer              → "Find Job"  (same as intern)
//
// ── Kotlin showRolesDialog() roleIds ────────────────────────────────────────
//   rdBJGiver (Employer/Job Giver)  → role_id = 2
//   radioJobSeeker (Intern)         → role_id = 3
//   (No Mentor in dialog — set only via normal login flow)

// ignore_for_file: constant_identifier_names

enum AppUserRole { intern, employer, mentor }

class RoleUtils {
  RoleUtils._();

  // ── Exact Kotlin AppRole string values ────────────────────────────────────
  static const String ROLE_INTERN   = 'Find Job';         // roleId "3"
  static const String ROLE_EMPLOYER = 'Hire Top Talent';  // roleId "2"
  static const String ROLE_MENTOR   = 'Mentor';           // roleId "4"

  // ── Kotlin roleId string values (as stored in SharedPrefs) ───────────────
  static const String ROLE_ID_EMPLOYER = '2';
  static const String ROLE_ID_INTERN   = '3';
  static const String ROLE_ID_MENTOR   = '4';

  // ── Kotlin showRolesDialog() int roleIds ──────────────────────────────────
  static const int DIALOG_ROLE_ID_EMPLOYER = 2;  // rdBJGiver
  static const int DIALOG_ROLE_ID_INTERN   = 3;  // radioJobSeeker

  // ─────────────────────────────────────────────────────────────────────────
  // fromAppRole — resolves from AppRole string (pre-login / SelectRoleScreen)
  // ─────────────────────────────────────────────────────────────────────────
  static AppUserRole fromAppRole(String appRole) {
    switch (appRole.trim().toLowerCase()) {
      case 'hire top talent':
      case 'employer':
        return AppUserRole.employer;
      case 'mentor':
        return AppUserRole.mentor;
      case 'find job':
      case 'intern':
      case 'intern/fresher/trainee':
      case 'volunteer':
      default:
        return AppUserRole.intern;
    }
  }

  // ─────────────────────────────────────────────────────────────────────────
  // fromRoleId — resolves from roleId string (post-login, from API)
  // Matches Kotlin loadPreferences() exactly:
  //   "2" → Employer, "3" → Intern, "4" → Mentor
  // ─────────────────────────────────────────────────────────────────────────
  static AppUserRole fromRoleId(String roleId) {
    switch (roleId.trim()) {
      case '2': return AppUserRole.employer;
      case '4': return AppUserRole.mentor;
      case '3':
      default:  return AppUserRole.intern;
    }
  }

  // ─────────────────────────────────────────────────────────────────────────
  // resolve — MASTER METHOD
  // Mirrors Kotlin loadPreferences() logic exactly:
  //   if (isLoggedIn) → use roleId from API  ← more reliable
  //   else (skip)     → use appRole string   ← from SelectRoleScreen
  // ─────────────────────────────────────────────────────────────────────────
  static AppUserRole resolve({
    required bool isLoggedIn,
    required String roleId,
    required String appRole,
  }) {
    if (isLoggedIn && roleId.isNotEmpty) {
      return fromRoleId(roleId);  // API roleId wins when logged in
    }
    return fromAppRole(appRole);  // pre-login string for guest/skip
  }

  // ─────────────────────────────────────────────────────────────────────────
  // homeRouteFor — GoRouter path for each role
  // ─────────────────────────────────────────────────────────────────────────
  static String homeRouteFor(AppUserRole role) {
    switch (role) {
      case AppUserRole.employer: return '/employer';
      case AppUserRole.mentor:   return '/intern'; // mentor reuses intern shell
      case AppUserRole.intern:   return '/intern';
    }
  }

  // ─────────────────────────────────────────────────────────────────────────
  // toAppRoleString — converts enum back to Kotlin prefs string
  // ─────────────────────────────────────────────────────────────────────────
  static String toAppRoleString(AppUserRole role) {
    switch (role) {
      case AppUserRole.employer: return ROLE_EMPLOYER;
      case AppUserRole.mentor:   return ROLE_MENTOR;
      case AppUserRole.intern:   return ROLE_INTERN;
    }
  }

  /// Backward compat alias
  static AppUserRole fromString(String raw) => fromAppRole(raw);

  static bool isEmployer(String appRole) => fromAppRole(appRole) == AppUserRole.employer;
  static bool isMentor(String appRole)   => fromAppRole(appRole) == AppUserRole.mentor;
  static bool isIntern(String appRole)   => fromAppRole(appRole) == AppUserRole.intern;
}