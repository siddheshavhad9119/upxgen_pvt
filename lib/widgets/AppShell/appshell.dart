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

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';

enum UserRole { intern, employer, mentor }

// ═══════════════════════════════════════════════════════════════════════════════
// APPSHELL
//
// Mirrors Kotlin MainActivity + bottom_navbar.xml exactly:
//
// bottom_navbar.xml has 6 items:
//   home | post | fab(add) | network | worklist | profile
//
// Role-based visibility (matches Kotlin setupBottomNavVisibility()):
//   roleId "3" Intern  → network VISIBLE,  fab HIDDEN  → 5 tabs shown
//   roleId "4" Mentor  → network VISIBLE,  fab HIDDEN  → 5 tabs shown
//   roleId "2" Employer→ network HIDDEN,   fab VISIBLE → 5 tabs shown
//
// Visual tab order (matches images):
//   Intern/Mentor: Home | Post | Network | WorkList | Profile
//   Employer:      Home | Post | +       | WorkList | Profile
//
// Label behavior (matches Kotlin BottomNavigationView default):
//   ONLY the selected tab shows its label below the icon.
//   Unselected tabs show icon only — no label.
//
// The centre + for employer is a PLAIN nav item (same height/size as others)
// NOT a raised circle — the raised circle is the speed-dial FAB overlay.
// ═══════════════════════════════════════════════════════════════════════════════

class AppShell extends StatefulWidget {
  final Widget child;

  const AppShell({super.key, required this.child});

  static final _openDrawerNotifier = ValueNotifier<int>(0);
  static void openDrawer() =>
      _openDrawerNotifier.value = _openDrawerNotifier.value + 1;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell>
    with SingleTickerProviderStateMixin {

  final _scaffoldKey = GlobalKey<ScaffoldState>();

  // ── Speed dial (employer home only) ───────────────────────────────────────
  bool _speedDialOpen = false;
  late final AnimationController _dialCtrl;
  late final Animation<double>   _dialAnim;

  AppPrefs get _p => AppPrefs.instance;

  // ── Role — matches Kotlin AppRole values exactly ──────────────────────────
  // Kotlin RoleSelectedActivity.saveRole() saves:
  //   Employer  → "Hire Top Talent"
  //   Intern    → "Find Job"
  //   Mentor    → "Mentor"
  // Also check roleId as fallback (set after API login response)
  //   roleId "2" = Employer, "3" = Intern, "4" = Mentor
  UserRole get _role {
    // Primary: appRole string (set at role selection screen)
    final appRole = _p.appRole;
    if (appRole == 'Hire Top Talent') return UserRole.employer;
    if (appRole == 'Mentor')          return UserRole.mentor;
    if (appRole == 'Find Job')        return UserRole.intern;

    // Fallback: roleId from API login response
    final roleId = _p.roleId;
    if (roleId == '2') return UserRole.employer;
    if (roleId == '4') return UserRole.mentor;

    // Final fallback: appRole lowercase check
    final lower = appRole.toLowerCase();
    if (lower == 'employer')          return UserRole.employer;
    if (lower == 'mentor')            return UserRole.mentor;

    return UserRole.intern;
  }

  bool get _isEmployer => _role == UserRole.employer;
  bool get _isMentor   => _role == UserRole.mentor;

  String get _homeRoute {
    switch (_role) {
      case UserRole.employer: return AppRoutes.employer;
      case UserRole.mentor:   return AppRoutes.mentor;
      case UserRole.intern:   return AppRoutes.home;
    }
  }

  String get _worklistRoute =>
      _isEmployer ? AppRoutes.worklistEmployer : AppRoutes.worklist;

  // ── User info ──────────────────────────────────────────────────────────────
  String get _userName   => _p.userName.isNotEmpty ? _p.userName : 'User';
  String get _userPhone  => _p.mobileNo.isNotEmpty ? _p.mobileNo : '';
  String get _userAvatar => _p.userProfile;
  int    get _profilePct => 100;

  // ── Drawer colors ──────────────────────────────────────────────────────────
  static const Color _kDrawerBg    = Color(0xFFEEF2F7);
  static const Color _kDrawerWhite = Color(0xFFFFFFFF);

  // ── Lifecycle ──────────────────────────────────────────────────────────────
  @override
  void initState() {
    super.initState();
    AppShell._openDrawerNotifier.addListener(_onOpenDrawer);
    _dialCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 220));
    _dialAnim =
        CurvedAnimation(parent: _dialCtrl, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    AppShell._openDrawerNotifier.removeListener(_onOpenDrawer);
    _dialCtrl.dispose();
    super.dispose();
  }

