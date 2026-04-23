// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';
// import 'package:upxgen/features/authentication/login/presentation/screen/login_screen.dart';
// import 'package:upxgen/features/challenge/presentation/screens/challenge_detail_screen.dart';
// import 'package:upxgen/features/challenge/presentation/screens/challenge_list_screen.dart';
// import 'package:upxgen/features/challenge/presentation/screens/challenge_type_list_screen.dart';
// import 'package:upxgen/features/coins/presenatation/screens/coin_rewards_screen.dart';
// import 'package:upxgen/features/coins/presenatation/screens/rewards_history_screen.dart';
// import 'package:upxgen/features/common/network/presentation/screen/intern_network.dart';
// import 'package:upxgen/features/common/onboarding/presentation/screens/onboarding_screen.dart';
// import 'package:upxgen/features/common/onboarding/presentation/screens/select_role_screen.dart';
// import 'package:upxgen/features/common/post/presentation/screens/post.dart';
// import 'package:upxgen/features/community/presentation/screens/community_list_page.dart';
// import 'package:upxgen/features/community/presentation/screens/question_list_page.dart';
// import 'package:upxgen/features/community/presentation/screens/sub_community_list_page.dart';
// import 'package:upxgen/features/elearn_shorts/presentation/screens/video_list_screen.dart';
// import 'package:upxgen/features/hackathon/presentation/screens/competitions_screen.dart';
// import 'package:upxgen/features/home/dashboard/employee/available_jobs/screens/available_jobs_screen.dart';
// import 'package:upxgen/features/home/dashboard/employee/available_jobs/screens/field_detail.dart';
// import 'package:upxgen/features/home/presentation/screens/home_screen.dart';
// import 'package:upxgen/features/mentor_details/presentation/screens/mentor_detail_screen.dart';
// import 'package:upxgen/features/mentor_details/presentation/screens/mentor_list_screen.dart';
// import 'package:upxgen/features/notification/presentation/screens/notification_screen.dart';
// import 'package:upxgen/features/quiz/presentation/screens/quiz_list_screen.dart';
// import 'package:upxgen/features/streaks/presentation/screens/streak_screen.dart';
// import 'package:upxgen/features/testimonials/presentation/screens/testimonial_list_screen.dart';
// import 'package:upxgen/features/worklist/presentation/screens/internworklist.dart';
// import 'package:upxgen/features/profile/presentation/screens/profile.dart';
// import 'package:upxgen/features/authentication/verify_otp/presentation/screens/otp_screen.dart';
// import 'package:upxgen/features/common/chat/presentation/chat_list_screen.dart';
// import 'package:upxgen/features/common/chat/presentation/chat.dart';
// import 'package:upxgen/features/authentication/presentation/home_screen.dart/jobdetail.dart' as jd;
// import 'package:upxgen/splash_screen/splash_screen.dart';
// import 'package:upxgen/widgets/AppShell/appshell.dart';
//
// part 'app_router.g.dart';
//
// // ═══════════════════════════════════════════════════════════════════════════════
// // ROUTE CONSTANTS
// // ═══════════════════════════════════════════════════════════════════════════════
//
// class AppRoutes {
//   // ── Shell (tabbed) routes ──────────────────────────────────────────────────
//   static const intern         = '/intern';
//   static const employer       = '/employer';
//   static const mentor         = '/mentor';          // mentor shell home
//   static const internPost     = '/intern-post';
//   static const addPost        = '/add-post';
//   static const internNetwork  = '/intern-network';
//   static const internWorklist = '/intern-worklist';
//   static const profilePage    = '/profile-screen';
//
//   // ── Standalone (no shell) ─────────────────────────────────────────────────
//   static const splash          = '/splash';
//   static const onboarding      = '/onboarding';
//   static const selectRole      = '/select-role';
//   static const login           = '/login';
//   static const otp             = '/otp';
//   static const fieldDetail     = '/field_detail';
//   static const jobDetail       = '/job-detail';
//   static const communityDetail = '/community-detail';
//   static const chatList        = '/chat-list';
//   static const chat            = '/chat';
//   static const competitions        = '/competitions';
//   static const communityList       = '/community-list';
//   static const questionList        = '/question-list';
//   static const videoList           = '/video-list';
//   static const challengeTypeList   = '/challenge-type-list';
//   static const challengeList       = '/challenge-list';
//   static const challengeDetail     = '/challenge-detail';
//   static const mentorList          = '/mentor-list';
//   static const mentorDetail        = '/mentor-detail';
//   static const quizList            = '/quiz-list';
//   static const testimonialList     = '/testimonial-list';
//   static const notifications       = '/notifications';
//   static const streakSummary       = '/streak-summary';
//   static const coinRewards         = '/coin-rewards';
//   static const rewardsHistory      = '/rewards-history';
//   static const opportunities       = '/opportunities';
// }
//
// // ═══════════════════════════════════════════════════════════════════════════════
// // ROUTER
// // ═══════════════════════════════════════════════════════════════════════════════
//
// @riverpod
// GoRouter appRouter(AppRouterRef ref) {
//   return GoRouter(
//     initialLocation: AppRoutes.employer,
//
//     routes: [
//
//       // ── Pre-login standalone ───────────────────────────────────────────────
//       GoRoute(
//         path: AppRoutes.splash,
//         builder: (c, s) => const SplashScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.onboarding,
//         builder: (c, s) => const OnboardingScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.selectRole,
//         builder: (c, s) => const SelectRoleScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.login,
//         builder: (c, s) => const LoginScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.otp,
//         builder: (c, s) {
//           final mob = s.uri.queryParameters['mobileNumber'] ?? '';
//           return OtpVerificationScreen(mobileNumber: mob);
//         },
//       ),
//
//       // ── Detail / overlay screens (no shell) ───────────────────────────────
//       GoRoute(
//         path: AppRoutes.jobDetail,
//         builder: (c, s) => const jd.JobDetailPage(),
//       ),
//       GoRoute(
//         path: AppRoutes.fieldDetail,
//         builder: (c, s) {
//           final fieldName = s.extra as String? ?? '';
//           return OpportunitiesScreen(fieldName: fieldName);
//         },
//       ),
//       GoRoute(
//         path: AppRoutes.opportunities,
//         builder: (c, s) => const AvailableJobsScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.chatList,
//         builder: (c, s) => const ChatListScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.chat,
//         builder: (c, s) {
//           final extra = s.extra as Map<String, String>;
//           return ChatScreen(
//             receiverId:    extra['receiverId']!,
//             receiverName:  extra['receiverName']!,
//             receiverImage: extra['receiverImage'] ?? '',
//             currentUserId: extra['currentUserId']!,
//           );
//         },
//       ),
//       GoRoute(
//         path: AppRoutes.competitions,
//         builder: (c, s) => const CompetitionsScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.communityList,
//         builder: (c, s) => const CommunityListPage(),
//       ),
//       GoRoute(
//         path: AppRoutes.communityDetail,
//         builder: (c, s) => const SubCommunityListPage(),
//       ),
//       GoRoute(
//         path: AppRoutes.questionList,
//         builder: (c, s) {
//           final name = s.uri.queryParameters['name'] ?? '';
//           return QuestionListPage(communityName: name);
//         },
//       ),
//       GoRoute(
//         path: AppRoutes.videoList,
//         builder: (c, s) => const VideoListScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.challengeTypeList,
//         builder: (c, s) => const ChallengeTypeListScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.challengeList,
//         builder: (c, s) {
//           final type = s.uri.queryParameters['type'] ?? '';
//           return ChallengeListScreen(challengeType: type);
//         },
//       ),
//       GoRoute(
//         path: AppRoutes.challengeDetail,
//         builder: (c, s) {
//           final title = s.uri.queryParameters['title'] ?? '';
//           return ChallengeDetailScreen(challengeTitle: title);
//         },
//       ),
//       GoRoute(
//         path: AppRoutes.mentorList,
//         builder: (c, s) => const MentorListScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.mentorDetail,
//         builder: (c, s) {
//           final name = s.uri.queryParameters['name'] ?? '';
//           return MentorDetailScreen(mentorName: name);
//         },
//       ),
//       GoRoute(
//         path: AppRoutes.quizList,
//         builder: (c, s) => const QuizListScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.testimonialList,
//         builder: (c, s) => const TestimonialListScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.notifications,
//         builder: (c, s) => const NotificationScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.streakSummary,
//         builder: (c, s) => const StreakScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.coinRewards,
//         builder: (c, s) => const CoinRewardsScreen(),
//       ),
//       GoRoute(
//         path: AppRoutes.rewardsHistory,
//         builder: (c, s) => const RewardsHistoryScreen(),
//       ),
//
//       // ── INTERN SHELL ──────────────────────────────────────────────────────
//       // Home | Post | Network | Jobs | Profile
//       ShellRoute(
//         builder: (c, s, child) =>
//             AppShell(child: child, role: UserRole.intern),
//         routes: [
//           GoRoute(
//             path: AppRoutes.intern,
//             pageBuilder: (c, s) =>
//             const NoTransitionPage(child: InternHomeScreen()),
//           ),
//           GoRoute(
//             path: AppRoutes.internPost,
//             pageBuilder: (c, s) =>
//             const NoTransitionPage(child: PostPage()),
//           ),
//           GoRoute(
//             path: AppRoutes.internNetwork,
//             pageBuilder: (c, s) =>
//             const NoTransitionPage(child: NetworkPage()),
//           ),
//           GoRoute(
//             path: AppRoutes.internWorklist,
//             pageBuilder: (c, s) =>
//             const NoTransitionPage(child: WorkListPage()),
//           ),
//           GoRoute(
//             path: AppRoutes.profilePage,
//             pageBuilder: (c, s) =>
//             const NoTransitionPage(child: ProfileScreen()),
//           ),
//         ],
//       ),
//
//       // ── MENTOR SHELL ──────────────────────────────────────────────────────
//       // Same tabs as intern. InternHomeScreen shows mentor-specific
//       // sections because it reads AppPrefs.appRole via RoleUtils.
//       ShellRoute(
//         builder: (c, s, child) =>
//             AppShell(child: child, role: UserRole.mentor),
//         routes: [
//           GoRoute(
//             path: AppRoutes.mentor,
//             pageBuilder: (c, s) =>
//             const NoTransitionPage(child: InternHomeScreen()),
//           ),
//           GoRoute(
//             path: AppRoutes.internPost,
//             pageBuilder: (c, s) =>
//             const NoTransitionPage(child: PostPage()),
//           ),
//           GoRoute(
//             path: AppRoutes.internNetwork,
//             pageBuilder: (c, s) =>
//             const NoTransitionPage(child: NetworkPage()),
//           ),
//           GoRoute(
//             path: AppRoutes.internWorklist,
//             pageBuilder: (c, s) =>
//             const NoTransitionPage(child: WorkListPage()),
//           ),
//           GoRoute(
//             path: AppRoutes.profilePage,
//             pageBuilder: (c, s) =>
//             const NoTransitionPage(child: ProfileScreen()),
//           ),
//         ],
//       ),
//
//       // ── EMPLOYER SHELL ────────────────────────────────────────────────────
//       // Home | Post | [+FAB] | Jobs | Profile
//       ShellRoute(
//         builder: (c, s, child) =>
//             AppShell(child: child, role: UserRole.employer),
//         routes: [
//           GoRoute(
//             path: AppRoutes.employer,
//             pageBuilder: (c, s) =>
//             const NoTransitionPage(child: InternHomeScreen()),
//           ),
//           GoRoute(
//             path: AppRoutes.internPost,
//             pageBuilder: (c, s) =>
//             const NoTransitionPage(child: PostPage()),
//           ),
//           GoRoute(
//             path: AppRoutes.addPost,
//             pageBuilder: (c, s) =>
//             const NoTransitionPage(child: PostPage()),
//           ),
//           GoRoute(
//             path: AppRoutes.internNetwork,
//             pageBuilder: (c, s) =>
//             const NoTransitionPage(child: NetworkPage()),
//           ),
//           GoRoute(
//             path: AppRoutes.internWorklist,
//             pageBuilder: (c, s) =>
//             const NoTransitionPage(child: WorkListPage()),
//           ),
//           GoRoute(
//             path: AppRoutes.profilePage,
//             pageBuilder: (c, s) =>
//             const NoTransitionPage(child: ProfileScreen()),
//           ),
//         ],
//       ),
//     ],
//
//     errorBuilder: (c, s) =>
//         Scaffold(body: Center(child: Text('Error: ${s.error}'))),
//   );
// }

