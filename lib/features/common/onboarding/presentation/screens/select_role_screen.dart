// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:upxgen/core/constants/assets.dart';
// import 'package:upxgen/core/routing/app_router.dart';
// import 'package:upxgen/features/common/onboarding/presentation/controller/role_controller.dart';
// import 'package:upxgen/features/common/onboarding/data/models/role_selection_response.dart';
//
// // ---------------------------------------------------------------------------
// // Role model
// // ---------------------------------------------------------------------------
//
// class _RoleModel {
//   final String title;
//   final String image;
//   final Color backgroundColor;
//
//   /// The value saved to SharedPreferences / sent to backend as AppRole.
//   final String appRoleValue;
//
//   /// Role ID that matches backend [RoleData.roleId].
//   /// Set to -1 for "Coming Soon" roles (Project).
//   final int roleId;
//
//   /// When true, the Continue button shows "Coming Soon" and is disabled.
//   final bool comingSoon;
//
//   bool isSelected;
//
//   _RoleModel({
//     required this.title,
//     required this.image,
//     required this.backgroundColor,
//     required this.appRoleValue,
//     required this.roleId,
//     this.comingSoon = false,
//     this.isSelected = false,
//   });
// }
//
// // ---------------------------------------------------------------------------
// // Screen
// // ---------------------------------------------------------------------------
//
// class SelectRoleScreen extends ConsumerStatefulWidget {
//   /// Pass the userId from OTP verify so we can call updateRole.
//   final String userId;
//
//   const SelectRoleScreen({super.key, this.userId= ''});
//
//   @override
//   ConsumerState<SelectRoleScreen> createState() => _SelectRoleScreenState();
// }
//
// class _SelectRoleScreenState extends ConsumerState<SelectRoleScreen> {
//   static const _prefKeyAppRole = 'app_role';
//
//   final List<_RoleModel> _roles = [
//     _RoleModel(
//       title: 'Intern/Fresher/Trainee',
//       image: AppAssets.icIntern,
//       backgroundColor: const Color(0xFFC2DCFF),
//       appRoleValue: 'Find Job',
//       roleId: 1, // adjust to your actual backend role IDs
//     ),
//     _RoleModel(
//       title: 'Employer',
//       image: AppAssets.icEmployer,
//       backgroundColor: const Color(0xFFDDE7F7),
//       appRoleValue: 'Hire Top Talent',
//       roleId: 2,
//     ),
//     _RoleModel(
//       title: 'Mentor',
//       image: AppAssets.icMentor,
//       backgroundColor: const Color(0xFFD8FFE8),
//       appRoleValue: 'Mentor',
//       roleId: 3,
//     ),
//     _RoleModel(
//       title: 'Volunteer',
//       image: AppAssets.icVolunteer,
//       backgroundColor: const Color(0xFFFFF2E5),
//       appRoleValue: 'Find Job',
//       roleId: 4,
//     ),
//     _RoleModel(
//       title: 'Project',
//       image: AppAssets.icProject,
//       backgroundColor: const Color(0xFFF0EDFF),
//       appRoleValue: '',
//       roleId: -1,
//       comingSoon: true,
//     ),
//   ];
//
//   bool _isLoading = false;
//
//   // // ---------------------------------------------------------------------------
//   // // Helpers
//   // // ---------------------------------------------------------------------------
//   //
//   // _RoleModel? get _selectedRole =>
//   //     _roles.firstWhere((r) => r.isSelected, orElse: () => _roles[0]
//   //       ..isSelected = false)
//   //       ..isSelected = false == null
//   //           ? null
//   //           : _roles.firstWhereOrNull((r) => r.isSelected);
//
//   /// Null-safe helper — returns null instead of throwing.
//   _RoleModel? _findSelected() {
//     for (final r in _roles) {
//       if (r.isSelected) return r;
//     }
//     return null;
//   }
//
//   void _onRoleTap(int index) {
//     setState(() {
//       final tapped = _roles[index];
//       if (tapped.isSelected) {
//         tapped.isSelected = false;
//       } else {
//         for (final r in _roles) {
//           r.isSelected = false;
//         }
//         tapped.isSelected = true;
//       }
//     });
//   }
//
//   Future<void> _saveRole(String appRoleValue) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString(_prefKeyAppRole, appRoleValue);
//   }
//
//   Future<void> _onContinue() async {
//     final selected = _findSelected();
//     if (selected == null || selected.comingSoon) return;
//
//     setState(() => _isLoading = true);
//
//     try {
//       // 1. Save role locally (mirrors Kotlin LanguagePref.setAppRole)
//       await _saveRole(selected.appRoleValue);
//
//       // 2. Call updateRole API (mirrors Kotlin saveRole → LoginActivity)
//       await ref.read(roleControllerProvider.notifier).submitRole(
//         userId: widget.userId,
//         roleId: selected.roleId,
//       );
//
//       if (!mounted) return;
//
//       final state = ref.read(roleControllerProvider);
//       state.when(
//         data: (_) => context.go(AppRoutes.login),
//         error: (e, _) => _showError(e.toString()),
//         loading: () {},
//       );
//     } catch (e) {
//       _showError(e.toString());
//     } finally {
//       if (mounted) setState(() => _isLoading = false);
//     }
//   }
//
//   void _showError(String msg) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(msg)),
//     );
//   }
//
//   // ---------------------------------------------------------------------------
//   // Button state logic (mirrors Kotlin updateContinueButton)
//   // ---------------------------------------------------------------------------
//
//   String get _buttonLabel {
//     final sel = _findSelected();
//     if (sel == null) return 'Continue';
//     if (sel.comingSoon) return 'Coming Soon...';
//     return 'Continue';
//   }
//
//   bool get _buttonEnabled {
//     final sel = _findSelected();
//     if (sel == null) return false;
//     if (sel.comingSoon) return false;
//     return true;
//   }
//
//   // ---------------------------------------------------------------------------
//   // Build
//   // ---------------------------------------------------------------------------
//
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         title: const Text('Select Your Role'),
//         automaticallyImplyLeading: false,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               // ROW 1 – Intern/Fresher/Trainee (full width)
//               Row(
//                 children: [
//                   Expanded(
//                     child: _buildRoleCard(0, fullWidth: true),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 16),
//
//               // ROW 2 – Employer | Mentor
//               Row(
//                 children: [
//                   Expanded(child: _buildRoleCard(1)),
//                   const SizedBox(width: 16),
//                   Expanded(child: _buildRoleCard(2)),
//                 ],
//               ),
//               const SizedBox(height: 16),
//
//               // ROW 3 – Volunteer | Project
//               Row(
//                 children: [
//                   Expanded(child: _buildRoleCard(3)),
//                   const SizedBox(width: 16),
//                   Expanded(child: _buildRoleCard(4)),
//                 ],
//               ),
//
//               const SizedBox(height: 24),
//             ],
//           ),
//         ),
//       ),
//
//       // CONTINUE BUTTON (mirrors Kotlin setupContinueButton / updateContinueButton)
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
//         child: SizedBox(
//           height: 52,
//           child: _isLoading
//               ? const Center(child: CircularProgressIndicator())
//               : _buttonEnabled
//               ? ElevatedButton(
//             onPressed: _onContinue,
//             child: Text(_buttonLabel),
//           )
//               : OutlinedButton(
//             onPressed: null,
//             child: Text(_buttonLabel),
//           ),
//         ),
//       ),
//     );
//   }
//
//   // ---------------------------------------------------------------------------
//   // Role card widget
//   // ---------------------------------------------------------------------------
//
//   Widget _buildRoleCard(int index, {bool fullWidth = false}) {
//     final role = _roles[index];
//     final isSelected = role.isSelected;
//     final isOtherSelected = _findSelected() != null && !isSelected;
//
//     return GestureDetector(
//       onTap: () => _onRoleTap(index),
//       child: AnimatedOpacity(
//         duration: const Duration(milliseconds: 300),
//         opacity: isOtherSelected ? 0.35 : 1.0,
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 300),
//           height: fullWidth ? 210 : 180,
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: role.backgroundColor,
//             borderRadius: BorderRadius.circular(28),
//             boxShadow: isSelected
//                 ? [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.15),
//                 blurRadius: 20,
//                 offset: const Offset(0, 10),
//               ),
//             ]
//                 : [],
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               // Title
//               Text(
//                 role.title,
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//
//               // "Coming Soon" badge for Project
//               if (role.comingSoon) ...[
//                 const SizedBox(height: 4),
//                 Container(
//                   padding:
//                   const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade400,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Text(
//                     'Coming Soon',
//                     style: TextStyle(fontSize: 10, color: Colors.white),
//                   ),
//                 ),
//               ],
//
//               const Spacer(),
//
//               // Image with scale animation on select
//               AnimatedScale(
//                 duration: const Duration(milliseconds: 300),
//                 scale: isSelected ? 1.15 : 1.0,
//                 child: Image.asset(
//                   role.image,
//                   height: fullWidth ? 110 : 90,
//                 ),
//               ),
//
//               const Spacer(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// // ---------------------------------------------------------------------------
// // Iterable helper (avoids package dependency)
// // ---------------------------------------------------------------------------
//
// extension _IterableX<T> on Iterable<T> {
//   T? firstWhereOrNull(bool Function(T) test) {
//     for (final e in this) {
//       if (test(e)) return e;
//     }
//     return null;
//   }
// }

