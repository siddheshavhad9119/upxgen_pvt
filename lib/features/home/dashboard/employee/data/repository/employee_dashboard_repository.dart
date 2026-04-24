// import 'package:dio/dio.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';
// import 'package:upxgen/core/network/dio_client.dart';
// import 'package:upxgen/features/home/dashboard/employee/data/model/emp_home_response.dart';
//
// part 'employee_dashboard_repository.g.dart';
//
// /// Flutter/Dio equivalent of the Kotlin Retrofit Employee Dashboard endpoint.
// ///
// /// Covers:
// ///   - GET  CatalogController/manage_employee_dashboard_data → [fetchEmpDashData]
// class EmployeeDashboardRepository {
//   EmployeeDashboardRepository(this._dio);
//
//   final Dio _dio;
//
//   static const String _employeeDashboardEndpoint =
//       'CatalogController/manage_employee_dashboard_data';
//
//   // ---------------------------------------------------------------------------
//   // Fetch employee (intern) dashboard data
//   // ---------------------------------------------------------------------------
//
//   /// Fetches the full employee/intern dashboard data.
//   ///
//   /// Kotlin original:
//   /// ```kotlin
//   /// @GET("CatalogController/manage_employee_dashboard_data")
//   /// suspend fun fetchEmpDashData(
//   ///     @Query("user_id") user_id: String,
//   ///     @Query("main_category_id") main_category_id: String,
//   ///     @Query("language_code") language_code: String,
//   ///     @Query("keyword") keyword: String
//   /// ): Response<EmpHomeResponse>
//   /// ```
//   ///
//   /// [userId]         – Logged-in user's ID.
//   /// [mainCategoryId] – Main category ID to filter dashboard data.
//   /// [languageCode]   – Language code for localised content (e.g. `'en'`).
//   /// [keyword]        – Search keyword to filter job listings.
//   ///
//   /// Returns [EmpHomeResponse] on success.
//   /// Throws [DioException] on network / server errors.
//   Future<EmpHomeResponse> fetchEmpDashData({
//     required String userId,
//     required String mainCategoryId,
//     required String languageCode,
//     required String keyword,
//   }) async {
//     final response = await _dio.get<Map<String, dynamic>>(
//       _employeeDashboardEndpoint,
//       queryParameters: {
//         'user_id': userId,                   // @Query("user_id")
//         'main_category_id': mainCategoryId,  // @Query("main_category_id")
//         'language_code': languageCode,       // @Query("language_code")
//         'keyword': keyword,                  // @Query("keyword")
//       },
//     );
//     return EmpHomeResponse.fromJson(response.data!);
//   }
// }
//
// @riverpod
// EmployeeDashboardRepository employeeDashboardRepository(
//     EmployeeDashboardRepositoryRef ref) {
//   final dio = ref.watch(dioClientProvider);
//   return EmployeeDashboardRepository(dio);
// }

// lib/features/home/dashboard/employee/data/repository/employee_dashboard_repository.dart
//
// FIXED: Wrap fromJson in try/catch to handle int/String type cast errors
// until build_runner is re-run with the updated model converters.

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/core/network/dio_client.dart';
import 'package:upxgen/features/home/dashboard/employee/data/model/emp_home_response.dart';

part 'employee_dashboard_repository.g.dart';

class EmployeeDashboardRepository {
  EmployeeDashboardRepository(this._dio);

  final Dio _dio;

  static const String _employeeDashboardEndpoint =
      'CatalogController/manage_employee_dashboard_data';

  Future<EmpHomeResponse> fetchEmpDashData({
    required String userId,
    required String mainCategoryId,
    required String languageCode,
    required String keyword,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      _employeeDashboardEndpoint,
      queryParameters: {
        'user_id':          userId,
        'main_category_id': mainCategoryId,
        'language_code':    languageCode,
        'keyword':          keyword,
      },
    );

    try {
      return EmpHomeResponse.fromJson(response.data!);
    } catch (e) {
      debugPrint('EmpHomeResponse parse error: $e');
      debugPrint('Trying manual parse...');
      return _parseManually(response.data!);
    }
  }

  // Manual parse — extracts only what home screen needs, safely
  EmpHomeResponse _parseManually(Map<String, dynamic> raw) {
    try {
      final dataList = raw['data'] as List? ?? [];
      if (dataList.isEmpty) {
        return EmpHomeResponse(
          code:    _i(raw['code']),
          status:  _s(raw['status']),
          message: _s(raw['message']),
          data:    [],
        );
      }

      final d = dataList[0] as Map<String, dynamic>;

      // Parse each section safely
      final mainData = EmpHomeMainData(
        available_job_status:   _s(d['available_job_status']),
        got_job_status:         _s(d['got_job_status']),
        community_status:       _s(d['community_status']),
        job_list_data:          _parseJobList(d['job_list_data']),
        got_job_requests_data:  _parseGotJobs(d['got_job_requests_data']),
        ads_data:               _parseAds(d['ads_data']),
        community_data:         _parseCommunity(d['community_data']),
        e_learn_data:           _parseElearn(d['e_learn_data']),
        challenge_types_data:   _parseChallenges(d['challenge_types_data']),
        mentor_data:            _parseMentors(d['mentor_data']),
        quiz_data:              _parseQuiz(d['quiz_data']),
        reels_data:             _parseReels(d['reels_data']),
        skills_data:            [],
        section_data:           [],
      );

      return EmpHomeResponse(
        code:    _i(raw['code']),
        status:  _s(raw['status']),
        message: _s(raw['message']),
        data:    [mainData],
      );
    } catch (e) {
      debugPrint('Manual parse also failed: $e');
      return EmpHomeResponse(
        code: 0, status: 'error', message: e.toString(), data: [],
      );
    }
  }

