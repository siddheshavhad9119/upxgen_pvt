import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:upxgen/features/authentication/login_screen.dart';
import 'package:upxgen/features/authentication/otp_screen.dart';
import 'package:upxgen/features/authentication/registration_screen.dart';
import 'package:upxgen/features/intern/home/intern_screen.dart';
import 'package:upxgen/features/Employer/dashboard/presentation/employer_home.dart'
    as employer;
import 'package:upxgen/features/profile/presentation/screens/profile_screen.dart';
import 'package:upxgen/features/Employer/dashboard/presentation/employer_home.dart';
import 'package:upxgen/features/Employer/bottom_nav_/presentation/bottom_nav_screen.dart';

part 'app_router.g.dart';

class AppRoutes {
  //static const home = '/';
  static const login = '/login';
  static const register = '/register';
  static const otp = '/otp';
  static const profile = '/profile';
  static const intern = '/intern';
  static const employer = '/employer';
}

@riverpod
GoRouter appRouter(AppRouterRef ref) {
  return GoRouter(
    initialLocation: AppRoutes.employer,
    routes: [
      //GoRoute(
      //path: AppRoutes.intern,
      //builder: (context, state) => const InternHomeScreen(),
      //),
      GoRoute(
        path: AppRoutes.employer,
        builder: (context, state) => const EmployerHome(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      // app_router.dart
      GoRoute(
        path: AppRoutes.employer,
        builder: (context, state) => const BottomNavScreen(), // ✅ correct
      ),
      GoRoute(
        path: AppRoutes.otp,
        builder: (context, state) {
          final mobileNumber = state.uri.queryParameters['mobileNumber'] ?? '';
          return OtpVerificationScreen(mobileNumber: mobileNumber);
        },
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.employer,
        builder: (context, state) => const EmployerHome(),
      ),
    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Error: ${state.error}'))),
  );
}
