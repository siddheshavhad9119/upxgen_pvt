// lib/core/local/pref_keys.dart
//
// Exact 1-to-1 port of all Kotlin const val / var keys.
// Preserves original string values so existing data stored by
// the Android app is readable without migration.

// ignore_for_file: constant_identifier_names

class PrefKeys {
  PrefKeys._();

  // ── Core user / session ───────────────────────────────────────────────────
  static const String SELECTED_TYPE        = 'selected_type';
  static const String USER_NAME            = 'user_name';
  static const String USER_PROFILE         = 'profile_image';
  static const String MOBILE_NO            = 'mobile_no';
  static const String SERVICE_ENGINEER_ID  = 'service_engineer_id';
  static const String ROLE_ID              = 'role_id';
  static const String APP_ROLE             = 'app_role';
  static const String DESIGNATION          = 'designationName';
  static const String COMPANY_NAME         = 'companyName';
  static const String USER_ID              = 'user_id';          // Kotlin: USER_ID (typo kept)
  static const String ENCRYPT_KEY          = 'encryption_key';
  static const String ENCRYPT_IV           = 'encryption_iv';
  static const String USER_OTP             = 'user_otp';
  static const String USER_TOKEN           = 'user_token';
  static const String CUSTOMER_OTP         = 'customer_otp';
  static const String RESEND_USER_OTP      = 'resend_user_otp';
  static const String TALUKA_ID            = 'taluka_id';
  static const String STATE_ID             = 'state_id';
  static const String DIST_ID              = 'dist_id';
  static const String FCM_TOKEN            = 'fcm_token';
  static const String USER_MOBILE_NUMBER   = 'user_mobile_number';
  static const String T_C_URL              = 'terms_and_condition_url';
  static const String PRIVACY_POLICY_URL   = 'privacy_policy_url';
  static const String HOW_IT_WORKS_URL     = 'how_it_works_url';
  static const String COMPLAINTS_ID        = 'COMPLAINTS_ID';
  static const String TYPE                 = 'TYPE';
  static const String COMP_TYPE            = 'COMP_TYPE';
  static const String JOB_GIVER            = 'job_giver';

  // ── Profile / login flow ──────────────────────────────────────────────────
  static const String GENERATE_PROF_CHECK  = 'generate_profile_check';
  static const String REDIRECT_PROF_PAGE   = 'redirect_profile_page';
  static const String IS_LOGGED_IN         = 'is_logged_in';

  // ── Language ──────────────────────────────────────────────────────────────
  static const String LANGUAGE             = 'languageName';
  static const String LANGUAGE_TYPE        = 'languageType';
  static const String LANGUAGE_STATUS      = 'languageStatus';
  static const String LANGUAGE_ID          = 'LANGUAGE_ID';

  // ── Wallet / coins ────────────────────────────────────────────────────────
  static const String WALLET_STATUS        = 'walletStatus';
  static const String COIN_COUNT           = 'coinCount';

  // ── Device / purchase flags ───────────────────────────────────────────────
  static const String DEVISE_USER_DATA         = 'devise_user_data';
  static const String IS_USER_APP_PURCHASED    = 'is_user_app_purchased';
  static const String FL_USER_APP_PURCHASED    = 'fl_user_app_purchased';
  static const String DL_USER_APP_PURCHASED    = 'dl_user_app_purchased';
  static const String EX_DL_USER_APP_PURCHASED = 'ex_dl_user_app_purchased';
  static const String USER_CURRENT_CHAT_COUNT  = 'user_current_chat_count';
  static const String USER_CURRENT_RING        = 'user_current_ring';
  static const String FL_USER_CURRENT_RING     = 'fl_current_ring';
  static const String DL_USER_CURRENT_RING     = 'dl_current_ring';
  static const String EX_DL_USER_CURRENT_RING  = 'ex_dl_current_ring';
  static const String USER_CHET_NUMBER         = 'user_chet_number';  // Kotlin typo kept
  static const IS_FIRST_LOGIN = 'is_first_login';
}