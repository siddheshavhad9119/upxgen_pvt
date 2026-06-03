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
import 'package:upxgen/features/authentication/presentation/home_screen.dart/jobdetail.dart'
    as jd;
import 'package:upxgen/splash_screen/splash_screen.dart';
import 'package:upxgen/widgets/AppShell/appshell.dart';

part 'app_router.g.dart';

class AppRoutes {
  static const home = '/home';
  static const employer = '/employer';
  static const mentor = '/mentor';
  static const post = '/post';
  static const network = '/network';
  static const worklist = '/worklist';
  static const worklistEmployer = '/worklist-employer';
  static const addPost = '/add-post';
  static const profile = '/profile';

  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const selectRole = '/select-role';
  static const login = '/login';
  static const otp = '/otp';
  static const fieldDetail = '/field-detail';
  static const jobDetail = '/job-detail';
  static const communityDetail = '/community-detail';
  static const chatList = '/chat-list';
  static const chat = '/chat';
  static const competitions = '/competitions';
  static const communityList = '/community-list';
  static const questionList = '/question-list';
  static const videoList = '/video-list';
  static const challengeTypeList = '/challenge-type-list';
  static const challengeList = '/challenge-list';
  static const challengeDetail = '/challenge-detail';
  static const mentorList = '/mentor-list';
  static const mentorDetail = '/mentor-detail';
  static const quizList = '/quiz-list';
  static const testimonialList = '/testimonial-list';
  static const notifications = '/notifications';
  static const streakSummary = '/streak-summary';
  static const coinRewards = '/coin-rewards';
  static const rewardsHistory = '/rewards-history';
  static const opportunities = '/opportunities';

  static const addPostIntern = '/add-post-intern';
  static const addPostVolunteer = '/add-post-volunteer';
  static const addChallenge = '/add-challenge';
  static const addProject = '/add-project';

  static const internPost = post;
  static const internNetwork = network;
  static const internWorklist = worklist;
  static const profilePage = profile;
  static const intern = home;
}

@riverpod
GoRouter appRouter(AppRouterRef ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,

    routes: [
      GoRoute(path: AppRoutes.splash, builder: (c, s) => const SplashScreen()),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (c, s) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.selectRole,
        builder: (c, s) => const SelectRoleScreen(),
      ),
      GoRoute(path: AppRoutes.login, builder: (c, s) => const LoginScreen()),
      GoRoute(
        path: AppRoutes.otp,
        builder: (c, s) {
          final mob = s.uri.queryParameters['mobileNumber'] ?? '';
          return OtpVerificationScreen(mobileNumber: mob);
        },
      ),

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
            receiverId: extra['receiverId']!,
            receiverName: extra['receiverName']!,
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
      // GoRoute(
      //   path: AppRoutes.questionList,
      //   builder: (c, s) {
      //     final name = s.uri.queryParameters['name'] ?? '';
      //     return QuestionListPage(communityName: name);
      //   },
      // ),
      GoRoute(
        path: AppRoutes.questionList,
        builder: (c, s) => const QuestionListPage(),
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
          final typeId = s.uri.queryParameters['typeId'] ?? '';
          return ChallengeListScreen(
            challengeType: type,
            challengeTypeId: typeId,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.challengeDetail,
        builder: (c, s) {
          final title = s.uri.queryParameters['title'] ?? '';
          final id = s.uri.queryParameters['id'] ?? '';
          return ChallengeDetailScreen(
            challengeTitle: title,
            challengeId: id,
          );
        },
      ),
      GoRoute(
        path: AppRoutes.mentorList,
        builder: (c, s) => const MentorListScreen(),
      ),

      // ── ONLY CHANGED ROUTE ───────────────────────────────────────────────
      GoRoute(
        path: AppRoutes.mentorDetail,
        builder: (c, s) {
          final id = s.uri.queryParameters['id'] ?? '';
          return MentorDetailScreen(mentorId: id);
        },
      ),

      // ─────────────────────────────────────────────────────────────────────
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
      GoRoute(path: AppRoutes.addProject, builder: (c, s) => const PostPage()),

      ShellRoute(
        builder: (c, s, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: AppRoutes.home,
            pageBuilder: (c, s) =>
                const NoTransitionPage(child: InternHomeScreen()),
          ),
          GoRoute(
            path: AppRoutes.employer,
            pageBuilder: (c, s) =>
                const NoTransitionPage(child: InternHomeScreen()),
          ),
          GoRoute(
            path: AppRoutes.mentor,
            pageBuilder: (c, s) =>
                const NoTransitionPage(child: InternHomeScreen()),
          ),
          GoRoute(
            path: AppRoutes.post,
            pageBuilder: (c, s) => const NoTransitionPage(child: PostPage()),
          ),
          GoRoute(
            path: AppRoutes.network,
            pageBuilder: (c, s) => const NoTransitionPage(child: NetworkPage()),
          ),
          GoRoute(
            path: AppRoutes.worklist,
            pageBuilder: (c, s) =>
                const NoTransitionPage(child: WorkListPage()),
          ),
          GoRoute(
            path: AppRoutes.worklistEmployer,
            pageBuilder: (c, s) =>
                const NoTransitionPage(child: WorkListPage()),
          ),
          GoRoute(
            path: AppRoutes.addPost,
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
