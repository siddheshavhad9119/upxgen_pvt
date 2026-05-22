// lib/features/streaks/data/models/total_strick_response.dart
//
// PLAIN DART — replaces the Freezed version.
//
// WHY: API returns ALL fields AES-encrypted (verified from logs).
// Freezed's generated fromJson can't decrypt — needs key+iv at parse time.
//
// AFTER replacing this file:
//   DELETE → total_strick_response.freezed.dart
//   DELETE → total_strick_response.g.dart
// Then run: fvm dart run build_runner build --delete-conflicting-outputs

import 'package:upxgen/core/encryption/AES_util.dart';

// ── Decrypt helper — returns plain text, or raw if decryption fails ──────────
String _d(dynamic v, String key, String iv) {
  final raw = v?.toString() ?? '';
  if (raw.isEmpty) return '';
  try {
    return AESUtil.decrypt(base64Encrypted: raw, base64Key: key, base64Iv: iv);
  } catch (_) {
    return raw;
  }
}

// ═════════════════════════════════════════════════════════════════════════════
// ActivityData  (replaces DailyActivity / Networking / Quiz / ActivityData)
// ═════════════════════════════════════════════════════════════════════════════
class ActivityData {
  final String count;
  final String percentage;

  const ActivityData({this.count = '0', this.percentage = '0'});

  factory ActivityData.fromJson(Map<String, dynamic> json, String key, String iv) =>
      ActivityData(
        count:      _d(json['count'],      key, iv),
        percentage: _d(json['percentage'], key, iv),
      );
}

// ═════════════════════════════════════════════════════════════════════════════
// StrickData
// ═════════════════════════════════════════════════════════════════════════════
class StrickData {
  final ActivityData dailyActivity;
  final ActivityData networking;
  final ActivityData quiz;

  const StrickData({
    this.dailyActivity = const ActivityData(),
    this.networking    = const ActivityData(),
    this.quiz          = const ActivityData(),
  });

  factory StrickData.fromJson(Map<String, dynamic> json, String key, String iv) =>
      StrickData(
        dailyActivity: ActivityData.fromJson(
            (json['daily_activity'] as Map<String, dynamic>? ?? {}), key, iv),
        networking:    ActivityData.fromJson(
            (json['networking']     as Map<String, dynamic>? ?? {}), key, iv),
        quiz:          ActivityData.fromJson(
            (json['quiz']           as Map<String, dynamic>? ?? {}), key, iv),
      );
}

// ═════════════════════════════════════════════════════════════════════════════
// StreakMaster
// ═════════════════════════════════════════════════════════════════════════════
class StreakMaster {
  final String? id;
  final String? type;
  final String? taskName;
  final String? strickValue;
  final String? description;

  const StreakMaster({
    this.id, this.type, this.taskName, this.strickValue, this.description,
  });

  factory StreakMaster.fromJson(Map<String, dynamic> json, String key, String iv) =>
      StreakMaster(
        id:          _d(json['id'],           key, iv),
        type:        _d(json['type'],         key, iv),
        taskName:    _d(json['task_name'],    key, iv),
        strickValue: _d(json['strick_value'], key, iv),
        description: _d(json['description'],  key, iv),
      );
}

// ═════════════════════════════════════════════════════════════════════════════
// TotalStrickResponse
// ═════════════════════════════════════════════════════════════════════════════
class TotalStrickResponse {
  final bool               status;
  final String             message;
  final String             totalCount;
  final String             totalStrickCount;   // decrypted e.g. "7"
  final List<StrickData>   data;
  final List<StreakMaster> streakMaster;

  const TotalStrickResponse({
    this.status           = false,
    this.message          = '',
    this.totalCount       = '0',
    this.totalStrickCount = '0',
    this.data             = const [],
    this.streakMaster     = const [],
  });

  /// key + iv are the session AES credentials from AppPrefs —
  /// required to decrypt every field in the response.
  factory TotalStrickResponse.fromJson(
      Map<String, dynamic> json, {
        required String key,
        required String iv,
      }) {
    final dataList = (json['data'] as List? ?? [])
        .whereType<Map<String, dynamic>>()
        .map((e) => StrickData.fromJson(e, key, iv))
        .toList();

    final masterList = (json['streak_master'] as List? ?? [])
        .whereType<Map<String, dynamic>>()
        .map((e) => StreakMaster.fromJson(e, key, iv))
        .toList();

    return TotalStrickResponse(
      status:           json['status'] == true || json['status'] == 'true',
      message:          (json['message'] ?? '').toString(),
      totalCount:       _d(json['total_count'],        key, iv),
      totalStrickCount: _d(json['total_strick_count'], key, iv),
      data:             dataList,
      streakMaster:     masterList,
    );
  }
}