  List<JobListData> _parseJobList(dynamic raw) {
    if (raw is! List) return [];
    return raw.map((e) {
      final m = e as Map<String, dynamic>;
      return JobListData(
        id:               _s(m['id']),
        user_id:          _s(m['user_id']),
        user_name:        _s(m['user_name']),
        title:            _s(m['title']),
        job_title:        _s(m['job_title']),
        description:      _s(m['description']),
        company_name:     _s(m['company_name']),
        location:         _s(m['location']),
        salary_amount:    _s(m['salary_amount']),
        salary_type:      _s(m['salary_type']),
        created_at:       _s(m['created_at']),
        apply_status:     _s(m['apply_status']),
        profile_image:    _s(m['profile_image']),
        image:            _s(m['image']),
        designation:      _s(m['designation']),
        main_category_name: _s(m['main_category_name']),
        skill:            _s(m['skill']),
        job_types:        [],
        categories:       [],
        sub_categories:   [],
      );
    }).toList();
  }

  List<GotJobData> _parseGotJobs(dynamic raw) {
    if (raw is! List) return [];
    return raw.map((e) {
      final m = e as Map<String, dynamic>;
      return GotJobData(
        id:            _s(m['id']),
        employee_name: _s(m['employee_name']),
        designation:   _s(m['designation']),
        profile_image: _s(m['profile_image']),
        company_name:  _s(m['company_name']),
        salary:        _s(m['salary']),
        salary_amount: _s(m['salary_amount']),
        salary_type:   _s(m['salary_type']),
        job_title:     _s(m['job_title']),
        select_status: _s(m['select_status']),
      );
    }).toList();
  }

  List<AdsData> _parseAds(dynamic raw) {
    if (raw is! List) return [];
    return raw.map((e) {
      final m = e as Map<String, dynamic>;
      return AdsData(
        id:           _i(m['id']),
        section_name: _s(m['section_name']),
        name:         _s(m['name']),
        image:        _s(m['image']),
        url:          _s(m['url']),
        status:       _s(m['status']),
      );
    }).toList();
  }

  List<CommunityData> _parseCommunity(dynamic raw) {
    if (raw is! List) return [];
    return raw.map((e) {
      final m = e as Map<String, dynamic>;
      return CommunityData(
        id:               _s(m['id']),
        title:            _s(m['title']),
        description:      _s(m['description']),
        join_count:       _i(m['join_count']),
        image:            _s(m['image']),
        is_community_join: _i(m['is_community_join']),
        is_active:        _s(m['is_active']),
      );
    }).toList();
  }

  List<ELearnData> _parseElearn(dynamic raw) {
    if (raw is! List) return [];
    return raw.map((e) {
      final m = e as Map<String, dynamic>;
      return ELearnData(
        id:                     _i(m['id']),
        title:                  _s(m['title']),
        video_url:              _s(m['video_url']),
        e_learn_category_name:  _s(m['e_learn_category_name']),
        status:                 _s(m['status']),
      );
    }).toList();
  }

  List<ChallenegeTypeData> _parseChallenges(dynamic raw) {
    if (raw is! List) return [];
    return raw.map((e) {
      final m = e as Map<String, dynamic>;
      return ChallenegeTypeData(
        id:              _s(m['id']),
        title:           _s(m['title']),
        challenge_image: _s(m['challenge_image']),
        description:     _s(m['description']),
      );
    }).toList();
  }

  List<MentorData> _parseMentors(dynamic raw) {
    if (raw is! List) return [];
    return raw.map((e) {
      final m = e as Map<String, dynamic>;
      return MentorData(
        id:                 _s(m['id']),
        name:               _s(m['name']),
        profileImage:       _s(m['profile_image']),
        mentorSkill:        _s(m['mentor_skill']),
        mentorExperience:   _s(m['mentor_experience']),
        mentorEducation:    _s(m['mentor_education']),
        averageRating:      _s(m['average_rating']),
        totalMenteesCount:  _s(m['total_mentees_count']),
        mentorMainCategory: [],
        categoryId:         [],
      );
    }).toList();
  }

  List<QuizData> _parseQuiz(dynamic raw) {
    if (raw is! List) return [];
    return raw.map((e) {
      final m = e as Map<String, dynamic>;
      return QuizData(
        id:    _s(m['id']),
        title: _s(m['title']),
        image: _s(m['image']),
        url:   _s(m['url']),
      );
    }).toList();
  }

  List<ReelsData> _parseReels(dynamic raw) {
    if (raw is! List) return [];
    return raw.map((e) {
      final m = e as Map<String, dynamic>;
      return ReelsData(
        id:        _i(m['id']),
        title:     _s(m['title']),
        thumbnail: _s(m['thumbnail']),
        videoLow:  _s(m['videoLow'] ?? m['video_low'] ?? ''),
        videoHigh: _s(m['videoHigh'] ?? m['video_high'] ?? ''),
        video:     _s(m['video']),
        status:    _s(m['status']),
      );
    }).toList();
  }

  String _s(dynamic v) => v?.toString() ?? '';
  int    _i(dynamic v) {
    if (v == null) return 0;
    if (v is int) return v;
    return int.tryParse(v.toString()) ?? 0;
  }
}

@riverpod
EmployeeDashboardRepository employeeDashboardRepository(
    EmployeeDashboardRepositoryRef ref) {
  final dio = ref.watch(dioClientProvider);
  return EmployeeDashboardRepository(dio);
}