///NEW
///

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/authentication/login/presentation/screen/login_screen.dart';
import 'package:upxgen/features/challenge/presentation/screens/challenge_detail_screen.dart';
import 'package:upxgen/features/challenge/presentation/screens/challenge_list_screen.dart';
import 'package:upxgen/features/challenge/presentation/screens/challenge_type_list_screen.dart';
import 'package:upxgen/features/coins/presenatation/screens/coin_rewards_screen.dart';
import 'package:upxgen/features/coins/presenatation/screens/rewards_history_screen.dart';
import 'package:upxgen/features/common/network/presentation/screen/intern_network.dart';
import 'package:upxgen/features/common/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:upxgen/features/common/onboarding/presentation/screens/select_role_screen.dart';
import 'package:upxgen/features/common/post/presentation/screens/post.dart';
import 'package:upxgen/features/community/presentation/screens/community_list_page.dart';
import 'package:upxgen/features/community/presentation/screens/question_list_page.dart';
import 'package:upxgen/features/community/presentation/screens/sub_community_list_page.dart';
import 'package:upxgen/features/elearn_shorts/presentation/screens/video_list_screen.dart';
import 'package:upxgen/features/hackathon/presentation/screens/competitions_screen.dart';
import 'package:upxgen/features/home/dashboard/employee/available_jobs/screens/available_jobs_screen.dart';
import 'package:upxgen/features/home/dashboard/employee/available_jobs/screens/field_detail.dart';
import 'package:upxgen/features/home/presentation/screens/add_post_screen.dart';
import 'package:upxgen/features/home/presentation/screens/home_screen.dart';
import 'package:upxgen/features/mentor_details/presentation/screens/mentor_detail_screen.dart';
import 'package:upxgen/features/mentor_details/presentation/screens/mentor_list_screen.dart';
import 'package:upxgen/features/notification/presentation/screens/notification_screen.dart';
import 'package:upxgen/features/quiz/presentation/screens/quiz_list_screen.dart';
import 'package:upxgen/features/streaks/presentation/screens/streak_screen.dart';
import 'package:upxgen/features/testimonials/presentation/screens/testimonial_list_screen.dart';
import 'package:upxgen/features/worklist/presentation/screens/internworklist.dart';
import 'package:upxgen/features/profile/presentation/screens/profile.dart';
import 'package:upxgen/features/authentication/verify_otp/presentation/screens/otp_screen.dart';
import 'package:upxgen/features/common/chat/presentation/chat_list_screen.dart';
import 'package:upxgen/features/common/chat/presentation/chat.dart';
import 'package:upxgen/features/authentication/presentation/home_screen.dart/jobdetail.dart' as jd;
import 'package:upxgen/splash_screen/splash_screen.dart';
import 'package:upxgen/widgets/AppShell/appshell.dart';

