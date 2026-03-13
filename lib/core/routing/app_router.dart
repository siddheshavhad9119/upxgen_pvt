import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/Employer/bottom_nav_/presentation/bottom_nav_screen.dart';
import 'package:upxgen/features/Employer/dashboard/presentation/employer_home.dart';
import 'package:upxgen/features/authentication/login/presentation/screen/login_screen.dart';
import 'package:upxgen/features/authentication/registration_screen.dart';
import 'package:upxgen/features/common/onboarding/presentation/onboarding_screen.dart';
import 'package:upxgen/features/common/onboarding/presentation/select_role_screen.dart';
import 'package:upxgen/features/intern/home/intern_screen.dart';
//import 'package:upxgen/features/intern/post/internpost_screen.dart';
import 'package:upxgen/features/intern/worklist/internworklist.dart';
import 'package:upxgen/features/Employer/dashboard/presentation/employer_home.dart';
import 'package:upxgen/features/profile/presentation/screens/profile_screen.dart';
import 'package:upxgen/features/profile/profile.dart';
import 'package:upxgen/features/Employer/bottom_nav_/presentation/bottom_nav_screen.dart';
import '../../features/authentication/verify_otp/presentation/screens/otp_screen.dart';
import '../../features/common/story_post/presentation/post.dart';
part 'app_router.g.dart';

class AppRoutes {
  static const home = '/';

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
  static const BottomNavScreen = '/bottomnav';
}

@riverpod
GoRouter appRouter(AppRouterRef ref) {
  return GoRouter(
    initialLocation: AppRoutes.BottomNavScreen,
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
        path: AppRoutes.employer,
        builder: (context, state) => const EmployerHome(),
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
        path: AppRoutes.BottomNavScreen,
        builder: (context, state) => const BottomNavScreen(),
      ),
      GoRoute(
        path: AppRoutes.otp,
        builder: (context, state) {
          final mobileNumber = state.uri.queryParameters['mobileNumber'] ?? '';
          return OtpVerificationScreen(mobileNumber: mobileNumber);
        },
      ),
      // GoRoute(
      //   path: AppRoutes.profile,
      //   builder: (context, state) => const ProfileScreen(),
      // ),
      GoRoute(
        path: AppRoutes.profilePage,
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Error: ${state.error}'))),
  );
}
