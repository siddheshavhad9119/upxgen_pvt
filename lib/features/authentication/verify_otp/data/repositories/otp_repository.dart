import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/authentication/verify_otp/data/models/verify_otp_response.dart';

part 'otp_repository.g.dart';

class OtpRepository {
  OtpRepository(this._dio);

  final Dio _dio;

  static const String _verifyEndpoint = 'AuthController/new_verify_otp';
  static const String _resendEndpoint = 'AuthController/new_resend_otp';

  // ---------------------------------------------------------------------------
  // Verify OTP
  // ---------------------------------------------------------------------------
  Future<VerifyOtpResponse> verifyOtp({
    required String token,
    required String key,
    required String iv,
    required String mobileNo,
    required String otp,
  }) async {
    // ← ADD THIS: encrypt mobileNo before sending, same as login step
    final encryptedMobile = AESUtil.encrypt(
      data: mobileNo,
      base64Key: key,
      base64Iv: iv,
    );

    final encryptedOtp = AESUtil.encrypt(
      data: otp,
      base64Key: key,
      base64Iv: iv,
    );

    final response = await _dio.post<Map<String, dynamic>>(
      _verifyEndpoint,
      data: FormData.fromMap({
        'key':       key,
        'iv':        iv,
        //'mobile_no': mobileNo,
        'mobile_no': encryptedMobile,
        'otp':       encryptedOtp,
      }),
      options: Options(
        headers:     {'Authorization': token},
        contentType: 'application/x-www-form-urlencoded',
      ),
    );

    final raw = response.data!;

    // ── Extract data list directly from raw JSON ───────────────────────────
    // Avoids Freezed int/String cast crash entirely
    final rawData = raw['data'];
    final dataList = rawData is List ? rawData : [];

    if (dataList.isNotEmpty) {
      print("raw data => $rawData");
      print("data length => ${dataList.length}");
      final d = dataList[0] as Map<String, dynamic>;

      // ← REPLACE all _d() calls with this inline helper using key/iv from params
      String dec(dynamic v) {
        final raw = v?.toString() ?? '';
        if (raw.isEmpty) return '';
        try {
          return AESUtil.decrypt(
            base64Encrypted: raw,
            base64Key: key,  // ← method param, not AppPrefs
            base64Iv: iv,    // ← method param, not AppPrefs
          );
        } catch (_) {
          return raw;
        }
      }

      // Safe field extraction — API mixes int and String freely
      //final userId   = _s(d['id']);
      final userId = dec(d['id'] ?? d['user_id']);
      final name     = dec(d['name']);
      final mobile   = dec(d['mobile_no']);
      final tok      = _s(d['token']);
      final roleId   = dec(d['role_id']);
      final appRole  = dec(d['role']);        // "Find Job" / "Hire Top Talent" / "Mentor"
      final encKey   = _s(d['encryption_key']);
      debugPrint('══ VERIFY RESPONSE ══');
      debugPrint('  token  : $tok');
      debugPrint('  encKey : $encKey');   // ← is this empty or a new key?
      debugPrint('  key    : $key');      // ← generate_key's key
      debugPrint('════════════════════');
      final profile  = dec(d['profile_image']);
      final desig    = dec(d['designation']);
      final company  = dec(d['company_name']);
      //final coin     = dec(d['coin_count'] ?? d['coinCount'] ?? '0');
      final coinRaw = d['coin_count'] ?? d['coinCount'] ?? d['coins'] ?? '0';
      final coin = coinRaw.toString(); // plain int from API, no decryption needed
      print('COIN VALUE: $coin');
      final stateId  = dec(d['state_id']);
      final distId   = dec(d['district_id']);

      AppPrefs.instance.saveLoginSession(
        userId:          userId,
        userName:        name,
        mobileNo:        mobile,
        token:           tok,
        roleId:          roleId,
        appRole:         appRole,
        // encryptionKey:   key,   // ← save the session key itself
        // encryptionIv:    iv,    // ← save the session iv itself
        encryptionKey: encKey.isNotEmpty ? encKey : key,   // use verify response key
        encryptionIv:  iv,                                  // iv stays same
        //encryptionKey:   encKey,
        //encryptionIv:    AppPrefs.instance.encryptionIv,
        userProfile:     profile,
        designationName: desig,
        companyName:     company,
        fcmToken:        AppPrefs.instance.fcmToken,
        coinCount:       coin,
      );

      AppPrefs.instance.stateId = stateId;
      AppPrefs.instance.distId  = distId;

      // isLoggedIn — API returns 1 (int), "1", true, or "true"
      // saveLoginSession already sets it to true,
      // but also force-set if userId is valid
      if (userId.isNotEmpty) {
        AppPrefs.instance.isLoggedIn = true;
        AppPrefs.instance.isFirstLogin = true;
      }

      // Debug — confirm what was saved
      assert(() {
        // ignore: avoid_print
        print('═══ OTP SESSION SAVED ═══\n'
            'userId  : $userId\n'
            'appRole : $appRole\n'
            'roleId  : $roleId\n'
            'name    : $name\n'
            '════════════════════════');
        return true;
      }());
      print('userId saved in prefs: ${AppPrefs.instance.userId}');
      print('roleId saved in prefs: ${AppPrefs.instance.roleId}');

    }

    // Still try to parse the Freezed model for the return value
    // Wrap in try/catch so a parse error doesn't break the flow
    try {
      return VerifyOtpResponse.fromJson(raw);
    } catch (_) {
      // Return a minimal valid response — session is already saved above
      return VerifyOtpResponse(
        code:       _parseInt(raw['code']),
        status:     _s(raw['status']),
        message:    _s(raw['message']),
        otp:        _s(raw['otp']),
        roleId:     _s(raw['role_id']),
        userId:     _s(raw['user_id']),
        isLoggedIn: _s(raw['is_logged_in']),
        data:       [],
      );
    }
  }

  // ---------------------------------------------------------------------------
  // Resend OTP
  // ---------------------------------------------------------------------------
  Future<VerifyOtpResponse> resendOtp({
    required String token,
    required String key,
    required String iv,
    required String mobileNo,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      _resendEndpoint,
      data: FormData.fromMap({
        'key':       key,
        'iv':        iv,
        'mobile_no': mobileNo,
      }),
      options: Options(
        headers:     {'Authorization': token},
        contentType: 'application/x-www-form-urlencoded',
      ),
    );
    try {
      return VerifyOtpResponse.fromJson(response.data!);
    } catch (_) {
      final raw = response.data!;
      return VerifyOtpResponse(
        code:       _parseInt(raw['code']),
        status:     _s(raw['status']),
        message:    _s(raw['message']),
        otp:        _s(raw['otp']),
        roleId:     _s(raw['role_id']),
        userId:     _s(raw['user_id']),
        isLoggedIn: _s(raw['is_logged_in']),
        data:       [],
      );
    }
  }

  // ── Helpers ────────────────────────────────────────────────────────────────
  /// Safely convert anything → String
  String _s(dynamic v) => v?.toString() ?? '';


  /// Safely convert anything → int
  int _parseInt(dynamic v) {
    if (v == null) return 0;
    if (v is int) return v;
    return int.tryParse(v.toString()) ?? 0;
  }
}

@riverpod
OtpRepository otpRepository(OtpRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return OtpRepository(dio);
}