part 'app_router.g.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// ROUTE CONSTANTS
//
// Mirrors Kotlin mobile_navigation.xml exactly:
//   nav_home          → /home        (intern/fresher — EmpUIHomeFragment)
//   nav_employeer_home→ /employer    (employer       — EmprUIHomeFragment)
//   nav_mentor_home   → /mentor      (mentor         — MentorHomeFragment)
//   nav_post          → /post        (shared — PostFragment)
//   nav_network       → /network     (shared — ConnectionMainFragment)
//   nav_worklist      → /worklist    (intern/mentor  — WorkListFragment)
//   nav_worklist_empr → /worklist-employer (employer — WorkListEmprFragment)
//   nav_add           → /add-post    (employer FAB   — FabFragment / AddPostScreen)
//   nav_profile       → /profile     (shared — ProfileFragment)
// ═══════════════════════════════════════════════════════════════════════════════

class AppRoutes {
  // ── Shell tab routes (inside single ShellRoute) ───────────────────────────
  static const home             = '/home';             // intern/fresher home
  static const employer         = '/employer';         // employer home
  static const mentor           = '/mentor';           // mentor home
  static const post             = '/post';             // shared post
  static const network          = '/network';          // shared network
  static const worklist         = '/worklist';         // intern/mentor worklist
  static const worklistEmployer = '/worklist-employer';// employer worklist
  static const addPost          = '/add-post';         // employer centre FAB
  static const profile          = '/profile';          // shared profile

