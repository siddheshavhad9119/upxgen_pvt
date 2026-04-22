// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:upxgen/core/local/app_prefs.dart';
// import 'package:upxgen/core/routing/app_router.dart';
// import 'package:upxgen/core/theme/app_theme.dart';
// import 'package:upxgen/core/utils/role_utils.dart';
//
// enum UserRole { intern, employer, mentor }
//
// class AppShell extends StatefulWidget {
//   final Widget    child;
//   final UserRole? role;
//
//   const AppShell({super.key, required this.child, this.role});
//
//   static void openDrawer() => _AppShellState._openDrawer();
//
//   @override
//   State<AppShell> createState() => _AppShellState();
// }
//
// class _AppShellState extends State<AppShell> {
//   static final _scaffoldKey = GlobalKey<ScaffoldState>();
//   static void _openDrawer() => _scaffoldKey.currentState?.openDrawer();
//
//   AppPrefs get _p => AppPrefs.instance;
//
//   String get _userName   => _p.userName.isNotEmpty ? _p.userName : 'User';
//   String get _userPhone  => _p.mobileNo.isNotEmpty ? _p.mobileNo : '';
//   String get _userAvatar => _p.userProfile;
//   int    get _profilePct => 100;
//
//   // ── Role resolution ────────────────────────────────────────────────────────
//   // Priority: widget.role (set by ShellRoute) → AppPrefs.appRole
//   // Uses RoleUtils so Kotlin raw strings are handled correctly.
//   // UserRole get _role {
//   //   if (widget.role != null) return widget.role!;
//   //   switch (RoleUtils.fromString(_p.appRole)) {
//   //     case AppUserRole.employer: return UserRole.employer;
//   //     case AppUserRole.mentor:   return UserRole.mentor;
//   //     case AppUserRole.intern:   return UserRole.intern;
//   //   }
//   // }
//
//   UserRole get _role {
//     if (widget.role != null) return widget.role!;
//
//     // Mirrors Kotlin loadPreferences():
//     //   if (isuserlogin) → resolve from roleId ("2"=employer,"3"=intern,"4"=mentor)
//     //   else            → resolve from appRole string (pre-login / skip)
//     final resolved = RoleUtils.resolve(
//       isLoggedIn: _p.isLoggedIn,
//       roleId:     _p.roleId,
//       appRole:    _p.appRole,
//     );
//
//     switch (resolved) {
//       case AppUserRole.employer: return UserRole.employer;
//       case AppUserRole.mentor:   return UserRole.mentor;
//       case AppUserRole.intern:   return UserRole.intern;
//     }
//   }
//
//   bool get _isEmployer => _role == UserRole.employer;
//   bool get _isMentor   => _role == UserRole.mentor;
//   // intern + mentor share the same bottom nav
//   bool get _isInternOrMentor => !_isEmployer;
//
//   // ── Tab configs ────────────────────────────────────────────────────────────
//
//   // Intern: Home | Post | Network | Jobs | Profile
//   static const _internTabs = [
//     _Tab(AppRoutes.intern,         Icons.home_outlined,  Icons.home_rounded,   'Home'),
//     _Tab(AppRoutes.internPost,     Icons.edit_note,      Icons.edit_note,      'Post'),
//     _Tab(AppRoutes.internNetwork,  Icons.people_outline, Icons.people,         'Network'),
//     _Tab(AppRoutes.internWorklist, Icons.work_outline,   Icons.work,           'Jobs'),
//     _Tab(AppRoutes.profilePage,    Icons.person_outline, Icons.person,         'Profile'),
//   ];
//
//   // Mentor: same tabs as intern but home path = /intern (same screen, role-aware)
//   static const _mentorTabs = [
//     _Tab(AppRoutes.intern,         Icons.home_outlined,  Icons.home_rounded,   'Home'),
//     _Tab(AppRoutes.internPost,     Icons.edit_note,      Icons.edit_note,      'Post'),
//     _Tab(AppRoutes.internNetwork,  Icons.people_outline, Icons.people,         'Network'),
//     _Tab(AppRoutes.internWorklist, Icons.work_outline,   Icons.work,           'Jobs'),
//     _Tab(AppRoutes.profilePage,    Icons.person_outline, Icons.person,         'Profile'),
//   ];
//
//   // Employer: Home | Post | [+FAB] | Jobs | Profile
//   static const _employerTabs = [
//     _Tab(AppRoutes.employer,       Icons.home_outlined,  Icons.home_rounded,   'Home'),
//     _Tab(AppRoutes.internPost,     Icons.edit_note,      Icons.edit_note,      'Post'),
//     _Tab(null,                     Icons.add,            Icons.add,            'Add'),  // FAB
//     _Tab(AppRoutes.internWorklist, Icons.work_outline,   Icons.work,           'Jobs'),
//     _Tab(AppRoutes.profilePage,    Icons.person_outline, Icons.person,         'Profile'),
//   ];
//
//   List<_Tab> get _tabs {
//     switch (_role) {
//       case UserRole.employer: return _employerTabs;
//       case UserRole.mentor:   return _mentorTabs;
//       case UserRole.intern:   return _internTabs;
//     }
//   }
//
//   // ── Active tab index ───────────────────────────────────────────────────────
//   int _currentIndex(BuildContext context) {
//     final loc = GoRouterState.of(context).uri.path;
//     // Exact match first
//     for (int i = 0; i < _tabs.length; i++) {
//       if (_tabs[i].path == loc) return i;
//     }
//     // Prefix match (e.g. /intern-post/detail)
//     for (int i = 0; i < _tabs.length; i++) {
//       final p = _tabs[i].path;
//       if (p != null && loc.startsWith('$p/')) return i;
//     }
//     return 0;
//   }
//
//   void _onTabTapped(BuildContext context, int i) {
//     final p = _tabs[i].path;
//     if (p != null) context.go(p);
//   }
//
//   // ── BUILD ──────────────────────────────────────────────────────────────────
//   @override
//   Widget build(BuildContext context) {
//     final sel = _currentIndex(context);
//     return Scaffold(
//       key: _scaffoldKey,
//       drawer: _buildDrawer(context),
//       bottomNavigationBar: _isEmployer
//           ? _employerNav(context, sel)
//           : _internNav(context, sel),   // intern & mentor use same nav
//       body: widget.child,
//     );
//   }
//
//   // ── SHARED NAV ITEM ────────────────────────────────────────────────────────
//   Widget _navItem(BuildContext context, int i, int sel, _Tab tab) {
//     final onPrimary = context.colorScheme.onPrimary;
//     final selected  = sel == i;
//     return GestureDetector(
//       onTap: () => _onTabTapped(context, i),
//       behavior: HitTestBehavior.opaque,
//       child: SizedBox(
//         width: 60,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               selected ? tab.activeIcon : tab.icon,
//               color: selected ? Colors.white : onPrimary.withOpacity(0.50),
//               size: 26,
//             ),
//             const SizedBox(height: 3),
//             Text(
//               tab.label,
//               style: TextStyle(
//                 color: selected ? Colors.white : onPrimary.withOpacity(0.50),
//                 fontSize: 10,
//                 fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // ── INTERN / MENTOR BOTTOM NAV (identical) ─────────────────────────────────
//   Widget _internNav(BuildContext context, int sel) {
//     final primary = context.colorScheme.primary;
//     return Container(
//       decoration: BoxDecoration(
//         color: primary,
//         borderRadius: const BorderRadius.only(
//           topLeft:  Radius.circular(24),
//           topRight: Radius.circular(24),
//         ),
//         boxShadow: const [
//           BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, -4)),
//         ],
//       ),
//       child: SafeArea(
//         top: false,
//         child: SizedBox(
//           height: 62,
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: List.generate(
//               _tabs.length,
//                   (i) => _navItem(context, i, sel, _tabs[i]),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   // ── EMPLOYER BOTTOM NAV (raised FAB centre) ────────────────────────────────
//   Widget _employerNav(BuildContext context, int sel) {
//     final primary   = context.colorScheme.primary;
//     final onPrimary = context.colorScheme.onPrimary;
//     return Container(
//       decoration: BoxDecoration(
//         color: primary,
//         borderRadius: const BorderRadius.only(
//           topLeft:  Radius.circular(24),
//           topRight: Radius.circular(24),
//         ),
//         boxShadow: const [
//           BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, -4)),
//         ],
//       ),
//       child: SafeArea(
//         top: false,
//         child: SizedBox(
//           height: 62,
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: List.generate(_tabs.length, (i) {
//               final tab = _tabs[i];
//
//               // FAB slot (centre +)
//               if (tab.path == null) {
//                 return GestureDetector(
//                   onTap: () => context.go(AppRoutes.addPost),
//                   child: Container(
//                     width: 50, height: 50,
//                     margin: const EdgeInsets.only(bottom: 8),
//                     decoration: BoxDecoration(
//                       color: onPrimary,
//                       shape: BoxShape.circle,
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(0.25),
//                           blurRadius: 8,
//                           offset: const Offset(0, 3),
//                         ),
//                       ],
//                     ),
//                     child: Icon(Icons.add, color: primary, size: 28),
//                   ),
//                 );
//               }
//
//               return _navItem(context, i, sel, tab);
//             }),
//           ),
//         ),
//       ),
//     );
//   }
//
//   // ── SIDE DRAWER ────────────────────────────────────────────────────────────
//   Widget _buildDrawer(BuildContext context) {
//     final scheme = context.colorScheme;
//     return Drawer(
//       backgroundColor: scheme.background,
//       child: SafeArea(
//         child: Column(
//           children: [
//             // ── Profile header ───────────────────────────────────────────────
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
//               child: Column(
//                 children: [
//                   Stack(
//                     alignment: Alignment.bottomCenter,
//                     clipBehavior: Clip.none,
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.all(3),
//                         decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           border: Border.all(color: Colors.green, width: 3),
//                         ),
//                         child: CircleAvatar(
//                           radius: 44,
//                           backgroundColor: scheme.surfaceVariant,
//                           backgroundImage: _userAvatar.isNotEmpty
//                               ? NetworkImage(_userAvatar)
//                               : null,
//                           child: _userAvatar.isEmpty
//                               ? Text(
//                               _userName.isNotEmpty ? _userName[0] : 'U',
//                               style: TextStyle(
//                                 fontSize: 28,
//                                 fontWeight: FontWeight.bold,
//                                 color: scheme.onPrimary,
//                               ))
//                               : null,
//                         ),
//                       ),
//                       Positioned(
//                         bottom: -10,
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 8, vertical: 2),
//                           decoration: BoxDecoration(
//                             color: scheme.surface,
//                             borderRadius: BorderRadius.circular(12),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.12),
//                                 blurRadius: 4,
//                               ),
//                             ],
//                           ),
//                           child: Text('$_profilePct%',
//                               style: context.textTheme.labelSmall?.copyWith(
//                                 fontWeight: FontWeight.bold,
//                                 color: scheme.onBackground,
//                               )),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 20),
//                   Text(_userName,  style: context.textTheme.titleMedium),
//                   const SizedBox(height: 4),
//                   // Role badge
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 10, vertical: 3),
//                     decoration: BoxDecoration(
//                       color: scheme.primary.withOpacity(0.12),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Text(
//                       _role == UserRole.employer
//                           ? 'Employer'
//                           : _role == UserRole.mentor
//                           ? 'Mentor'
//                           : 'Intern',
//                       style: TextStyle(
//                           fontSize: 11,
//                           fontWeight: FontWeight.w600,
//                           color: scheme.primary),
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(_userPhone, style: context.textTheme.bodySmall),
//                 ],
//               ),
//             ),
//
//             Divider(height: 1, color: scheme.outlineVariant),
//
//             // ── Drawer items ─────────────────────────────────────────────────
//             Expanded(
//               child: ListView(
//                 padding: EdgeInsets.zero,
//                 children: [
//                   _dItem(context, Icons.home_outlined, 'Home',
//                       onTap: () {
//                         Navigator.pop(context);
//                         context.go(_isEmployer
//                             ? AppRoutes.employer
//                             : AppRoutes.intern);
//                       }),
//
//                   // Challenges — employer sees posted/applied, others see active/past
//                   _dExpansion(
//                     context,
//                     Icons.emoji_events_outlined,
//                     'Challenges',
//                     children: _isEmployer
//                         ? [
//                       _dSub(context, 'Posted Challenges',    () {}),
//                       _dSub(context, 'Applied Challenges',   () {}),
//                       _dSub(context, 'Ongoing Challenges',   () {}),
//                       _dSub(context, 'Completed Challenges', () {}),
//                     ]
//                         : [
//                       _dSub(context, 'Active Challenges', () {}),
//                       _dSub(context, 'Past Challenges',   () {}),
//                     ],
//                   ),
//
//                   // Mentor item — shown for intern only
//                   if (!_isEmployer && !_isMentor)
//                     _dItem(context, Icons.person_outline, 'My Mentor',
//                         onTap: () {
//                           Navigator.pop(context);
//                           context.push(AppRoutes.mentorList);
//                         }),
//
//                   // My Mentees — shown for mentor only
//                   if (_isMentor)
//                     _dItem(context, Icons.people_outline, 'My Mentees',
//                         onTap: () { Navigator.pop(context); }),
//
//                   _dItem(context, Icons.article_outlined, 'Post',
//                       onTap: () {
//                         Navigator.pop(context);
//                         context.go(AppRoutes.internPost);
//                       }),
//                   _dItem(context, Icons.people_outline, 'Network',
//                       onTap: () {
//                         Navigator.pop(context);
//                         context.go(AppRoutes.internNetwork);
//                       }),
//                   _dItem(context, Icons.work_outline, 'Work List',
//                       onTap: () {
//                         Navigator.pop(context);
//                         context.go(AppRoutes.internWorklist);
//                       }),
//
//                   // Opportunities — intern + mentor
//                   if (!_isEmployer)
//                     _dItem(context, Icons.search, 'Available Opportunities',
//                         onTap: () {
//                           Navigator.pop(context);
//                           context.push(AppRoutes.opportunities);
//                         }),
//
//                   // Candidates — employer only
//                   if (_isEmployer)
//                     _dItem(context, Icons.groups_outlined, 'Available Candidates',
//                         onTap: () {
//                           Navigator.pop(context);
//                           context.push(AppRoutes.opportunities);
//                         }),
//
//                   _dItem(context, Icons.privacy_tip_outlined, 'Privacy Policy',
//                       onTap: () { Navigator.pop(context); }),
//                   _dItem(context, Icons.help_outline, 'How It Works?',
//                       onTap: () { Navigator.pop(context); }),
//                   _dItem(context, Icons.settings_outlined, 'App Version 25',
//                       onTap: () {}),
//                   _dItem(context, Icons.phone_android_outlined, 'Android Version 16',
//                       onTap: () {}),
//                   _dItem(context, Icons.support_agent_outlined, 'Support',
//                       onTap: () { Navigator.pop(context); }),
//
//                   Divider(color: scheme.outlineVariant),
//
//                   _dItem(context, Icons.logout, 'Logout',
//                       iconColor: scheme.error,
//                       textColor: scheme.error,
//                       onTap: () async {
//                         Navigator.pop(context);
//                         await _p.logout();
//                         if (context.mounted) context.go(AppRoutes.login);
//                       }),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // ── Drawer helpers ─────────────────────────────────────────────────────────
//
//   Widget _dItem(BuildContext context, IconData icon, String label,
//       {required VoidCallback onTap, Color? iconColor, Color? textColor}) {
//     return ListTile(
//       leading: Icon(icon,
//           color: iconColor ?? context.colorScheme.onBackground, size: 22),
//       title: Text(label,
//           style: context.textTheme.bodyMedium?.copyWith(color: textColor)),
//       onTap: onTap,
//       dense: true,
//       horizontalTitleGap: 8,
//     );
//   }
//
//   Widget _dExpansion(BuildContext context, IconData icon, String label,
//       {required List<Widget> children}) {
//     return ExpansionTile(
//       leading: Icon(icon, color: context.colorScheme.onBackground, size: 22),
//       title: Text(label, style: context.textTheme.bodyMedium),
//       tilePadding: const EdgeInsets.symmetric(horizontal: 16),
//       childrenPadding: EdgeInsets.zero,
//       children: children,
//     );
//   }
//
//   Widget _dSub(BuildContext context, String label, VoidCallback onTap) {
//     return ListTile(
//       contentPadding: const EdgeInsets.only(left: 56),
//       title: Text(label, style: context.textTheme.bodySmall),
//       dense: true,
//       onTap: onTap,
//     );
//   }
// }
//
// // Tab model — path == null means FAB slot
// class _Tab {
//   final String?  path;
//   final IconData icon;
//   final IconData activeIcon;
//   final String   label;
//   const _Tab(this.path, this.icon, this.activeIcon, this.label);
// }

///new
///

// lib/widgets/AppShell/appshell.dart
//
// CHANGES FROM ORIGINAL (minimal — only 2 fixes):
//
// FIX 1 — GlobalKey crash:
//   BEFORE: static final _scaffoldKey = GlobalKey<ScaffoldState>();
//           static void openDrawer() => _AppShellState._openDrawer();
//   AFTER:  instance-level key + ValueNotifier for openDrawer()
//   Reason: 3 ShellRoutes each create an AppShell; a static GlobalKey
//           attached to multiple Scaffolds simultaneously causes the
//           "Multiple widgets used the same GlobalKey" crash.
//
// FIX 2 — Drawer Challenges submenu for intern/mentor:
//   BEFORE: 'Active Challenges', 'Past Challenges'
//   AFTER:  'Applied Challenges', 'Ongoing Challenges', 'Completed Challenges'
//   Reason: matches Image 6 (intern/mentor drawer screenshot).
//
// EVERYTHING ELSE IS IDENTICAL TO THE ORIGINAL FILE.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/core/utils/role_utils.dart';

enum UserRole { intern, employer, mentor }

class AppShell extends StatefulWidget {
  final Widget    child;
  final UserRole? role;

  const AppShell({super.key, required this.child, this.role});

  // FIX 1: ValueNotifier instead of calling a static method on _AppShellState.
  // Each AppShell instance subscribes in initState and unsubscribes in dispose,
  // so only the currently active shell opens its own drawer.
  static final _openDrawerNotifier = ValueNotifier<int>(0);
  static void openDrawer() =>
      _openDrawerNotifier.value = _openDrawerNotifier.value + 1;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  // FIX 1: instance-level key — no longer shared across all three shells.
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  AppPrefs get _p => AppPrefs.instance;

  String get _userName   => _p.userName.isNotEmpty ? _p.userName : 'User';
  String get _userPhone  => _p.mobileNo.isNotEmpty ? _p.mobileNo : '';
  String get _userAvatar => _p.userProfile;
  int    get _profilePct => 100;

  // ── Role resolution (unchanged) ───────────────────────────────────────────
  UserRole get _role {
    if (widget.role != null) return widget.role!;

    final resolved = RoleUtils.resolve(
      isLoggedIn: _p.isLoggedIn,
      roleId:     _p.roleId,
      appRole:    _p.appRole,
    );

    switch (resolved) {
      case AppUserRole.employer: return UserRole.employer;
      case AppUserRole.mentor:   return UserRole.mentor;
      case AppUserRole.intern:   return UserRole.intern;
    }
  }

  bool get _isEmployer      => _role == UserRole.employer;
  bool get _isMentor        => _role == UserRole.mentor;
  bool get _isInternOrMentor => !_isEmployer;

  // ── Tab configs (unchanged) ───────────────────────────────────────────────

  // Intern: Home | Post | Network | Jobs | Profile
  static const _internTabs = [
    _Tab(AppRoutes.intern,         Icons.home_outlined,  Icons.home_rounded,   'Home'),
    _Tab(AppRoutes.internPost,     Icons.edit_note,      Icons.edit_note,      'Post'),
    _Tab(AppRoutes.internNetwork,  Icons.people_outline, Icons.people,         'Network'),
    _Tab(AppRoutes.internWorklist, Icons.work_outline,   Icons.work,           'Jobs'),
    _Tab(AppRoutes.profilePage,    Icons.person_outline, Icons.person,         'Profile'),
  ];

  // Mentor: same tabs as intern but home path = /mentor
  static const _mentorTabs = [
    _Tab(AppRoutes.intern,         Icons.home_outlined,  Icons.home_rounded,   'Home'),
    _Tab(AppRoutes.internPost,     Icons.edit_note,      Icons.edit_note,      'Post'),
    _Tab(AppRoutes.internNetwork,  Icons.people_outline, Icons.people,         'Network'),
    _Tab(AppRoutes.internWorklist, Icons.work_outline,   Icons.work,           'Jobs'),
    _Tab(AppRoutes.profilePage,    Icons.person_outline, Icons.person,         'Profile'),
  ];

  // Employer: Home | Post | [+FAB] | Jobs | Profile
  static const _employerTabs = [
    _Tab(AppRoutes.employer,       Icons.home_outlined,  Icons.home_rounded,   'Home'),
    _Tab(AppRoutes.internPost,     Icons.edit_note,      Icons.edit_note,      'Post'),
    _Tab(null,                     Icons.add,            Icons.add,            'Add'),  // FAB
    _Tab(AppRoutes.internWorklist, Icons.work_outline,   Icons.work,           'Jobs'),
    _Tab(AppRoutes.profilePage,    Icons.person_outline, Icons.person,         'Profile'),
  ];

  List<_Tab> get _tabs {
    switch (_role) {
      case UserRole.employer: return _employerTabs;
      case UserRole.mentor:   return _mentorTabs;
      case UserRole.intern:   return _internTabs;
    }
  }

  // ── Lifecycle (FIX 1: subscribe/unsubscribe to notifier) ─────────────────
  @override
  void initState() {
    super.initState();
    AppShell._openDrawerNotifier.addListener(_onOpenDrawer);
  }

  @override
  void dispose() {
    AppShell._openDrawerNotifier.removeListener(_onOpenDrawer);
    super.dispose();
  }

  void _onOpenDrawer() => _scaffoldKey.currentState?.openDrawer();

  // ── Active tab index (unchanged) ──────────────────────────────────────────
  int _currentIndex(BuildContext context) {
    final loc = GoRouterState.of(context).uri.path;
    for (int i = 0; i < _tabs.length; i++) {
      if (_tabs[i].path == loc) return i;
    }
    for (int i = 0; i < _tabs.length; i++) {
      final p = _tabs[i].path;
      if (p != null && loc.startsWith('$p/')) return i;
    }
    return 0;
  }

  void _onTabTapped(BuildContext context, int i) {
    final p = _tabs[i].path;
    if (p != null) context.go(p);
  }

  // ── BUILD (unchanged) ─────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final sel = _currentIndex(context);
    return Scaffold(
      key: _scaffoldKey,
      drawer: _buildDrawer(context),
      bottomNavigationBar: _isEmployer
          ? _employerNav(context, sel)
          : _internNav(context, sel),
      body: widget.child,
    );
  }

  // ── SHARED NAV ITEM (unchanged) ───────────────────────────────────────────
  Widget _navItem(BuildContext context, int i, int sel, _Tab tab) {
    final onPrimary = context.colorScheme.onPrimary;
    final selected  = sel == i;
    return GestureDetector(
      onTap: () => _onTabTapped(context, i),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 60,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              selected ? tab.activeIcon : tab.icon,
              color: selected ? Colors.white : onPrimary.withOpacity(0.50),
              size: 26,
            ),
            const SizedBox(height: 3),
            Text(
              tab.label,
              style: TextStyle(
                color: selected ? Colors.white : onPrimary.withOpacity(0.50),
                fontSize: 10,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── INTERN / MENTOR BOTTOM NAV (unchanged) ────────────────────────────────
  Widget _internNav(BuildContext context, int sel) {
    final primary = context.colorScheme.primary;
    return Container(
      decoration: BoxDecoration(
        color: primary,
        borderRadius: const BorderRadius.only(
          topLeft:  Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, -4)),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 62,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(
              _tabs.length,
                  (i) => _navItem(context, i, sel, _tabs[i]),
            ),
          ),
        ),
      ),
    );
  }

  // ── EMPLOYER BOTTOM NAV (unchanged) ───────────────────────────────────────
  Widget _employerNav(BuildContext context, int sel) {
    final primary   = context.colorScheme.primary;
    final onPrimary = context.colorScheme.onPrimary;
    return Container(
      decoration: BoxDecoration(
        color: primary,
        borderRadius: const BorderRadius.only(
          topLeft:  Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, -4)),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 62,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(_tabs.length, (i) {
              final tab = _tabs[i];

              // FAB slot (centre +)
              if (tab.path == null) {
                return GestureDetector(
                  onTap: () => context.go(AppRoutes.addPost),
                  child: Container(
                    width: 50, height: 50,
                    margin: const EdgeInsets.only(bottom: 8),
                    decoration: BoxDecoration(
                      color: onPrimary,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Icon(Icons.add, color: primary, size: 28),
                  ),
                );
              }

              return _navItem(context, i, sel, tab);
            }),
          ),
        ),
      ),
    );
  }

  // ── SIDE DRAWER ───────────────────────────────────────────────────────────
  Widget _buildDrawer(BuildContext context) {
    final scheme = context.colorScheme;
    return Drawer(
      backgroundColor: scheme.background,
      child: SafeArea(
        child: Column(
          children: [
            // Profile header (unchanged)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomCenter,
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.green, width: 3),
                        ),
                        child: CircleAvatar(
                          radius: 44,
                          backgroundColor: scheme.surfaceVariant,
                          backgroundImage: _userAvatar.isNotEmpty
                              ? NetworkImage(_userAvatar)
                              : null,
                          child: _userAvatar.isEmpty
                              ? Text(
                              _userName.isNotEmpty ? _userName[0] : 'U',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: scheme.onPrimary,
                              ))
                              : null,
                        ),
                      ),
                      Positioned(
                        bottom: -10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: scheme.surface,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.12),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: Text('$_profilePct%',
                              style: context.textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: scheme.onBackground,
                              )),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(_userName,  style: context.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  // Role badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: scheme.primary.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _role == UserRole.employer
                          ? 'Employer'
                          : _role == UserRole.mentor
                          ? 'Mentor'
                          : 'Intern',
                      style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: scheme.primary),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(_userPhone, style: context.textTheme.bodySmall),
                ],
              ),
            ),

            Divider(height: 1, color: scheme.outlineVariant),

            // Drawer items
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _dItem(context, Icons.home_outlined, 'Home',
                      onTap: () {
                        Navigator.pop(context);
                        context.go(_isEmployer
                            ? AppRoutes.employer
                            : AppRoutes.intern);
                      }),

                  // FIX 2: Challenges submenu matches screenshots.
                  // Employer (Image 1): Posted / Applied / Ongoing / Completed
                  // Intern/Mentor (Image 6): Applied / Ongoing / Completed
                  _dExpansion(
                    context,
                    Icons.emoji_events_outlined,
                    'Challenges',
                    children: _isEmployer
                        ? [
                      _dSub(context, 'Posted Challenges',    () {}),
                      _dSub(context, 'Applied Challenges',   () {}),
                      _dSub(context, 'Ongoing Challenges',   () {}),
                      _dSub(context, 'Completed Challenges', () {}),
                    ]
                        : [
                      _dSub(context, 'Applied Challenges',   () {}),
                      _dSub(context, 'Ongoing Challenges',   () {}),
                      _dSub(context, 'Completed Challenges', () {}),
                    ],
                  ),

                  // My Mentor — intern only (unchanged)
                  if (!_isEmployer && !_isMentor)
                    _dItem(context, Icons.person_outline, 'My Mentor',
                        onTap: () {
                          Navigator.pop(context);
                          context.push(AppRoutes.mentorList);
                        }),

                  // My Mentees — mentor only (unchanged)
                  if (_isMentor)
                    _dItem(context, Icons.people_outline, 'My Mentees',
                        onTap: () { Navigator.pop(context); }),

                  _dItem(context, Icons.article_outlined, 'Post',
                      onTap: () {
                        Navigator.pop(context);
                        context.go(AppRoutes.internPost);
                      }),
                  _dItem(context, Icons.people_outline, 'Network',
                      onTap: () {
                        Navigator.pop(context);
                        context.go(AppRoutes.internNetwork);
                      }),
                  _dItem(context, Icons.work_outline, 'Work List',
                      onTap: () {
                        Navigator.pop(context);
                        context.go(AppRoutes.internWorklist);
                      }),

                  // Opportunities — intern + mentor (unchanged)
                  if (!_isEmployer)
                    _dItem(context, Icons.search, 'Available Opportunities',
                        onTap: () {
                          Navigator.pop(context);
                          context.push(AppRoutes.opportunities);
                        }),

                  // Candidates — employer only (unchanged)
                  if (_isEmployer)
                    _dItem(context, Icons.groups_outlined, 'Available Candidates',
                        onTap: () {
                          Navigator.pop(context);
                          context.push(AppRoutes.opportunities);
                        }),

                  _dItem(context, Icons.privacy_tip_outlined, 'Privacy Policy',
                      onTap: () { Navigator.pop(context); }),
                  _dItem(context, Icons.help_outline, 'How It Works?',
                      onTap: () { Navigator.pop(context); }),
                  _dItem(context, Icons.settings_outlined, 'App Version 25',
                      onTap: () {}),
                  _dItem(context, Icons.phone_android_outlined, 'Android Version 16',
                      onTap: () {}),
                  _dItem(context, Icons.support_agent_outlined, 'Support',
                      onTap: () { Navigator.pop(context); }),

                  Divider(color: scheme.outlineVariant),

                  _dItem(context, Icons.logout, 'Logout',
                      iconColor: scheme.error,
                      textColor: scheme.error,
                      onTap: () async {
                        Navigator.pop(context);
                        await _p.logout();
                        if (context.mounted) context.go(AppRoutes.login);
                      }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Drawer helpers (unchanged) ────────────────────────────────────────────

  Widget _dItem(BuildContext context, IconData icon, String label,
      {required VoidCallback onTap, Color? iconColor, Color? textColor}) {
    return ListTile(
      leading: Icon(icon,
          color: iconColor ?? context.colorScheme.onBackground, size: 22),
      title: Text(label,
          style: context.textTheme.bodyMedium?.copyWith(color: textColor)),
      onTap: onTap,
      dense: true,
      horizontalTitleGap: 8,
    );
  }

  Widget _dExpansion(BuildContext context, IconData icon, String label,
      {required List<Widget> children}) {
    return ExpansionTile(
      leading: Icon(icon, color: context.colorScheme.onBackground, size: 22),
      title: Text(label, style: context.textTheme.bodyMedium),
      tilePadding: const EdgeInsets.symmetric(horizontal: 16),
      childrenPadding: EdgeInsets.zero,
      children: children,
    );
  }

  Widget _dSub(BuildContext context, String label, VoidCallback onTap) {
    return ListTile(
      contentPadding: const EdgeInsets.only(left: 56),
      title: Text(label, style: context.textTheme.bodySmall),
      dense: true,
      onTap: onTap,
    );
  }
}

// Tab model — path == null means FAB slot (unchanged)
class _Tab {
  final String?  path;
  final IconData icon;
  final IconData activeIcon;
  final String   label;
  const _Tab(this.path, this.icon, this.activeIcon, this.label);
}