  void _onOpenDrawer() => _scaffoldKey.currentState?.openDrawer();

  void _toggleDial() {
    setState(() => _speedDialOpen = !_speedDialOpen);
    _speedDialOpen ? _dialCtrl.forward() : _dialCtrl.reverse();
  }

  // ── Current tab index ──────────────────────────────────────────────────────
  int _currentIndex(BuildContext context) {
    final loc = GoRouterState.of(context).uri.path;
    if (loc == AppRoutes.home ||
        loc == AppRoutes.employer ||
        loc == AppRoutes.mentor)           return 0;
    if (loc == AppRoutes.post)             return 1;
    if (loc == AppRoutes.network)          return 2; // employer never goes here via tab
    if (loc == AppRoutes.addPost)          return 2; // employer's slot 2
    if (loc == AppRoutes.worklist ||
        loc == AppRoutes.worklistEmployer) return 3;
    if (loc == AppRoutes.profile)          return 4;
    return 0;
  }

  // ── BUILD ──────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final sel            = _currentIndex(context);
    final onEmployerHome = _isEmployer &&
        GoRouterState.of(context).uri.path == AppRoutes.employer;

    return Scaffold(
      key:                 _scaffoldKey,
      drawer:              _buildDrawer(context),
      bottomNavigationBar: _buildBottomNav(context, sel),
      body:                widget.child,
      // Speed dial FAB — only on employer home
      floatingActionButton:
      onEmployerHome ? _buildSpeedDial(context) : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // BOTTOM NAV
  //
  // Key differences from previous version:
  // 1. ONLY selected tab shows label — unselected shows icon only
  //    (matches Kotlin BottomNavigationView default behavior)
  // 2. Employer centre + is a PLAIN icon item (same size/weight as others)
  //    NOT a raised white circle
  // 3. Tab order matches bottom_navbar.xml:
  //    Intern:   Home(0) | Post(1) | Network(2) | WorkList(3) | Profile(4)
  //    Employer: Home(0) | Post(1) | +(2)       | WorkList(3) | Profile(4)
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _buildBottomNav(BuildContext context, int sel) {
    final primary   = context.colorScheme.primary;

    return Container(
      decoration: BoxDecoration(
        color: primary,
        borderRadius: const BorderRadius.only(
          topLeft:  Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: const [
          BoxShadow(
              color: Colors.black26, blurRadius: 12, offset: Offset(0, -4)),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 62,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              // ── 0: Home ───────────────────────────────────────────────────
              _navItem(context, sel,
                  index:      0,
                  icon:       Icons.home_outlined,
                  activeIcon: Icons.home_rounded,
                  label:      'Home',
                  onTap:      () => context.go(_homeRoute)),

              // ── 1: Post ───────────────────────────────────────────────────
              _navItem(context, sel,
                  index:      1,
                  icon:       Icons.edit_note,
                  activeIcon: Icons.edit_note,
                  label:      'Post',
                  onTap:      () => context.go(AppRoutes.post)),

              // ── 2: Network (intern/mentor) OR + Add (employer) ────────────
              // Both are PLAIN items — same icon size, same alignment as others.
              // No raised circle for + (that's the speed dial FAB overlay).
              if (_isEmployer)
                _navItem(context, sel,
                    index:      2,
                    icon:       Icons.add,
                    activeIcon: Icons.add,
                    label:      'Add',
                    onTap:      () => context.go(AppRoutes.addPost))
              else
                _navItem(context, sel,
                    index:      2,
                    icon:       Icons.people_outline,
                    activeIcon: Icons.people,
                    label:      'Network',
                    onTap:      () => context.go(AppRoutes.network)),

              // ── 3: WorkList ───────────────────────────────────────────────
              _navItem(context, sel,
                  index:      3,
                  icon:       Icons.work_outline,
                  activeIcon: Icons.work,
                  label:      'Jobs',
                  onTap:      () => context.go(_worklistRoute)),

              // ── 4: Profile ────────────────────────────────────────────────
              _navItem(context, sel,
                  index:      4,
                  icon:       Icons.person_outline,
                  activeIcon: Icons.person,
                  label:      'Profile',
                  onTap:      () => context.go(AppRoutes.profile)),
            ],
          ),
        ),
      ),
    );
  }

