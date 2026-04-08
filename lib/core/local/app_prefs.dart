// lib/core/local/app_prefs.dart
//
// Flutter equivalent of all Kotlin SharedPreferences extension properties.
//
// ── Architecture ────────────────────────────────────────────────────────────
//  • Uses shared_preferences package (add to pubspec.yaml):
//      shared_preferences: ^2.2.3
//
//  • AppPrefs is a plain singleton service — call AppPrefs.instance anywhere.
//  • A Riverpod provider (appPrefsProvider) is exposed so controllers can
//    read/write reactively.
//  • All getters/setters are synchronous after init() is called once at
//    app startup (in main.dart).
//
// ── Usage ───────────────────────────────────────────────────────────────────
//  // main.dart
//  void main() async {
//    WidgetsFlutterBinding.ensureInitialized();
//    await AppPrefs.init();
//    runApp(ProviderScope(child: MyApp()));
//  }
//
//  // anywhere in code (non-Riverpod)
//  AppPrefs.instance.userId          // getter
//  AppPrefs.instance.userId = '123'  // setter
//  AppPrefs.instance.isLoggedIn      // bool getter
//
//  // inside a Riverpod widget / controller
//  final prefs = ref.read(appPrefsProvider);
//  prefs.appRole = 'employer';
// ────────────────────────────────────────────────────────────────────────────

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'pref_keys.dart';

part 'app_prefs.g.dart';

// ─────────────────────────────────────────────────────────────────────────────
// RIVERPOD PROVIDER
// ─────────────────────────────────────────────────────────────────────────────

@riverpod
AppPrefs appPrefs(AppPrefsRef ref) => AppPrefs.instance;

// ─────────────────────────────────────────────────────────────────────────────
// APP PREFS  –  singleton wrapper around SharedPreferences
// ─────────────────────────────────────────────────────────────────────────────

class AppPrefs {
  AppPrefs._();
  static final AppPrefs instance = AppPrefs._();

  late SharedPreferences _prefs;

  /// Must be called once before runApp().
  static Future<void> init() async {
    instance._prefs = await SharedPreferences.getInstance();
  }

  // ── low-level helpers (mirror Kotlin extension fns) ───────────────────────

  String  _getString(String key, [String def = ''])   => _prefs.getString(key)  ?? def;
  bool    _getBool  (String key, [bool def = false])  => _prefs.getBool(key)    ?? def;
  int     _getInt   (String key, [int def = 0])       => _prefs.getInt(key)     ?? def;
  double  _getDouble(String key, [double def = 0.0])  => _prefs.getDouble(key)  ?? def;

  void _setString(String key, String v)  => _prefs.setString(key, v);
  void _setBool  (String key, bool v)    => _prefs.setBool(key, v);
  void _setInt   (String key, int v)     => _prefs.setInt(key, v);
  void _setDouble(String key, double v)  => _prefs.setDouble(key, v);

  /// Check if a key exists — mirrors Kotlin `contain()`
  bool contains(String key) => _prefs.containsKey(key);

  /// Remove a single key — mirrors Kotlin `removeKey()`
  Future<void> removeKey(String key) => _prefs.remove(key);

  /// Clear all prefs — mirrors Kotlin `clearPrefs()`
  Future<void> clearPrefs() => _prefs.clear();

  // ── List<int> helpers — mirrors Kotlin saveArray / getArray ───────────────

  void saveIntList(String key, List<int> list) {
    _setString(key, jsonEncode(list));
  }

  List<int> getIntList(String key) {
    final raw = _getString(key, '[]');
    try {
      return List<int>.from(jsonDecode(raw) as List);
    } catch (_) {
      return [];
    }
  }

  // ─────────────────────────────────────────────────────────────────────────
  // ── PROPERTIES  (1-to-1 with Kotlin `var Context.xxx` extensions) ────────
  // ─────────────────────────────────────────────────────────────────────────

  // ── Core user / session ──────────────────────────────────────────────────

  String get mobileNo            => _getString(PrefKeys.MOBILE_NO);
  set    mobileNo(String v)      => _setString(PrefKeys.MOBILE_NO, v);

  String get userMobileNumber    => _getString(PrefKeys.USER_MOBILE_NUMBER);
  set    userMobileNumber(String v) => _setString(PrefKeys.USER_MOBILE_NUMBER, v);

  String get userName            => _getString(PrefKeys.USER_NAME);
  set    userName(String v)      => _setString(PrefKeys.USER_NAME, v);

  String get userProfile         => _getString(PrefKeys.USER_PROFILE);
  set    userProfile(String v)   => _setString(PrefKeys.USER_PROFILE, v);

  /// Kotlin: `userid` / key `"user_id"` (typo UER_ID preserved as key)
  String get userId              => _getString(PrefKeys.USER_ID);
  set    userId(String v)        => _setString(PrefKeys.USER_ID, v);

  String get roleId              => _getString(PrefKeys.ROLE_ID);
  set    roleId(String v)        => _setString(PrefKeys.ROLE_ID, v);