///new
///
// lib/features/common/onboarding/presentation/screens/select_role_screen.dart
//
// CHANGE FROM ORIGINAL:
//   _onContinue() no longer calls updateRole API here.
//   Reason: Kotlin RoleSelectedActivity only calls saveRole() (local save)
//           then startActivity(LoginActivity). The updateRole API is called
//           AFTER login in MainActivity.showRolesDialog() → commenViewModel.updateRole()
//
//   So here we just:
//     1. Save appRoleValue to AppPrefs (local)
//     2. Go to login
//
// EVERYTHING ELSE IS IDENTICAL TO YOUR EXISTING CODE.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/routing/app_router.dart';

// ---------------------------------------------------------------------------
// Role model — unchanged
// ---------------------------------------------------------------------------

class _RoleModel {
  final String title;
  final String image;
  final Color backgroundColor;
  final String appRoleValue;
  final int roleId;
  final bool comingSoon;
  bool isSelected;

  _RoleModel({
    required this.title,
    required this.image,
    required this.backgroundColor,
    required this.appRoleValue,
    required this.roleId,
    this.comingSoon = false,
    this.isSelected = false,
  });
}

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class SelectRoleScreen extends ConsumerStatefulWidget {
  /// userId not needed here anymore (updateRole is called post-login).
  /// Kept for backward compatibility with existing GoRouter setup.
  final String userId;

  const SelectRoleScreen({super.key, this.userId = ''});

  @override
  ConsumerState<SelectRoleScreen> createState() => _SelectRoleScreenState();
}