  // ── Single nav item ────────────────────────────────────────────────────────
  // Label shown ONLY when selected — matches Kotlin BottomNavigationView
  Widget _navItem(BuildContext context, int sel, {
    required int          index,
    required IconData     icon,
    required IconData     activeIcon,
    required String       label,
    required VoidCallback onTap,
  }) {
    final onPrimary = context.colorScheme.onPrimary;
    final selected  = sel == index;

    return GestureDetector(
      onTap:    onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 60,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize:      MainAxisSize.min,
          children: [
            Icon(
              selected ? activeIcon : icon,
              color: selected
                  ? Colors.white
                  : onPrimary.withOpacity(0.55),
              size: 26,
            ),
            // ── Label: only when selected (matches Kotlin) ─────────────────
            if (selected) ...[
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  color:      Colors.white,
                  fontSize:   10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // SPEED DIAL FAB (employer home only)
  // This is the fabMain from Kotlin — blue circle with 👥 icon
  // Opens Network + Chat pill buttons above it
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _buildSpeedDial(BuildContext context) {
    return Column(
      mainAxisSize:        MainAxisSize.min,
      crossAxisAlignment:  CrossAxisAlignment.end,
      children: [
        // Animated Network + Chat pills
        FadeTransition(
          opacity: _dialAnim,
          child: ScaleTransition(
            scale:     _dialAnim,
            alignment: Alignment.bottomRight,
            child: Column(
              mainAxisSize:       MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _dialPill(context,
                    icon:  Icons.people,
                    label: 'Network',
                    onTap: () {
                      _toggleDial();
                      context.go(AppRoutes.network);
                    }),
                const SizedBox(height: 12),
                _dialPill(context,
                    icon:  Icons.chat_bubble_outline,
                    label: 'Chat',
                    onTap: () {
                      _toggleDial();
                      context.push(AppRoutes.chatList);
                    }),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
        // Main FAB — blue circle, 👥 / ✕
        GestureDetector(
          onTap: _toggleDial,
          child: Container(
            width:  56,
            height: 56,
            decoration: BoxDecoration(
              color: context.colorScheme.primary,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                    color:      Colors.black.withOpacity(0.25),
                    blurRadius: 10,
                    offset:     const Offset(0, 4)),
              ],
            ),
            child: Icon(
              _speedDialOpen ? Icons.close : Icons.people,
              color: Colors.white,
              size:  26,
            ),
          ),
        ),
      ],
    );
  }

  Widget _dialPill(BuildContext context, {
    required IconData     icon,
    required String       label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color:        context.colorScheme.surface,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
                color:      Colors.black.withOpacity(0.15),
                blurRadius: 10,
                offset:     const Offset(0, 4)),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: context.colorScheme.primary, size: 22),
            const SizedBox(width: 10),
            Text(label, style: context.textTheme.labelLarge),
          ],
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // SIDE DRAWER
  // Matches Kotlin nav_header_main.xml + DrawerAdapter exactly:
  //   • drawer_bg (#EEF2F7) background
  //   • Centered profile image + green ring + % badge
  //   • Name bold centered, phone below — NO role badge chip
  //   • Items alternate WHITE / #EEF2F7 rows
  //   • nav_list.xml: icon(24dp) + text(16sp, w500) + arrow only on expandable
  //   • Challenges expandable, sub-items indented, no icon
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: _kDrawerBg,
      child: Column(
        children: [
          _buildDrawerHeader(context),
          Expanded(child: _buildDrawerList(context)),
        ],
      ),
    );
  }

  Widget _buildDrawerHeader(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Container(
        width:   double.infinity,
        color:   _kDrawerBg,
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
        child: Column(
          children: [
            SizedBox(
              width: 90, height: 96,
              child: Stack(
                alignment:    Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  // Green ring
                  Container(
                    width: 86, height: 86,
                    decoration: BoxDecoration(
                      shape:  BoxShape.circle,
                      border: Border.all(color: Colors.green, width: 3),
                    ),
                  ),
                  // Avatar
                  CircleAvatar(
                    radius:          38,
                    backgroundColor: Colors.grey.shade300,
                    backgroundImage: _userAvatar.isNotEmpty
                        ? NetworkImage(_userAvatar) : null,
                    child: _userAvatar.isEmpty
                        ? Text(
                        _userName.isNotEmpty
                            ? _userName[0].toUpperCase() : 'U',
                        style: const TextStyle(
                            fontSize:   26,
                            fontWeight: FontWeight.bold,
                            color:      Colors.white))
                        : null,
                  ),
                  // % badge
                  Positioned(
                    bottom: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color:        Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                              color:      Colors.black.withOpacity(0.15),
                              blurRadius: 4),
                        ],
                      ),
                      child: Text('$_profilePct%',
                          style: const TextStyle(
                              fontSize:   11,
                              fontWeight: FontWeight.bold,
                              color:      Colors.black87)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Text(_userName,
                textAlign: TextAlign.center,
                style: context.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600, color: Colors.black87)),
            const SizedBox(height: 4),
            Text(_userPhone,
                textAlign: TextAlign.center,
                style: context.textTheme.bodySmall
                    ?.copyWith(color: Colors.black54)),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerList(BuildContext context) {
    int idx = 0;
    Color bg() => (idx++ % 2 == 0) ? _kDrawerWhite : _kDrawerBg;

    final items = <Widget>[
      _dRow(context, bg: bg(), icon: Icons.home_outlined, label: 'Home',
          onTap: () { Navigator.pop(context); context.go(_homeRoute); }),

      _DrawerExpandable(
        rowBg:    bg(),
        childBg:  _kDrawerBg,
        icon:     Icons.emoji_events_outlined,
        label:    'Challenges',
        children: _isEmployer
            ? const ['Posted Challenges', 'Applied Challenges',
          'Ongoing Challenges',  'Completed Challenges']
            : const ['Applied Challenges', 'Ongoing Challenges',
          'Completed Challenges'],
        onChildTap: (_) { Navigator.pop(context); },
      ),

      if (!_isEmployer && !_isMentor)
        _dRow(context, bg: bg(), icon: Icons.person_outline, label: 'My Mentor',
            onTap: () { Navigator.pop(context);
            context.push(AppRoutes.mentorList); }),

      if (_isMentor)
        _dRow(context, bg: bg(), icon: Icons.people_outline, label: 'My Mentees',
            onTap: () { Navigator.pop(context); }),

      _dRow(context, bg: bg(), icon: Icons.edit_note, label: 'Post',
          onTap: () { Navigator.pop(context); context.go(AppRoutes.post); }),

      _dRow(context, bg: bg(), icon: Icons.people_outline, label: 'Network',
          onTap: () { Navigator.pop(context); context.go(AppRoutes.network); }),

      _dRow(context, bg: bg(), icon: Icons.work_outline, label: 'Work List',
          onTap: () { Navigator.pop(context); context.go(_worklistRoute); }),

      if (!_isEmployer)
        _dRow(context, bg: bg(), icon: Icons.search,
            label: 'Available Opportunities',
            onTap: () { Navigator.pop(context);
            context.push(AppRoutes.opportunities); })
      else
        _dRow(context, bg: bg(), icon: Icons.groups_outlined,
            label: 'Available Candidates',
            onTap: () { Navigator.pop(context);
            context.push(AppRoutes.opportunities); }),

      _dRow(context, bg: bg(), icon: Icons.privacy_tip_outlined,
          label: 'Privacy Policy',
          onTap: () { Navigator.pop(context); }),

      _dRow(context, bg: bg(), icon: Icons.help_outline,
          label: 'How It Works?',
          onTap: () { Navigator.pop(context); }),

      _dRow(context, bg: bg(), icon: Icons.settings_outlined,
          label: 'App Version 25', onTap: () {}),

      _dRow(context, bg: bg(), icon: Icons.phone_android_outlined,
          label: 'Android Version 16', onTap: () {}),

      _dRow(context, bg: bg(), icon: Icons.support_agent_outlined,
          label: 'Support',
          onTap: () { Navigator.pop(context); }),

      _dRow(context, bg: bg(),
          icon: Icons.logout, label: 'Logout',
          iconColor: Colors.red, textColor: Colors.red,
          onTap: () async {
            Navigator.pop(context);
            await _p.logout();
            if (context.mounted) context.go(AppRoutes.login);
          }),
    ];

    return ListView(padding: EdgeInsets.zero, children: items);
  }

  Widget _dRow(BuildContext context, {
    required Color        bg,
    required IconData     icon,
    required String       label,
    required VoidCallback onTap,
    Color?                iconColor,
    Color?                textColor,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        color:   bg,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 24, color: iconColor ?? Colors.black87),
            const SizedBox(width: 14),
            Expanded(
              child: Text(label,
                  style: TextStyle(
                      fontSize:   16,
                      fontWeight: FontWeight.w500,
                      color:      textColor ?? Colors.black87)),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// DRAWER EXPANDABLE — Challenges
// ═══════════════════════════════════════════════════════════════════════════════
class _DrawerExpandable extends StatefulWidget {
  final Color        rowBg;
  final Color        childBg;
  final IconData     icon;
  final String       label;
  final List<String> children;
  final void Function(String) onChildTap;

  const _DrawerExpandable({
    required this.rowBg,
    required this.childBg,
    required this.icon,
    required this.label,
    required this.children,
    required this.onChildTap,
  });

  @override
  State<_DrawerExpandable> createState() => _DrawerExpandableState();
}

class _DrawerExpandableState extends State<_DrawerExpandable>
    with SingleTickerProviderStateMixin {
  bool _expanded = false;
  late final AnimationController _ctrl;
  late final Animation<double>   _arrow;

  @override
  void initState() {
    super.initState();
    _ctrl  = AnimationController(vsync: this,
        duration: const Duration(milliseconds: 200));
    _arrow = Tween<double>(begin: 0, end: 0.5)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  void _toggle() {
    setState(() => _expanded = !_expanded);
    _expanded ? _ctrl.forward() : _ctrl.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: _toggle,
          child: Container(
            color:   widget.rowBg,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Icon(widget.icon, size: 24, color: Colors.black87),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(widget.label,
                      style: const TextStyle(
                          fontSize:   16,
                          fontWeight: FontWeight.w500,
                          color:      Colors.black87)),
                ),
                RotationTransition(
                  turns: _arrow,
                  child: const Icon(Icons.arrow_drop_down,
                      size: 24, color: Colors.black54),
                ),
              ],
            ),
          ),
        ),
        AnimatedCrossFade(
          duration:       const Duration(milliseconds: 200),
          crossFadeState: _expanded
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          firstChild:  const SizedBox.shrink(),
          secondChild: Column(
            mainAxisSize: MainAxisSize.min,
            children: widget.children.map((child) {
              return InkWell(
                onTap: () => widget.onChildTap(child),
                child: Container(
                  color: widget.childBg,
                  width: double.infinity,
                  padding: const EdgeInsets.only(
                      left: 56, right: 16, top: 12, bottom: 12),
                  child: Text(child,
                      style: const TextStyle(
                          fontSize:   14,
                          color:      Colors.black87,
                          fontWeight: FontWeight.w400)),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}