  /// appRole stores the role string e.g. "intern" / "employer" / "mentor"
  String get appRole             => _getString(PrefKeys.APP_ROLE);
  set    appRole(String v)       => _setString(PrefKeys.APP_ROLE, v);

  String get selectedType        => _getString(PrefKeys.SELECTED_TYPE);
  set    selectedType(String v)  => _setString(PrefKeys.SELECTED_TYPE, v);

  String get designationName     => _getString(PrefKeys.DESIGNATION);
  set    designationName(String v) => _setString(PrefKeys.DESIGNATION, v);

  String get companyName         => _getString(PrefKeys.COMPANY_NAME);
  set    companyName(String v)   => _setString(PrefKeys.COMPANY_NAME, v);

  String get serviceEngineerId   => _getString(PrefKeys.SERVICE_ENGINEER_ID);
  set    serviceEngineerId(String v) => _setString(PrefKeys.SERVICE_ENGINEER_ID, v);

  // ── Encryption ────────────────────────────────────────────────────────────

  String get encryptionKey       => _getString(PrefKeys.ENCRYPT_KEY);
  set    encryptionKey(String v) => _setString(PrefKeys.ENCRYPT_KEY, v);

  String get encryptionIv        => _getString(PrefKeys.ENCRYPT_IV);
  set    encryptionIv(String v)  => _setString(PrefKeys.ENCRYPT_IV, v);

  // ── OTP / Token ───────────────────────────────────────────────────────────

  String get userOtp             => _getString(PrefKeys.USER_OTP);
  set    userOtp(String v)       => _setString(PrefKeys.USER_OTP, v);

  String get token               => _getString(PrefKeys.USER_TOKEN);
  set    token(String v)         => _setString(PrefKeys.USER_TOKEN, v);

  String get customerOtp         => _getString(PrefKeys.CUSTOMER_OTP);
  set    customerOtp(String v)   => _setString(PrefKeys.CUSTOMER_OTP, v);

  String get resendUserOtp       => _getString(PrefKeys.RESEND_USER_OTP);
  set    resendUserOtp(String v) => _setString(PrefKeys.RESEND_USER_OTP, v);

  // ── Location IDs ─────────────────────────────────────────────────────────

  String get talukaId            => _getString(PrefKeys.TALUKA_ID);
  set    talukaId(String v)      => _setString(PrefKeys.TALUKA_ID, v);

  String get stateId             => _getString(PrefKeys.STATE_ID);
  set    stateId(String v)       => _setString(PrefKeys.STATE_ID, v);

  String get distId              => _getString(PrefKeys.DIST_ID);
  set    distId(String v)        => _setString(PrefKeys.DIST_ID, v);

  // ── FCM ───────────────────────────────────────────────────────────────────

  String get fcmToken            => _getString(PrefKeys.FCM_TOKEN);
  set    fcmToken(String v)      => _setString(PrefKeys.FCM_TOKEN, v);

  // ── URLs ──────────────────────────────────────────────────────────────────

  String get termsConditionUrl   => _getString(PrefKeys.T_C_URL);
  set    termsConditionUrl(String v) => _setString(PrefKeys.T_C_URL, v);

  String get privacyPolicyUrl    => _getString(PrefKeys.PRIVACY_POLICY_URL);
  set    privacyPolicyUrl(String v)  => _setString(PrefKeys.PRIVACY_POLICY_URL, v);

  String get howItWorksUrl       => _getString(PrefKeys.HOW_IT_WORKS_URL);
  set    howItWorksUrl(String v) => _setString(PrefKeys.HOW_IT_WORKS_URL, v);

  // ── Misc fields ───────────────────────────────────────────────────────────

  String get complaintId         => _getString(PrefKeys.COMPLAINTS_ID);
  set    complaintId(String v)   => _setString(PrefKeys.COMPLAINTS_ID, v);

  String get type                => _getString(PrefKeys.TYPE);
  set    type(String v)          => _setString(PrefKeys.TYPE, v);

  String get compType            => _getString(PrefKeys.COMP_TYPE);
  set    compType(String v)      => _setString(PrefKeys.COMP_TYPE, v);

  String get jobGiver            => _getString(PrefKeys.JOB_GIVER);
  set    jobGiver(String v)      => _setString(PrefKeys.JOB_GIVER, v);

  // ── Profile / login flow ─────────────────────────────────────────────────

  String get generateProfileCheck => _getString(PrefKeys.GENERATE_PROF_CHECK);
  set    generateProfileCheck(String v) => _setString(PrefKeys.GENERATE_PROF_CHECK, v);

  String get redirectProfilePage  => _getString(PrefKeys.REDIRECT_PROF_PAGE);
  set    redirectProfilePage(String v)  => _setString(PrefKeys.REDIRECT_PROF_PAGE, v);