class _SelectRoleScreenState extends ConsumerState<SelectRoleScreen> {

  final List<_RoleModel> _roles = [
    _RoleModel(
      title: 'Intern/Fresher/Trainee',
      image: AppAssets.icIntern,
      backgroundColor: const Color(0xFFC2DCFF),
      appRoleValue: 'Find Job',       // Kotlin: "Find Job"
      roleId: 1,
    ),
    _RoleModel(
      title: 'Employer',
      image: AppAssets.icEmployer,
      backgroundColor: const Color(0xFFDDE7F7),
      appRoleValue: 'Hire Top Talent', // Kotlin: "Hire Top Talent"
      roleId: 2,
    ),
    _RoleModel(
      title: 'Mentor',
      image: AppAssets.icMentor,
      backgroundColor: const Color(0xFFD8FFE8),
      appRoleValue: 'Mentor',          // Kotlin: "Mentor"
      roleId: 3,
    ),
    _RoleModel(
      title: 'Volunteer',
      image: AppAssets.icVolunteer,
      backgroundColor: const Color(0xFFFFF2E5),
      appRoleValue: 'Find Job',        // Kotlin: Volunteer → "Find Job"
      roleId: 4,
    ),
    _RoleModel(
      title: 'Project',
      image: AppAssets.icProject,
      backgroundColor: const Color(0xFFF0EDFF),
      appRoleValue: '',
      roleId: -1,
      comingSoon: true,
    ),
  ];