  // ── Standalone (no shell) ─────────────────────────────────────────────────
  static const splash           = '/splash';
  static const onboarding       = '/onboarding';
  static const selectRole       = '/select-role';
  static const login            = '/login';
  static const otp              = '/otp';
  static const fieldDetail      = '/field-detail';
  static const jobDetail        = '/job-detail';
  static const communityDetail  = '/community-detail';
  static const chatList         = '/chat-list';
  static const chat             = '/chat';
  static const competitions     = '/competitions';
  static const communityList    = '/community-list';
  static const questionList     = '/question-list';
  static const videoList        = '/video-list';
  static const challengeTypeList= '/challenge-type-list';
  static const challengeList    = '/challenge-list';
  static const challengeDetail  = '/challenge-detail';
  static const mentorList       = '/mentor-list';
  static const mentorDetail     = '/mentor-detail';
  static const quizList         = '/quiz-list';
  static const testimonialList  = '/testimonial-list';
  static const notifications    = '/notifications';
  static const streakSummary    = '/streak-summary';
  static const coinRewards      = '/coin-rewards';
  static const rewardsHistory   = '/rewards-history';
  static const opportunities    = '/opportunities';

  // ── Add Post sub-screens ──────────────────────────────────────────────────
  static const addPostIntern    = '/add-post-intern';
  static const addPostVolunteer = '/add-post-volunteer';
  static const addChallenge     = '/add-challenge';
  static const addProject       = '/add-project';

