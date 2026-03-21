import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/authentication/login/presentation/screen/login_screen.dart';
import 'package:upxgen/features/authentication/registration_screen.dart';
import 'package:upxgen/features/common/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:upxgen/features/common/onboarding/presentation/screens/select_role_screen.dart';
import 'package:upxgen/features/common/post/presentation/screens/post.dart';
import 'package:upxgen/features/home/presentation/screens/home_screen.dart';
import 'package:upxgen/features/worklist/presentation/screens/internworklist.dart';
import 'package:upxgen/features/profile/presentation/screens/profile.dart';
import 'package:upxgen/features/authentication/verify_otp/presentation/screens/otp_screen.dart';
import 'package:upxgen/features/common/chat/presentation/chat_list_screen.dart';
import 'package:upxgen/features/common/chat/presentation/chat.dart';
import 'package:upxgen/features/authentication/presentation/field_detail.dart';
import 'package:upxgen/features/authentication/presentation/home_screen.dart/jobdetail.dart'
    as jd;
import 'package:upxgen/features/authentication/presentation/home_screen.dart/communitydetail.dart'
    as cd;

part 'app_router.g.dart';

class AppRoutes {
  static const home = '/';
  static const chatList = '/chat-list';
  static const chat = '/chat';

  static const onboarding = '/onboarding';
  static const selectRole = '/select-role';
  static const login = '/login';
  static const register = '/register';
  static const otp = '/otp';
  static const profile = '/profile';
  static const intern = '/intern';
  static const employer = '/employer';
  static const internPost = '/intern-post';
  static const internWorklist = '/intern-worklist';
  static const profilePage = '/profile-screen';
  static const bottomNavScreen = '/bottom-nav';
  static const fieldDetail = '/field_detail';
  static const jobDetail = '/job-detail';
  static const communityDetail = '/community-detail';
}

@riverpod
GoRouter appRouter(AppRouterRef ref) {
  return GoRouter(
    initialLocation: AppRoutes.chatList, // kept one (removed duplicate)

    routes: [
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.selectRole,
        builder: (context, state) => const SelectRoleScreen(),
      ),
      GoRoute(
        path: AppRoutes.intern,
        builder: (context, state) => const InternHomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.internPost,
        builder: (context, state) => const PostPage(),
      ),
      GoRoute(
        path: AppRoutes.internWorklist,
        builder: (context, state) => const WorkListPage(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),

      GoRoute(
        path: AppRoutes.otp,
        builder: (context, state) {
          final mobileNumber = state.uri.queryParameters['mobileNumber'] ?? '';
          return OtpVerificationScreen(mobileNumber: mobileNumber);
        },
      ),

      GoRoute(
        path: AppRoutes.profilePage,
        builder: (context, state) => const ProfileScreen(),
      ),

      // ✅ kept your additional routes
      GoRoute(
        path: AppRoutes.fieldDetail,
        builder: (context, state) => const OpportunitiesScreen(),
      ),
      GoRoute(
        path: AppRoutes.jobDetail,
        builder: (context, state) => const jd.JobDetailPage(),
      ),
      GoRoute(
        path: AppRoutes.communityDetail,
        builder: (context, state) => const cd.SubCommunityListPage(),
      ),

      //  Chat routes
      GoRoute(
        path: AppRoutes.chatList,
        builder: (context, state) => const ChatListScreen(),
      ),
      GoRoute(
        path: AppRoutes.chat,
        builder: (context, state) {
          final extra = state.extra as Map<String, String>;
          return ChatScreen(
            receiverId: extra['receiverId']!,
            receiverName: extra['receiverName']!,
            receiverImage: extra['receiverImage'] ?? '',
            currentUserId: extra['currentUserId']!,
          );
        },
      ),
    ],

    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Error: ${state.error}'))),
  );
}