  bool _isLoading = false;

  _RoleModel? _findSelected() {
    for (final r in _roles) {
      if (r.isSelected) return r;
    }
    return null;
  }

  void _onRoleTap(int index) {
    setState(() {
      final tapped = _roles[index];
      if (tapped.isSelected) {
        tapped.isSelected = false;
      } else {
        for (final r in _roles) {
          r.isSelected = false;
        }
        tapped.isSelected = true;
      }
    });
  }

  // ── PATCHED: mirrors Kotlin RoleSelectedActivity.setupContinueButton() ────
  // Original Kotlin:
  //   saveRole(selectedCardName)          ← local save only
  //   startActivity(Intent(this, LoginActivity::class.java))
  //   finish()
  //
  // No updateRole API call here. That happens in HomeScreen after login.
  Future<void> _onContinue() async {
    final selected = _findSelected();
    if (selected == null || selected.comingSoon) return;

    setState(() => _isLoading = true);

    try {
      // 1. Save role locally — mirrors Kotlin LanguagePref.setAppRole()
      AppPrefs.instance.appRole = selected.appRoleValue;

      if (!mounted) return;

      // 2. Go to login — mirrors Kotlin startActivity(LoginActivity)
      context.go(AppRoutes.login);

    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // ── Button state — unchanged ───────────────────────────────────────────────

  String get _buttonLabel {
    final sel = _findSelected();
    if (sel == null) return 'Continue';
    if (sel.comingSoon) return 'Coming Soon...';
    return 'Continue';
  }

  bool get _buttonEnabled {
    final sel = _findSelected();
    if (sel == null) return false;
    if (sel.comingSoon) return false;
    return true;
  }

  // ── Build — unchanged ─────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Select Your Role'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ROW 1 – Intern/Fresher/Trainee (full width)
              Row(children: [
                Expanded(child: _buildRoleCard(0, fullWidth: true)),
              ]),
              const SizedBox(height: 16),

              // ROW 2 – Employer | Mentor
              Row(children: [
                Expanded(child: _buildRoleCard(1)),
                const SizedBox(width: 16),
                Expanded(child: _buildRoleCard(2)),
              ]),
              const SizedBox(height: 16),

              // ROW 3 – Volunteer | Project
              Row(children: [
                Expanded(child: _buildRoleCard(3)),
                const SizedBox(width: 16),
                Expanded(child: _buildRoleCard(4)),
              ]),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),

      // Continue button — unchanged
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
        child: SizedBox(
          height: 52,
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _buttonEnabled
              ? ElevatedButton(
            onPressed: _onContinue,
            child: Text(_buttonLabel),
          )
              : OutlinedButton(
            onPressed: null,
            child: Text(_buttonLabel),
          ),
        ),
      ),
    );
  }

  // ── Role card widget — unchanged ──────────────────────────────────────────

  Widget _buildRoleCard(int index, {bool fullWidth = false}) {
    final role            = _roles[index];
    final isSelected      = role.isSelected;
    final isOtherSelected = _findSelected() != null && !isSelected;

    return GestureDetector(
      onTap: () => _onRoleTap(index),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 300),
        opacity: isOtherSelected ? 0.35 : 1.0,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: fullWidth ? 210 : 180,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: role.backgroundColor,
            borderRadius: BorderRadius.circular(28),
            boxShadow: isSelected
                ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ]
                : [],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(role.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600)),

              if (role.comingSoon) ...[
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text('Coming Soon',
                      style: TextStyle(fontSize: 10, color: Colors.white)),
                ),
              ],

              const Spacer(),

              AnimatedScale(
                duration: const Duration(milliseconds: 300),
                scale: isSelected ? 1.15 : 1.0,
                child: Image.asset(role.image,
                    height: fullWidth ? 110 : 90),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

extension _IterableX<T> on Iterable<T> {
  T? firstWhereOrNull(bool Function(T) test) {
    for (final e in this) {
      if (test(e)) return e;
    }
    return null;
  }
}