  // ── Legacy aliases (keep so existing push calls don't break) ─────────────
  // Any screen that still uses these old constants will still work
  static const internPost      = post;
  static const internNetwork   = network;
  static const internWorklist  = worklist;
  static const profilePage     = profile;
  static const intern          = home;
}

// ═══════════════════════════════════════════════════════════════════════════════
// ROUTER
// ═══════════════════════════════════════════════════════════════════════════════

@riverpod
GoRouter appRouter(AppRouterRef ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,

    routes: [

      // ── Pre-login standalone ───────────────────────────────────────────────
      GoRoute(
        path: AppRoutes.splash,
        builder: (c, s) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (c, s) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.selectRole,
        builder: (c, s) => const SelectRoleScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (c, s) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.otp,
        builder: (c, s) {
          final mob = s.uri.queryParameters['mobileNumber'] ?? '';
          return OtpVerificationScreen(mobileNumber: mob);
        },
      ),

      // ── Standalone screens (no shell, context.push) ───────────────────────
      GoRoute(
        path: AppRoutes.jobDetail,
        builder: (c, s) => const jd.JobDetailPage(),
      ),
      GoRoute(
        path: AppRoutes.fieldDetail,
        builder: (c, s) {
          final fieldName = s.extra as String? ?? '';
          return OpportunitiesScreen(fieldName: fieldName);
        },
      ),
      GoRoute(
        path: AppRoutes.opportunities,
        builder: (c, s) => const AvailableJobsScreen(),
      ),
      GoRoute(
        path: AppRoutes.chatList,
        builder: (c, s) => const ChatListScreen(),
      ),
      GoRoute(
        path: AppRoutes.chat,
        builder: (c, s) {
          final extra = s.extra as Map<String, String>;
          return ChatScreen(
            receiverId:    extra['receiverId']!,
            receiverName:  extra['receiverName']!,
            receiverImage: extra['receiverImage'] ?? '',
            currentUserId: extra['currentUserId']!,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.competitions,
        builder: (c, s) => const CompetitionsScreen(),
      ),
      GoRoute(
        path: AppRoutes.communityList,
        builder: (c, s) => const CommunityListPage(),
      ),
      GoRoute(
        path: AppRoutes.communityDetail,
        builder: (c, s) => const SubCommunityListPage(),
      ),
      GoRoute(
        path: AppRoutes.questionList,
        builder: (c, s) {
          final name = s.uri.queryParameters['name'] ?? '';
          return QuestionListPage(communityName: name);
        },
      ),
      GoRoute(
        path: AppRoutes.videoList,
        builder: (c, s) => const VideoListScreen(),
      ),
      GoRoute(
        path: AppRoutes.challengeTypeList,
        builder: (c, s) => const ChallengeTypeListScreen(),
      ),
      GoRoute(
        path: AppRoutes.challengeList,
        builder: (c, s) {
          final type = s.uri.queryParameters['type'] ?? '';
          return ChallengeListScreen(challengeType: type);
        },
      ),
      GoRoute(
        path: AppRoutes.challengeDetail,
        builder: (c, s) {
          final title = s.uri.queryParameters['title'] ?? '';
          return ChallengeDetailScreen(challengeTitle: title);
        },
      ),
      GoRoute(
        path: AppRoutes.mentorList,
        builder: (c, s) => const MentorListScreen(),
      ),
      GoRoute(
        path: AppRoutes.mentorDetail,
        builder: (c, s) {
          final name = s.uri.queryParameters['name'] ?? '';
          return MentorDetailScreen(mentorName: name);
        },
      ),
      GoRoute(
        path: AppRoutes.quizList,
        builder: (c, s) => const QuizListScreen(),
      ),
      GoRoute(
        path: AppRoutes.testimonialList,
        builder: (c, s) => const TestimonialListScreen(),
      ),
      GoRoute(
        path: AppRoutes.notifications,
        builder: (c, s) => const NotificationScreen(),
      ),
      GoRoute(
        path: AppRoutes.streakSummary,
        builder: (c, s) => const StreakScreen(),
      ),
      GoRoute(
        path: AppRoutes.coinRewards,
        builder: (c, s) => const CoinRewardsScreen(),
      ),
      GoRoute(
        path: AppRoutes.rewardsHistory,
        builder: (c, s) => const RewardsHistoryScreen(),
      ),
      GoRoute(
        path: AppRoutes.addPostIntern,
        builder: (c, s) => const PostPage(),
      ),
      GoRoute(
        path: AppRoutes.addPostVolunteer,
        builder: (c, s) => const PostPage(),
      ),
      GoRoute(
        path: AppRoutes.addChallenge,
        builder: (c, s) => const ChallengeTypeListScreen(),
      ),
      GoRoute(
        path: AppRoutes.addProject,
        builder: (c, s) => const PostPage(),
      ),

      // ══════════════════════════════════════════════════════════════════════
      // SINGLE SHELL ROUTE — mirrors Kotlin's single Activity + BottomNav
      // All tab destinations live here. Role switching is done INSIDE
      // AppShell._onTabTapped() using roleId — exactly like Kotlin MainActivity.
      // ══════════════════════════════════════════════════════════════════════
      ShellRoute(
        builder: (c, s, child) => AppShell(child: child),
        routes: [

          // ── Home screens (role-specific, same tab slot) ──────────────────
          GoRoute(
            path: AppRoutes.home,           // intern/fresher — roleId "3"
            pageBuilder: (c, s) =>
            const NoTransitionPage(child: InternHomeScreen()),
          ),
          GoRoute(
            path: AppRoutes.employer,       // employer — roleId "2"
            pageBuilder: (c, s) =>
            const NoTransitionPage(child: InternHomeScreen()),
          ),
          GoRoute(
            path: AppRoutes.mentor,         // mentor — roleId "4"
            pageBuilder: (c, s) =>
            const NoTransitionPage(child: InternHomeScreen()),
          ),

          // ── Shared tab screens ───────────────────────────────────────────
          GoRoute(
            path: AppRoutes.post,
            pageBuilder: (c, s) =>
            const NoTransitionPage(child: PostPage()),
          ),
          GoRoute(
            path: AppRoutes.network,
            pageBuilder: (c, s) =>
            const NoTransitionPage(child: NetworkPage()),
          ),
          GoRoute(
            path: AppRoutes.worklist,       // intern + mentor
            pageBuilder: (c, s) =>
            const NoTransitionPage(child: WorkListPage()),
          ),
          GoRoute(
            path: AppRoutes.worklistEmployer, // employer only
            pageBuilder: (c, s) =>
            const NoTransitionPage(child: WorkListPage()),
          ),
          GoRoute(
            path: AppRoutes.addPost,        // employer centre FAB
            pageBuilder: (c, s) =>
            const NoTransitionPage(child: AddPostScreen()),
          ),
          GoRoute(
            path: AppRoutes.profile,
            pageBuilder: (c, s) =>
            const NoTransitionPage(child: ProfileScreen()),
          ),
        ],
      ),
    ],

    errorBuilder: (c, s) =>
        Scaffold(body: Center(child: Text('Error: ${s.error}'))),
  );
}