  /// Kotlin stored this as String ("true"/"false") — kept as String.
  /// Use [isLoggedIn] bool getter for convenience.
  String get isLoggedInRaw        => _getString(PrefKeys.IS_LOGGED_IN);
  set    isLoggedInRaw(String v)  => _setString(PrefKeys.IS_LOGGED_IN, v);

  /// Convenience bool — checks both bool storage AND legacy string "true"
  bool get isLoggedIn {
    if (_prefs.containsKey(PrefKeys.IS_LOGGED_IN)) {
      // Handle both bool and string storage from migration
      final raw = _prefs.get(PrefKeys.IS_LOGGED_IN);
      if (raw is bool)   return raw;
      if (raw is String) return raw == 'true';
    }
    return false;
  }
  set isLoggedIn(bool v) => _setBool(PrefKeys.IS_LOGGED_IN, v);

  // ── Language ──────────────────────────────────────────────────────────────

  String get languageName        => _getString(PrefKeys.LANGUAGE);
  set    languageName(String v)  => _setString(PrefKeys.LANGUAGE, v);

  String get languageType        => _getString(PrefKeys.LANGUAGE_TYPE);
  set    languageType(String v)  => _setString(PrefKeys.LANGUAGE_TYPE, v);

  String get languageStatus      => _getString(PrefKeys.LANGUAGE_STATUS);
  set    languageStatus(String v) => _setString(PrefKeys.LANGUAGE_STATUS, v);

  String get languageId          => _getString(PrefKeys.LANGUAGE_ID);
  set    languageId(String v)    => _setString(PrefKeys.LANGUAGE_ID, v);

  // ── Wallet / coins ────────────────────────────────────────────────────────

  String get walletStatus        => _getString(PrefKeys.WALLET_STATUS);
  set    walletStatus(String v)  => _setString(PrefKeys.WALLET_STATUS, v);

  /// coinCount stored as String in Kotlin — kept same.
  /// Use [coinCountInt] for parsed int.
  String get coinCount           => _getString(PrefKeys.COIN_COUNT);
  set    coinCount(String v)     => _setString(PrefKeys.COIN_COUNT, v);

  int get coinCountInt           => int.tryParse(coinCount) ?? 0;
  set coinCountInt(int v)        => coinCount = v.toString();

  // ── Purchase / device flags ───────────────────────────────────────────────

  /// Kotlin: `isuserlgin` — stored as Boolean
  bool get isUserLoggedIn        => _getBool(PrefKeys.IS_USER_APP_PURCHASED);
  set  isUserLoggedIn(bool v)    => _setBool(PrefKeys.IS_USER_APP_PURCHASED, v);

  String get deviseUserData      => _getString(PrefKeys.DEVISE_USER_DATA);
  set    deviseUserData(String v) => _setString(PrefKeys.DEVISE_USER_DATA, v);

  String get userChatCount       => _getString(PrefKeys.USER_CURRENT_CHAT_COUNT);
  set    userChatCount(String v) => _setString(PrefKeys.USER_CURRENT_CHAT_COUNT, v);

  String get userCurrentRing     => _getString(PrefKeys.USER_CURRENT_RING);
  set    userCurrentRing(String v) => _setString(PrefKeys.USER_CURRENT_RING, v);

  String get userChetNumber      => _getString(PrefKeys.USER_CHET_NUMBER); // typo kept
  set    userChetNumber(String v) => _setString(PrefKeys.USER_CHET_NUMBER, v);

  // ─────────────────────────────────────────────────────────────────────────
  // CONVENIENCE HELPERS
  // ─────────────────────────────────────────────────────────────────────────

  /// Saves everything set after a successful login API response.
  /// Call this from your auth controller right after parsing login response.
  void saveLoginSession({
    required String userId,
    required String userName,
    required String mobileNo,
    required String token,
    required String roleId,
    required String appRole,
    required String encryptionKey,
    required String encryptionIv,
    String userProfile    = '',
    String designationName = '',
    String companyName    = '',
    String fcmToken       = '',
    String coinCount      = '0',
  }) {
    this.userId         = userId;
    this.userName       = userName;
    this.mobileNo       = mobileNo;
    this.token          = token;
    this.roleId         = roleId;
    this.appRole        = appRole;
    this.encryptionKey  = encryptionKey;
    this.encryptionIv   = encryptionIv;
    this.userProfile    = userProfile;
    this.designationName = designationName;
    this.companyName    = companyName;
    this.fcmToken       = fcmToken;
    this.coinCount      = coinCount;
    isLoggedIn          = true;
  }

  /// Clears session on logout — mirrors Kotlin `clearPrefs()`
  Future<void> logout() async {
    await clearPrefs();
  }

  /// Debug dump — prints all stored key-value pairs
  void debugDump() {
    if (kDebugMode) {
      final all = _prefs.getKeys();
      debugPrint('───── AppPrefs dump (${all.length} keys) ─────');
      for (final k in all) {
        debugPrint('  $k = ${_prefs.get(k)}');
      }
      debugPrint('──────────────────────────────────────────');
    }
  }
}