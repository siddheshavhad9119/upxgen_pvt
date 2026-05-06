// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:upxgen/core/constants/assets.dart';
// import 'package:upxgen/core/local/app_prefs.dart';
// import 'package:upxgen/core/routing/app_router.dart';
// import 'package:upxgen/core/theme/app_theme.dart';
// import 'package:upxgen/core/utils/role_utils.dart';
// import 'package:upxgen/features/home/presentation/screens/role_confirm_dialog.dart';
// import 'package:upxgen/widgets/AppShell/appshell.dart';
//
// // ═══════════════════════════════════════════════════════════════════════════════
// // LOCAL DATA MODELS
// // ═══════════════════════════════════════════════════════════════════════════════
//
// class _Field {
//   final String title, emoji, asset;
//   final Color bg;
//   const _Field(this.title, this.emoji, this.asset, this.bg);
// }
//
// class _Opportunity {
//   final String company, role, desc, type, mode, date;
//   final Color color;
//   const _Opportunity(this.company, this.role, this.desc, this.type, this.mode,
//       this.date, this.color);
// }
//
// class _Candidate {
//   final String name, qualification;
//   final List<String> skills;
//   const _Candidate(this.name, this.qualification, this.skills);
// }
//
// class _GotJob {
//   final String name, qualification, salary, photoAsset;
//   const _GotJob(this.name, this.qualification, this.salary, this.photoAsset);
// }
//
// class _JobPost {
//   final String title, salary, location, mode, type;
//   final Color color;
//   const _JobPost(this.title, this.salary, this.location, this.mode, this.type,
//       this.color);
// }
//
// class _Competition {
//   final String title, icon;
//   final Color bg;
//   const _Competition(this.title, this.icon, this.bg);
// }
//
// class _Community {
//   final String name, desc;
//   final int members;
//   final Color color;
//   const _Community(this.name, this.desc, this.members, this.color);
// }
//
// class _Short {
//   final String title, sub;
//   const _Short(this.title, this.sub);
// }
//
// class _Challenge {
//   final String title, desc;
//   final Color color;
//   const _Challenge(this.title, this.desc, this.color);
// }
//
// class _Mentor {
//   final String name, field, edu;
//   final double rating;
//   final int exp, mentees;
//   const _Mentor(this.name, this.rating, this.field, this.exp, this.edu,
//       this.mentees);
// }
//
// class _Quiz {
//   final String title;
//   final Color bg;
//   const _Quiz(this.title, this.bg);
// }
//
// class _Testimonial {
//   final String name, text, initial;
//   const _Testimonial(this.name, this.text, this.initial);
// }
//
// // ═══════════════════════════════════════════════════════════════════════════════
// // UNIFIED HOME SCREEN
// // Handles all 3 roles: intern (roleId "3"), employer (roleId "2"),
// // mentor (roleId "4") — mirrors Kotlin's 3 home fragments in one widget.
// // ═══════════════════════════════════════════════════════════════════════════════
//
// class InternHomeScreen extends StatefulWidget {
//   const InternHomeScreen({super.key});
//
//   @override
//   State<InternHomeScreen> createState() => _InternHomeScreenState();
// }
//
// class _InternHomeScreenState extends State<InternHomeScreen> {
//
//   // ── Role — matches Kotlin AppRole values + roleId fallback ────────────────
//   String get _roleId    => AppPrefs.instance.roleId;
//   String get _appRole   => AppPrefs.instance.appRole;
//
//   bool get _isEmployer {
//     if (_appRole == 'Hire Top Talent') return true;
//     if (_roleId  == '2')               return true;
//     if (_appRole.toLowerCase() == 'employer') return true;
//     return false;
//   }
//
//   bool get _isMentor {
//     if (_appRole == 'Mentor')          return true;
//     if (_roleId  == '4')               return true;
//     if (_appRole.toLowerCase() == 'mentor') return true;
//     return false;
//   }
//
//   bool get _isIntern => !_isEmployer && !_isMentor;
//
//   // ── Static data ────────────────────────────────────────────────────────────
//
//   static const _fields = [
//     _Field('Engineering',   '⚙️', 'assets/engineering_3d.png',  Color(0xFFFFF3E0)),
//     _Field('AI/ML',         '🧠', 'assets/ai_ml_3d.png',        Color(0xFFEDE7F6)),
//     _Field('Management',    '💼', 'assets/management_3d.png',   Color(0xFFFFF8E1)),
//     _Field('Computer / IT', '💻', 'assets/computer_it_3d.png',  Color(0xFFE8EAF6)),
//     _Field('Science',       '⚛️', 'assets/science_3d.png',      Color(0xFFE8F5E9)),
//     _Field('Finance',       '💰', 'assets/finance_3d.png',      Color(0xFFFFF9C4)),
//   ];
//
//   static const _opportunities = [
//     _Opportunity('Sidhman', 'Frontend Developer – Ang...',
//         "We are looking for UI experts to create 'Gov-template free' m...",
//         'Intern', 'Remote', '31-01-2026', Color(0xFF1565C0)),
//     _Opportunity('UpX', 'Flutter Developer',
//         'We need a creative Flutter developer for cross-platform apps...',
//         'Fresher', 'Onsite', '28-02-2026', Color(0xFF2E7D32)),
//     _Opportunity('TechCorp', 'Backend Engineer',
//         'Join our backend team to build scalable APIs and microservices...',
//         'Full Time', 'Remote', '15-03-2026', Color(0xFFE65100)),
//   ];
//
//   static const _candidates = [
//     _Candidate('Pavan Bhika Bawaskar', 'MBA in Finance',
//         ['MS Excel,Word & PowerPoint', 'Computer Handling Lead Gen...']),
//     _Candidate('Rahul Sharma', 'AUTO Creative Designer',
//         ['Creativity, Figma', 'Adobe XD, Branding']),
//     _Candidate('Priya Verma', 'B.Tech Computer Science',
//         ['Flutter, Dart', 'Firebase, REST APIs']),
//   ];
//
//   static const _jobPosts = [
//     _JobPost('React Native Developer', '₹8,000 – 12,000 / month',
//         '2nd floor, Adgaonkar plaza, Trambak...', 'Onsite', 'Intern',
//         Color(0xFFD32F2F)),
//     _JobPost('Flutter Developer', '₹10,000 – 15,000 / month',
//         'Remote, Maharashtra', 'Remote', 'Fresher', Color(0xFF1565C0)),
//     _JobPost('Backend Engineer', '₹12,000 – 18,000 / month',
//         'Pune, Maharashtra', 'Onsite', 'Full Time', Color(0xFF2E7D32)),
//   ];
//
//   static const _gotJobs = [
//     _GotJob('Bhavesh Bhavsar',
//         'MBA in Information Technology IT (Management specialization)',
//         '₹8,000 – 12,000 / month', ''),
//     _GotJob('Rahul Patil', 'B.Tech Computer Science Engineering',
//         '₹8,000 – 12,000 / month', ''),
//     _GotJob('Aditi Govardhane', 'BCA in Information Technology IT',
//         '₹10,000 – 15,000 / month', ''),
//   ];
//
//   static const _competitions = [
//     _Competition('HackaThon',     '🏆', Color(0xFF1565C0)),
//     _Competition('CAD WAR',       '🖥️', Color(0xFF6A1B9A)),
//     _Competition('Design Battle', '🎨', Color(0xFF2E7D32)),
//   ];
//
//   static const _communities = [
//     _Community('Engineering Community',
//         'A space for all engineers: share concepts, clear doubts...', 9,
//         Color(0xFF1565C0)),
//     _Community('CS Community',
//         'Connect with CS students and professionals worldwide...', 3,
//         Color(0xFF6A1B9A)),
//     _Community('AI/ML Hub',
//         'Explore, learn, and grow in artificial intelligence...', 12,
//         Color(0xFF00695C)),
//   ];
//
//   static const _shorts = [
//     _Short('Machine Vision',    'Leveraging Industry 4.0 Applications'),
//     _Short('Assembly Language', 'Leveraging Industry 4.0 (IOT & ML)'),
//     _Short('Deep Learning 101', 'A beginner guide to neural networks'),
//   ];
//
//   static const _challenges = [
//     _Challenge('IT / Software / Coding',
//         'This challenge is designed for students, freshers, and professionals '
//             'who want to test, improve, and showcase their coding and software development skills...',
//         Color(0xFF1565C0)),
//     _Challenge('Electrical Engineering',
//         'Test your knowledge in circuits, power systems, and electronics...',
//         Color(0xFFF57F17)),
//     _Challenge('Data Science',
//         'Prove your analytical skills with real-world data problems...',
//         Color(0xFF2E7D32)),
//   ];
//
//   static const _mentors = [
//     _Mentor('Pradipkumar Rane', 5.0, 'Closures',    23, 'B.E. Mechanical', 27),
//     _Mentor('Rahul Sharma',     4.5, 'Engineering', 22, 'M.Tech',          18),
//     _Mentor('Priya Verma',      4.8, 'AI/ML',       10, 'PhD',             32),
//   ];
//
//   static const _quizzes = [
//     _Quiz('Quiz Demo 5',    Color(0xFF37474F)),
//     _Quiz('My Fourth Quiz', Color(0xFF4A148C)),
//     _Quiz('Flutter Basics', Color(0xFF1B5E20)),
//   ];
//
//   static const _testimonials = [
//     _Testimonial('Neeraj Bachhav',
//         "Hey there I'm Neeraj. I had theoretical knowledge but no real skills. "
//             "UpXGen gave me access to practical projects where I could actually "
//             "apply what I learned. It made a huge difference!", 'N'),
//     _Testimonial('Aditi Govardhane',
//         "Hello I'm Aditi. I needed to upgrade my skills and UpXGen provided "
//             "the perfect platform with mentors and real opportunities!", 'A'),
//   ];
//
//   // ── Lifecycle ──────────────────────────────────────────────────────────────
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) => _checkFirstLogin());
//   }
//
//   // ── First-login role-confirm dialog ───────────────────────────────────────
//   void _checkFirstLogin() {
//     final prefs = AppPrefs.instance;
//     if (prefs.isLoggedIn && prefs.generateProfileCheck.isEmpty) {
//       // Map roleId → AppUserRole for the existing dialog
//       final currentRole = _roleId == '2'
//           ? AppUserRole.employer
//           : _roleId == '4'
//           ? AppUserRole.mentor
//           : AppUserRole.intern;
//
//       showDialog(
//         context: context,
//         barrierDismissible: false,
//         builder: (_) => RoleConfirmDialog(
//           currentRole: currentRole,
//           onConfirmed: (confirmedRole) {
//             // Save confirmed role
//             AppPrefs.instance.appRole = confirmedRole == AppUserRole.employer
//                 ? RoleUtils.ROLE_EMPLOYER
//                 : confirmedRole == AppUserRole.mentor
//                 ? RoleUtils.ROLE_MENTOR
//                 : RoleUtils.ROLE_INTERN;
//             AppPrefs.instance.generateProfileCheck = 'done';
//             // Navigate to correct home
//             final route = confirmedRole == AppUserRole.employer
//                 ? AppRoutes.employer
//                 : confirmedRole == AppUserRole.mentor
//                 ? AppRoutes.mentor
//                 : AppRoutes.home;
//             context.go(route);
//           },
//         ),
//       );
//     }
//   }
//
//   // ── View All routing ───────────────────────────────────────────────────────
//   void _onViewAll(BuildContext context, String section) {
//     switch (section) {
//       case 'Available Opportunities': context.push(AppRoutes.opportunities);     break;
//       case 'Got Jobs':                context.push(AppRoutes.opportunities);     break;
//       case 'Available Candidate':     context.push(AppRoutes.opportunities);     break;
//       case 'Job Post':                context.push(AppRoutes.opportunities);     break;
//       case 'Competitions':            context.push(AppRoutes.competitions);      break;
//       case 'Community':               context.push(AppRoutes.communityList);     break;
//       case 'E Learn Era Shorts':      context.push(AppRoutes.videoList);         break;
//       case 'Challenge':               context.push(AppRoutes.challengeTypeList); break;
//       case 'Available Mentor':        context.push(AppRoutes.mentorList);        break;
//       case 'Quiz':                    context.push(AppRoutes.quizList);          break;
//       case 'Testimonial':             context.push(AppRoutes.testimonialList);   break;
//     }
//   }
//
//   // ── BUILD ──────────────────────────────────────────────────────────────────
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         _buildAppBar(context),
//
//         // Search bar — employer only (matches Kotlin EmprUIHomeFragment)
//         if (_isEmployer) _buildSearchBar(context),
//
//         Expanded(
//           child: ColoredBox(
//             color: context.colorScheme.background,
//             child: SingleChildScrollView(
//               physics: const BouncingScrollPhysics(),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const SizedBox(height: 20),
//
//                   // ── Choose Your Field (all roles) ──────────────────────────
//                   _header(context, 'Choose Your Field', null),
//                   const SizedBox(height: 12),
//                   _fieldsGrid(context),
//                   const SizedBox(height: 24),
//
//                   // ── Available Opportunities (intern + mentor only) ──────────
//                   if (!_isEmployer) ...[
//                     _header(context, 'Available Opportunities', 'View All'),
//                     const SizedBox(height: 12),
//                     _opportunitiesList(context),
//                     const SizedBox(height: 24),
//                   ],
//
//                   // ── Available Candidate (employer only) ────────────────────
//                   if (_isEmployer) ...[
//                     _header(context, 'Available Candidate', 'View All'),
//                     const SizedBox(height: 12),
//                     _candidateList(context),
//                     const SizedBox(height: 24),
//
//                     // ── Job Post (employer only) ─────────────────────────────
//                     _header(context, 'Job Post', 'View All'),
//                     const SizedBox(height: 12),
//                     _jobPostList(context),
//                     const SizedBox(height: 24),
//                   ],
//
//                   // ── Got Jobs (intern + mentor only) ───────────────────────
//                   if (!_isEmployer) ...[
//                     _header(context, 'Got Jobs', 'View All'),
//                     const SizedBox(height: 12),
//                     _gotJobsList(context),
//                     const SizedBox(height: 24),
//                   ],
//
//                   // ── Competitions (all roles) ───────────────────────────────
//                   _header(context, 'Competitions', 'View All'),
//                   const SizedBox(height: 12),
//                   _competitionsList(context),
//                   const SizedBox(height: 24),
//
//                   // ── Community (all roles) ──────────────────────────────────
//                   _header(context, 'Community', 'View All'),
//                   const SizedBox(height: 12),
//                   _communityList(context),
//                   const SizedBox(height: 24),
//
//                   // ── E Learn Era Shorts (all roles) ─────────────────────────
//                   _header(context, 'E Learn Era Shorts', 'View All'),
//                   const SizedBox(height: 12),
//                   _shortsList(context),
//                   const SizedBox(height: 24),
//
//                   // ── Challenge (all roles) ──────────────────────────────────
//                   _header(context, 'Challenge', 'View All'),
//                   const SizedBox(height: 12),
//                   _challengesList(context),
//                   const SizedBox(height: 24),
//
//                   // ── Available Mentor (all roles) ───────────────────────────
//                   _header(context, 'Available Mentor', 'View All'),
//                   const SizedBox(height: 12),
//                   _mentorsList(context),
//                   const SizedBox(height: 24),
//
//                   // ── Quiz (all roles) ───────────────────────────────────────
//                   _header(context, 'Quiz', 'View All'),
//                   const SizedBox(height: 12),
//                   _quizList(context),
//                   const SizedBox(height: 24),
//
//                   // ── Testimonial (all roles) ────────────────────────────────
//                   _header(context, 'Testimonial', 'View All'),
//                   const SizedBox(height: 12),
//                   _testimonialList(context),
//                   const SizedBox(height: 32),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════════════════════
//   // APP BAR
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _buildAppBar(BuildContext context) {
//     final scheme = context.colorScheme;
//     return Container(
//       decoration: BoxDecoration(
//         color: scheme.primary,
//         borderRadius: const BorderRadius.only(
//           bottomLeft:  Radius.circular(24),
//           bottomRight: Radius.circular(24),
//         ),
//         boxShadow: const [
//           BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 3)),
//         ],
//       ),
//       padding: EdgeInsets.only(
//         top:    MediaQuery.of(context).padding.top + 12,
//         bottom: 16,
//         left:   16,
//         right:  16,
//       ),
//       child: Row(
//         children: [
//           GestureDetector(
//             onTap: AppShell.openDrawer,
//             child: Icon(Icons.menu, color: scheme.onPrimary, size: 26),
//           ),
//           const SizedBox(width: 16),
//           Text('Home',
//               style: context.textTheme.titleLarge
//                   ?.copyWith(color: scheme.onPrimary)),
//           const Spacer(),
//
//           // 🔥 Streak
//           GestureDetector(
//             onTap: () => context.push(AppRoutes.streakSummary),
//             child: _badgeIcon(asset: AppAssets.fire, count: 1),
//           ),
//           const SizedBox(width: 14),
//
//           // 🪙 Coin
//           GestureDetector(
//             onTap: () => context.push(AppRoutes.coinRewards),
//             child: _badgeIcon(asset: AppAssets.coin, count: 110),
//           ),
//           const SizedBox(width: 14),
//
//           // 🔔 Notifications
//           GestureDetector(
//             onTap: () => context.push(AppRoutes.notifications),
//             child: Stack(
//               clipBehavior: Clip.none,
//               children: [
//                 Icon(Icons.notifications_none_outlined,
//                     color: scheme.onPrimary, size: 26),
//                 Positioned(
//                   top: -6, right: -8,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 5, vertical: 2),
//                     decoration: BoxDecoration(
//                         color:        Colors.orange,
//                         borderRadius: BorderRadius.circular(10)),
//                     child: const Text('3',
//                         style: TextStyle(
//                             color:      Colors.white,
//                             fontSize:   10,
//                             fontWeight: FontWeight.bold)),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _badgeIcon({required String asset, required int count}) {
//     return Stack(
//       clipBehavior: Clip.none,
//       children: [
//         Image.asset(asset, width: 28, height: 28),
//         Positioned(
//           top: -6, right: -8,
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
//             decoration: BoxDecoration(
//                 color:        Colors.orange,
//                 borderRadius: BorderRadius.circular(10)),
//             child: Text('$count',
//                 style: const TextStyle(
//                     color:      Colors.white,
//                     fontSize:   10,
//                     fontWeight: FontWeight.bold)),
//           ),
//         ),
//       ],
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════════════════════
//   // SEARCH BAR (employer only)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _buildSearchBar(BuildContext context) {
//     return ColoredBox(
//       color: context.colorScheme.background,
//       child: Padding(
//         padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
//         child: Container(
//           height: 48,
//           decoration: BoxDecoration(
//             color:        context.colorScheme.surface,
//             borderRadius: BorderRadius.circular(28),
//             boxShadow: [
//               BoxShadow(
//                   color:      Colors.black.withOpacity(0.07),
//                   blurRadius: 8,
//                   offset:     const Offset(0, 2)),
//             ],
//           ),
//           child: Row(
//             children: [
//               const SizedBox(width: 14),
//               Icon(Icons.search, color: context.colorScheme.primary, size: 22),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: TextField(
//                   decoration: InputDecoration(
//                     hintText: 'Search candidates, roles...',
//                     hintStyle: context.textTheme.bodyMedium?.copyWith(
//                         color: context.colorScheme.onBackground
//                             .withOpacity(0.4)),
//                     border:         InputBorder.none,
//                     isDense:        true,
//                     contentPadding: EdgeInsets.zero,
//                   ),
//                   style: context.textTheme.bodyMedium,
//                 ),
//               ),
//               Icon(Icons.mic_none_outlined,
//                   color: context.colorScheme.onBackground.withOpacity(0.5),
//                   size: 22),
//               const SizedBox(width: 14),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════════════════════
//   // SECTION HEADER
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _header(BuildContext context, String title, String? action) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Row(
//         children: [
//           Container(
//             width: 4, height: 22,
//             decoration: BoxDecoration(
//               color:        context.colorScheme.primary,
//               borderRadius: BorderRadius.circular(2),
//             ),
//           ),
//           const SizedBox(width: 10),
//           Text(title, style: context.textTheme.titleMedium),
//           const Spacer(),
//           if (action != null)
//             GestureDetector(
//               onTap: () => _onViewAll(context, title),
//               child: Text(action,
//                   style: context.textTheme.labelLarge
//                       ?.copyWith(color: context.colorScheme.primary)),
//             ),
//         ],
//       ),
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════════════════════
//   // FIELDS GRID (all roles)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _fieldsGrid(BuildContext context) {
//     final rows = [_fields.sublist(0, 3), _fields.sublist(3)];
//     return SizedBox(
//       height: 272,
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         padding:  const EdgeInsets.symmetric(horizontal: 16),
//         physics:  const BouncingScrollPhysics(),
//         child: Column(
//           children: rows.map((row) {
//             return Padding(
//               padding: const EdgeInsets.only(bottom: 10),
//               child: Row(
//                 children: row.map((f) {
//                   return GestureDetector(
//                     onTap: () => context.push(
//                       AppRoutes.fieldDetail,
//                       extra: f.title,
//                     ),
//                     child: Container(
//                       width:  120, height: 125,
//                       margin: const EdgeInsets.only(right: 12),
//                       decoration: BoxDecoration(
//                         color:        f.bg,
//                         borderRadius: BorderRadius.circular(18),
//                         boxShadow: [
//                           BoxShadow(
//                               color:      Colors.black.withOpacity(0.06),
//                               blurRadius: 6,
//                               offset:     const Offset(0, 2)),
//                         ],
//                       ),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Image.asset(f.asset,
//                               width: 70, height: 70, fit: BoxFit.contain,
//                               errorBuilder: (_, __, ___) =>
//                                   Text(f.emoji,
//                                       style: const TextStyle(fontSize: 40))),
//                           const SizedBox(height: 8),
//                           Text(f.title,
//                               textAlign: TextAlign.center,
//                               style: const TextStyle(
//                                   fontSize:   12,
//                                   fontWeight: FontWeight.w600,
//                                   color:      Colors.black87)),
//                         ],
//                       ),
//                     ),
//                   );
//                 }).toList(),
//               ),
//             );
//           }).toList(),
//         ),
//       ),
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════════════════════
//   // AVAILABLE OPPORTUNITIES (intern + mentor)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _opportunitiesList(BuildContext context) {
//     return SizedBox(
//       height: 200,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding:     const EdgeInsets.symmetric(horizontal: 16),
//         physics:     const BouncingScrollPhysics(),
//         itemCount:   _opportunities.length,
//         itemBuilder: (_, i) {
//           final o = _opportunities[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.opportunities),
//             child: Container(
//               width:  270,
//               margin: const EdgeInsets.only(right: 14),
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color:        context.colorScheme.surface,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color:      Colors.black.withOpacity(0.08),
//                       blurRadius: 10,
//                       offset:     const Offset(0, 3)),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                     Container(
//                       width: 42, height: 42,
//                       decoration: BoxDecoration(
//                         color:        o.color.withOpacity(0.12),
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       alignment: Alignment.center,
//                       child: Text(o.company[0],
//                           style: TextStyle(
//                               color:      o.color,
//                               fontWeight: FontWeight.bold,
//                               fontSize:   16)),
//                     ),
//                     const SizedBox(width: 10),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(o.role,
//                               style:    context.textTheme.labelLarge,
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis),
//                           Text(o.company,
//                               style:    context.textTheme.bodySmall,
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis),
//                         ],
//                       ),
//                     ),
//                     Image.asset(AppAssets.bookmark,
//                         width: 18, height: 18,
//                         color: Colors.grey.shade400,
//                         errorBuilder: (_, __, ___) => Icon(
//                             Icons.bookmark_border,
//                             size:  18,
//                             color: Colors.grey.shade400)),
//                   ]),
//                   const SizedBox(height: 8),
//                   Text(o.desc,
//                       style:    context.textTheme.bodySmall,
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis),
//                   const Spacer(),
//                   Row(children: [
//                     _chip(context, o.mode,
//                         context.colorScheme.surfaceVariant,
//                         context.colorScheme.onBackground),
//                     const SizedBox(width: 6),
//                     _typeChip(o.type),
//                     const Spacer(),
//                     Image.asset(AppAssets.history,
//                         width: 12, height: 12,
//                         color: context.colorScheme.onBackground.withOpacity(0.5),
//                         errorBuilder: (_, __, ___) => Icon(
//                             Icons.calendar_today_outlined,
//                             size:  11,
//                             color: context.colorScheme.onBackground
//                                 .withOpacity(0.5))),
//                     const SizedBox(width: 3),
//                     Text(o.date, style: context.textTheme.bodySmall),
//                   ]),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════════════════════
//   // GOT JOBS (intern + mentor)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _gotJobsList(BuildContext context) {
//     return SizedBox(
//       height: 160,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding:     const EdgeInsets.symmetric(horizontal: 16),
//         physics:     const BouncingScrollPhysics(),
//         itemCount:   _gotJobs.length,
//         itemBuilder: (_, i) {
//           final g = _gotJobs[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.opportunities),
//             child: Container(
//               width:  260,
//               margin: const EdgeInsets.only(right: 14),
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color:        context.colorScheme.surface,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color:      Colors.black.withOpacity(0.07),
//                       blurRadius: 10,
//                       offset:     const Offset(0, 3)),
//                 ],
//               ),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(10),
//                     child: g.photoAsset.isNotEmpty
//                         ? Image.asset(g.photoAsset,
//                         width: 56, height: 56, fit: BoxFit.cover)
//                         : Container(
//                       width: 56, height: 56,
//                       decoration: BoxDecoration(
//                         color:        context.colorScheme.primary
//                             .withOpacity(0.12),
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Center(
//                         child: Text(g.name[0],
//                             style: TextStyle(
//                                 fontSize:   22,
//                                 fontWeight: FontWeight.bold,
//                                 color:      context.colorScheme.primary)),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(g.name,
//                             style:    context.textTheme.labelLarge,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis),
//                         const SizedBox(height: 4),
//                         Text(g.qualification,
//                             style:    context.textTheme.bodySmall,
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis),
//                         const Spacer(),
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 10, vertical: 4),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(20),
//                             border: Border.all(
//                                 color: context.colorScheme.outline
//                                     .withOpacity(0.4)),
//                           ),
//                           child: Text(g.salary,
//                               style: context.textTheme.bodySmall
//                                   ?.copyWith(fontSize: 11)),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════════════════════
//   // AVAILABLE CANDIDATE (employer only)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _candidateList(BuildContext context) {
//     return SizedBox(
//       height: 150,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding:     const EdgeInsets.symmetric(horizontal: 16),
//         physics:     const BouncingScrollPhysics(),
//         itemCount:   _candidates.length,
//         itemBuilder: (_, i) {
//           final c = _candidates[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.opportunities),
//             child: Container(
//               width:  290,
//               margin: const EdgeInsets.only(right: 14),
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color:        context.colorScheme.surface,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color:      Colors.black.withOpacity(0.07),
//                       blurRadius: 10,
//                       offset:     const Offset(0, 3)),
//                 ],
//               ),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Image.asset('assets/person_3d.png',
//                       width: 52, height: 52, fit: BoxFit.contain,
//                       errorBuilder: (_, __, ___) => Container(
//                         width: 52, height: 52,
//                         decoration: BoxDecoration(
//                           color:        context.colorScheme.primary
//                               .withOpacity(0.10),
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: const Center(
//                             child: Text('👷',
//                                 style: TextStyle(fontSize: 26))),
//                       )),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisAlignment:  MainAxisAlignment.center,
//                       children: [
//                         Text(c.qualification,
//                             style:    context.textTheme.labelLarge,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis),
//                         const SizedBox(height: 3),
//                         Text(c.name,
//                             style:    context.textTheme.bodySmall,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis),
//                         const SizedBox(height: 5),
//                         ...c.skills.map((s) => Padding(
//                           padding: const EdgeInsets.only(bottom: 2),
//                           child: Row(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Icon(Icons.lightbulb_outline,
//                                   size:  12,
//                                   color: context.colorScheme.onBackground
//                                       .withOpacity(0.5)),
//                               const SizedBox(width: 4),
//                               Expanded(
//                                 child: Text('• $s',
//                                     style:    context.textTheme.bodySmall,
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis),
//                               ),
//                             ],
//                           ),
//                         )),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════════════════════
//   // JOB POST (employer only)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _jobPostList(BuildContext context) {
//     return SizedBox(
//       height: 180,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding:     const EdgeInsets.symmetric(horizontal: 16),
//         physics:     const BouncingScrollPhysics(),
//         itemCount:   _jobPosts.length,
//         itemBuilder: (_, i) {
//           final j = _jobPosts[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.opportunities),
//             child: Container(
//               width:  270,
//               margin: const EdgeInsets.only(right: 14),
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color:        context.colorScheme.surface,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color:      Colors.black.withOpacity(0.08),
//                       blurRadius: 10,
//                       offset:     const Offset(0, 3)),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                     Container(
//                       width: 42, height: 42,
//                       decoration: BoxDecoration(
//                         color:        j.color,
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       alignment: Alignment.center,
//                       child: Image.asset(AppAssets.logo,
//                           width: 28, height: 28,
//                           errorBuilder: (_, __, ___) => const Text('U',
//                               style: TextStyle(
//                                   color:      Colors.white,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize:   18))),
//                     ),
//                     const SizedBox(width: 10),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(j.title,
//                               style:    context.textTheme.labelLarge,
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis),
//                           Text(j.salary,
//                               style: context.textTheme.bodySmall?.copyWith(
//                                   color:      context.colorScheme.primary,
//                                   fontWeight: FontWeight.w600),
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis),
//                         ],
//                       ),
//                     ),
//                   ]),
//                   const SizedBox(height: 8),
//                   Row(children: [
//                     Icon(Icons.location_on_outlined,
//                         size:  13,
//                         color: context.colorScheme.onBackground.withOpacity(0.5)),
//                     const SizedBox(width: 4),
//                     Expanded(
//                       child: Text(j.location,
//                           style:    context.textTheme.bodySmall,
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis),
//                     ),
//                   ]),
//                   const Spacer(),
//                   Row(children: [
//                     _chip(context, j.mode,
//                         context.colorScheme.surfaceVariant,
//                         context.colorScheme.onBackground),
//                     const SizedBox(width: 6),
//                     _typeChip(j.type),
//                   ]),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════════════════════
//   // COMPETITIONS (all roles)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _competitionsList(BuildContext context) {
//     return SizedBox(
//       height: 160,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding:     const EdgeInsets.symmetric(horizontal: 16),
//         physics:     const BouncingScrollPhysics(),
//         itemCount:   _competitions.length,
//         itemBuilder: (_, i) {
//           final c = _competitions[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.competitions),
//             child: Container(
//               width:  220,
//               margin: const EdgeInsets.only(right: 14),
//               decoration: BoxDecoration(
//                 color:        c.bg,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color:      Colors.black.withOpacity(0.1),
//                       blurRadius: 8,
//                       offset:     const Offset(0, 3)),
//                 ],
//               ),
//               child: Stack(children: [
//                 Center(child: Text(c.icon,
//                     style: const TextStyle(fontSize: 52))),
//                 Positioned(
//                   bottom: 0, left: 0, right: 0,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 12, vertical: 10),
//                     decoration: BoxDecoration(
//                       color:        Colors.black.withOpacity(0.35),
//                       borderRadius: const BorderRadius.only(
//                           bottomLeft:  Radius.circular(16),
//                           bottomRight: Radius.circular(16)),
//                     ),
//                     child: Text(c.title,
//                         style: const TextStyle(
//                             color:      Colors.white,
//                             fontWeight: FontWeight.bold,
//                             fontSize:   14)),
//                   ),
//                 ),
//               ]),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════════════════════
//   // COMMUNITY (all roles)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _communityList(BuildContext context) {
//     return SizedBox(
//       height: 140,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding:     const EdgeInsets.symmetric(horizontal: 16),
//         physics:     const BouncingScrollPhysics(),
//         itemCount:   _communities.length,
//         itemBuilder: (_, i) {
//           final c = _communities[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.communityList),
//             child: Container(
//               width:  270,
//               margin: const EdgeInsets.only(right: 14),
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color:        context.colorScheme.surface,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color:      Colors.black.withOpacity(0.07),
//                       blurRadius: 8,
//                       offset:     const Offset(0, 2)),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(children: [
//                     CircleAvatar(
//                       radius:          20,
//                       backgroundColor: c.color.withOpacity(0.15),
//                       child: Text(c.name[0],
//                           style: TextStyle(
//                               color:      c.color,
//                               fontWeight: FontWeight.bold)),
//                     ),
//                     const SizedBox(width: 10),
//                     Expanded(
//                       child: Text(c.name,
//                           style:    context.textTheme.labelLarge,
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis),
//                     ),
//                   ]),
//                   const SizedBox(height: 6),
//                   Text(c.desc,
//                       style:    context.textTheme.bodySmall,
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis),
//                   const Spacer(),
//                   Row(children: [
//                     Icon(Icons.person_outline,
//                         size:  13,
//                         color: context.colorScheme.onBackground.withOpacity(0.5)),
//                     const SizedBox(width: 4),
//                     Text('${c.members} Members',
//                         style: context.textTheme.bodySmall),
//                     const Spacer(),
//                     _outlineBtn(context, 'Follow', () {}),
//                   ]),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════════════════════
//   // E LEARN SHORTS (all roles)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _shortsList(BuildContext context) {
//     return SizedBox(
//       height: 180,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding:     const EdgeInsets.symmetric(horizontal: 16),
//         physics:     const BouncingScrollPhysics(),
//         itemCount:   _shorts.length,
//         itemBuilder: (_, i) {
//           final s = _shorts[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.videoList),
//             child: Container(
//               width:  220,
//               margin: const EdgeInsets.only(right: 14),
//               decoration: BoxDecoration(
//                 color:        Colors.grey.shade900,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color:      Colors.black.withOpacity(0.15),
//                       blurRadius: 8,
//                       offset:     const Offset(0, 3)),
//                 ],
//               ),
//               child: Stack(children: [
//                 Center(child: Icon(Icons.play_circle_fill,
//                     size: 52, color: Colors.red.shade600)),
//                 Positioned(
//                   bottom: 0, left: 0, right: 0,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 12, vertical: 8),
//                     decoration: BoxDecoration(
//                       color:        Colors.black.withOpacity(0.5),
//                       borderRadius: const BorderRadius.only(
//                           bottomLeft:  Radius.circular(16),
//                           bottomRight: Radius.circular(16)),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(s.title,
//                             style: const TextStyle(
//                                 color:      Colors.white,
//                                 fontWeight: FontWeight.bold,
//                                 fontSize:   13)),
//                         Text(s.sub,
//                             style:    TextStyle(
//                                 color:    Colors.grey.shade400, fontSize: 10),
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis),
//                       ],
//                     ),
//                   ),
//                 ),
//               ]),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════════════════════
//   // CHALLENGES (all roles)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _challengesList(BuildContext context) {
//     return SizedBox(
//       height: 150,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding:     const EdgeInsets.symmetric(horizontal: 16),
//         physics:     const BouncingScrollPhysics(),
//         itemCount:   _challenges.length,
//         itemBuilder: (_, i) {
//           final c = _challenges[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.challengeTypeList),
//             child: Container(
//               width:  270,
//               margin: const EdgeInsets.only(right: 14),
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color:        context.colorScheme.surface,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color:      Colors.black.withOpacity(0.07),
//                       blurRadius: 8,
//                       offset:     const Offset(0, 2)),
//                 ],
//               ),
//               child: Row(children: [
//                 Container(
//                   width: 52, height: 52,
//                   decoration: BoxDecoration(
//                     color:        c.color.withOpacity(0.12),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Icon(Icons.code, color: c.color, size: 26),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment:  MainAxisAlignment.center,
//                     children: [
//                       Text(c.title, style: context.textTheme.labelLarge),
//                       const SizedBox(height: 6),
//                       Text(c.desc,
//                           style:    context.textTheme.bodySmall,
//                           maxLines: 4,
//                           overflow: TextOverflow.ellipsis),
//                     ],
//                   ),
//                 ),
//               ]),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════════════════════
//   // AVAILABLE MENTOR (all roles)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _mentorsList(BuildContext context) {
//     return SizedBox(
//       height: 200,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding:     const EdgeInsets.symmetric(horizontal: 16),
//         physics:     const BouncingScrollPhysics(),
//         itemCount:   _mentors.length,
//         itemBuilder: (_, i) {
//           final m = _mentors[i];
//           return GestureDetector(
//             onTap: () => context.push(
//               Uri(path: AppRoutes.mentorDetail,
//                   queryParameters: {'name': m.name}).toString(),
//             ),
//             child: Container(
//               width:  270,
//               margin: const EdgeInsets.only(right: 14),
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color:        context.colorScheme.surface,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color:      Colors.black.withOpacity(0.07),
//                       blurRadius: 10,
//                       offset:     const Offset(0, 3)),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(children: [
//                     CircleAvatar(
//                       radius:          26,
//                       backgroundColor: context.colorScheme.surfaceVariant,
//                       child: Text(m.name[0],
//                           style: TextStyle(
//                               fontSize:   20,
//                               fontWeight: FontWeight.bold,
//                               color:      context.colorScheme.onBackground
//                                   .withOpacity(0.5))),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(m.name,
//                               style:    context.textTheme.labelLarge,
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis),
//                           Row(children: [
//                             const Icon(Icons.star, color: Colors.amber, size: 14),
//                             Text(' ${m.rating}',
//                                 style: context.textTheme.labelMedium),
//                           ]),
//                           Text(m.field, style: context.textTheme.bodySmall),
//                         ],
//                       ),
//                     ),
//                   ]),
//                   const SizedBox(height: 10),
//                   Row(children: [
//                     Icon(Icons.work_outline,
//                         size:  13,
//                         color: context.colorScheme.onBackground.withOpacity(0.5)),
//                     Text('  ${m.exp} year', style: context.textTheme.bodySmall),
//                     const SizedBox(width: 10),
//                     Icon(Icons.school_outlined,
//                         size:  13,
//                         color: context.colorScheme.onBackground.withOpacity(0.5)),
//                     Expanded(
//                       child: Text('  ${m.edu}',
//                           style:    context.textTheme.bodySmall,
//                           overflow: TextOverflow.ellipsis),
//                     ),
//                   ]),
//                   const Spacer(),
//                   Row(children: [
//                     Icon(Icons.people_outline,
//                         size:  13,
//                         color: context.colorScheme.onBackground.withOpacity(0.5)),
//                     Text('  ${m.mentees} Mentees',
//                         style: context.textTheme.bodySmall),
//                     const Spacer(),
//                     _filledBtn(context, 'View Profile', () {
//                       context.push(
//                         Uri(path: AppRoutes.mentorDetail,
//                             queryParameters: {'name': m.name}).toString(),
//                       );
//                     }),
//                   ]),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════════════════════
//   // QUIZ (all roles)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _quizList(BuildContext context) {
//     return SizedBox(
//       height: 150,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding:     const EdgeInsets.symmetric(horizontal: 16),
//         physics:     const BouncingScrollPhysics(),
//         itemCount:   _quizzes.length,
//         itemBuilder: (_, i) {
//           final q = _quizzes[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.quizList),
//             child: Container(
//               width:  200,
//               margin: const EdgeInsets.only(right: 14),
//               decoration: BoxDecoration(
//                 color:        q.bg,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color:      Colors.black.withOpacity(0.1),
//                       blurRadius: 8,
//                       offset:     const Offset(0, 2)),
//                 ],
//               ),
//               child: Stack(children: [
//                 Center(child: Icon(Icons.quiz,
//                     size: 52, color: Colors.white.withOpacity(0.15))),
//                 Positioned(
//                   bottom: 0, left: 0, right: 0,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 12, vertical: 10),
//                     decoration: BoxDecoration(
//                       color:        Colors.black.withOpacity(0.3),
//                       borderRadius: const BorderRadius.only(
//                           bottomLeft:  Radius.circular(16),
//                           bottomRight: Radius.circular(16)),
//                     ),
//                     child: Text(q.title,
//                         style: const TextStyle(
//                             color:      Colors.white,
//                             fontWeight: FontWeight.bold,
//                             fontSize:   13)),
//                   ),
//                 ),
//               ]),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════════════════════
//   // TESTIMONIALS (all roles)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _testimonialList(BuildContext context) {
//     return SizedBox(
//       height: 160,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding:     const EdgeInsets.symmetric(horizontal: 16),
//         physics:     const BouncingScrollPhysics(),
//         itemCount:   _testimonials.length,
//         itemBuilder: (_, i) {
//           final t = _testimonials[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.testimonialList),
//             child: Container(
//               width:  280,
//               margin: const EdgeInsets.only(right: 14),
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color:        context.colorScheme.surface,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color:      Colors.black.withOpacity(0.07),
//                       blurRadius: 8,
//                       offset:     const Offset(0, 2)),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(children: [
//                     CircleAvatar(
//                       radius:          20,
//                       backgroundColor: context.colorScheme.primary
//                           .withOpacity(0.15),
//                       child: Text(t.initial,
//                           style: TextStyle(
//                               color:      context.colorScheme.primary,
//                               fontWeight: FontWeight.bold)),
//                     ),
//                     const SizedBox(width: 10),
//                     Expanded(child: Text(t.name,
//                         style: context.textTheme.labelLarge)),
//                     const Icon(Icons.format_quote,
//                         color: Colors.amber, size: 20),
//                   ]),
//                   const SizedBox(height: 8),
//                   Expanded(
//                     child: Text(t.text,
//                         style:    context.textTheme.bodySmall,
//                         maxLines: 4,
//                         overflow: TextOverflow.ellipsis),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════════════════════
//   // HELPERS
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _typeChip(String type) {
//     Color start, end;
//     switch (type.toLowerCase()) {
//       case 'fresher':
//         start = const Color(0xFF2ECC71); end = const Color(0xFF26D0CE);
//         break;
//       case 'full time':
//         start = const Color(0xFFE65100); end = const Color(0xFFFF8F00);
//         break;
//       default:
//         start = const Color(0xFF1565C0); end = const Color(0xFF42A5F5);
//     }
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//       decoration: BoxDecoration(
//         gradient:     LinearGradient(colors: [start, end]),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Text(type,
//           style: const TextStyle(
//               color:      Colors.white,
//               fontSize:   11,
//               fontWeight: FontWeight.w600)),
//     );
//   }
//
//   Widget _chip(BuildContext context, String label, Color bg, Color fg) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
//       decoration:
//       BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
//       child: Text(label,
//           style: TextStyle(
//               color: fg, fontSize: 10, fontWeight: FontWeight.w600)),
//     );
//   }
//
//   Widget _outlineBtn(BuildContext context, String label, VoidCallback onTap) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
//         decoration: BoxDecoration(
//           border:       Border.all(color: context.colorScheme.primary),
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: Text(label,
//             style: context.textTheme.labelMedium
//                 ?.copyWith(color: context.colorScheme.primary)),
//       ),
//     );
//   }
//
//   Widget _filledBtn(BuildContext context, String label, VoidCallback onTap) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
//         decoration: BoxDecoration(
//           color:        context.colorScheme.primary,
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: Text(label,
//             style: context.textTheme.labelMedium
//                 ?.copyWith(color: context.colorScheme.onPrimary)),
//       ),
//     );
//   }
// }


///WITH API
///

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/core/utils/role_utils.dart';
import 'package:upxgen/features/home/dashboard/employee/controller/employee_dashboard_controller.dart';
import 'package:upxgen/features/home/dashboard/employee/data/model/emp_home_response.dart' as emp;
import 'package:upxgen/features/home/dashboard/employer/controller/employer_dashboard_controller.dart';
import 'package:upxgen/features/home/dashboard/employer/data/model/home_response.dart' as empr;
import 'package:upxgen/features/home/dashboard/main_category_common/controller/manage_main_category_controller.dart';
import 'package:upxgen/features/home/dashboard/main_category_common/data/model/main_category_response.dart';
import 'package:upxgen/features/home/dashboard/mentor/controller/mentor_dashboard_controller.dart';
import 'package:upxgen/features/home/dashboard/mentor/data/model/mentor_home_response.dart' as mentor;
import 'package:upxgen/features/home/presentation/screens/role_confirm_dialog.dart';
import 'package:upxgen/widgets/AppShell/appshell.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// HOME SCREEN — Mirrors all 3 Kotlin Fragments exactly
//
// Kotlin fragments:
//   EmpUIHomeFragment   → intern   → fetchEmpDashData(userId, catId, lang, keyword)
//   EmprUIHomeFragment  → employer → fetchEmprDashData(userId, catId, lang)
//   MentorHomeFragment  → mentor   → fetchMentorDashData(userId, catId, lang)
//
// Choose Your Field:
//   ALL roles → fetchManageMainCategories(languageCode)  [separate API]
//   Kotlin: CatalogController/manage_main_category
//   NOT section_data from dashboard — that's field detail data
//
// Section visibility rules (from Kotlin setupDashboard):
//   INTERN:
//     job_list_data          → only if available_job_status == "Active"
//     got_job_requests_data  → only if not empty
//     ads_data               → only Active status items
//     community_data         → only if not empty
//     e_learn_data           → only if not empty
//     challenge_types_data   → only if not empty
//     mentor_data            → only if not empty
//     quiz_data              → only if not empty
//
//   EMPLOYER:
//     job_list_data (candidates) → available_emp list
//     employer_jobs_data (posts) → only if job_post_status == "Active" && not empty
//     ads_data               → only Active status
//     community_data         → only if community_status == "Active" && not empty
//     e_learn_data           → only Active status
//     challenge_types_data   → only if not empty
//     mentor_data            → only if not empty
//     reels_data             → only Active status
//     quiz_data              → only if not empty
//
//   MENTOR:
//     job_list_data          → only if available_job_status == "Active"
//     got_job_requests_data  → only if got_job_status == "Active" && not empty
//     ads_data               → only Active status
//     community_data         → only if community_status == "Active" && not empty
//     e_learn_data           → only Active status
//     challenge_types_data   → only if not empty
//     new_mentor_data        → Always shown (available mentors)
//     mentor_data            → Always shown (mentees)
//     reels_data             → only Active status
//     quiz_data              → only if not empty
//
// Search:
//   Intern:   search re-calls fetchEmpDashData with keyword (>= 3 chars or clear)
//   Employer: search bar visible but employer uses a different approach (voice search)
//   Mentor:   has search bar too — same as intern, calls fetchMentorDashData with keyword
// ═══════════════════════════════════════════════════════════════════════════════

class InternHomeScreen extends ConsumerStatefulWidget {
  const InternHomeScreen({super.key});

  @override
  ConsumerState<InternHomeScreen> createState() => _InternHomeScreenState();
}

class _InternHomeScreenState extends ConsumerState<InternHomeScreen> {

  // ── Role detection ─────────────────────────────────────────────────────────
  String get _appRole => AppPrefs.instance.appRole;
  String get _roleId  => AppPrefs.instance.roleId;

  // bool get _isEmployer {
  //   if (_appRole == RoleUtils.ROLE_EMPLOYER)           return true;
  //   if (_roleId  == RoleUtils.ROLE_ID_EMPLOYER)        return true;
  //   if (_appRole.toLowerCase() == 'employer')          return true;
  //   return false;
  // }
  //
  // bool get _isMentor {
  //   if (_appRole == RoleUtils.ROLE_MENTOR)             return true;
  //   if (_roleId  == RoleUtils.ROLE_ID_MENTOR)          return true;
  //   if (_appRole.toLowerCase() == 'mentor')            return true;
  //   return false;
  // }
  //
  // bool get _isIntern => !_isEmployer && !_isMentor;

  AppUserRole get currentRole =>
      RoleUtils.resolve(
        isLoggedIn: AppPrefs.instance.isLoggedIn,
        roleId: AppPrefs.instance.roleId,
        appRole: AppPrefs.instance.appRole,
      );

  bool get _isEmployer => currentRole == AppUserRole.employer;
  bool get _isMentor   => currentRole == AppUserRole.mentor;
  bool get _isIntern   => currentRole == AppUserRole.intern;
  // ── Prefs shortcuts ────────────────────────────────────────────────────────
  String get _userId => AppPrefs.instance.userId;
  // Kotlin uses languageName stored as language code e.g. "en", "hi"
  // Default to 'en' if empty — matches Kotlin fallback
  String get _lang {
    final l = AppPrefs.instance.languageName.trim();
    return l.isEmpty ? 'en' : l;
  }

  // ── State ──────────────────────────────────────────────────────────────────
  final _searchCtrl = TextEditingController();
  String _catId   = '';   // selected main category — starts empty (all)
  String _keyword = '';   // search keyword (intern + mentor)

  // ── Lifecycle ──────────────────────────────────────────────────────────────
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkFirstLogin();
      if (mounted) {
        _fetchAll();
      }
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  // ── Fetch all data — mirrors Kotlin fetchInitialData() ─────────────────────
  // void _fetchAll() {
  //   // Debug — print what we have in prefs
  //   debugPrint('═══ HOME FETCH DEBUG ═══');
  //   debugPrint('userId     : ${AppPrefs.instance.userId}');
  //   debugPrint('appRole    : ${AppPrefs.instance.appRole}');
  //   debugPrint('roleId     : ${AppPrefs.instance.roleId}');
  //   debugPrint('languageName: ${AppPrefs.instance.languageName}');
  //   debugPrint('isLoggedIn : ${AppPrefs.instance.isLoggedIn}');
  //   debugPrint('isEmployer : $_isEmployer');
  //   debugPrint('isMentor   : $_isMentor');
  //   debugPrint('isIntern   : $_isIntern');
  //   debugPrint('═══════════════════════');
  //
  //   _fetchCategories();
  //   _fetchDashboard();
  // }

  Future<void> _fetchAll() async {
    await ref
        .read(manageMainCategoryControllerProvider.notifier)
        .fetchManageMainCategories(languageCode: _lang);

    final cats =
        ref.read(manageMainCategoryControllerProvider)
            .valueOrNull
            ?.data ?? [];

    if (cats.isNotEmpty) {
      _catId = cats.first.id.toString(); // Kotlin-like default category
    }

    // Debug — print what we have in prefs
    debugPrint('═══ HOME FETCH DEBUG ═══');
    debugPrint('userId     : ${AppPrefs.instance.userId}');
    debugPrint('appRole    : ${AppPrefs.instance.appRole}');
    debugPrint('roleId     : ${AppPrefs.instance.roleId}');
    debugPrint('languageName: ${AppPrefs.instance.languageName}');
    debugPrint('isLoggedIn : ${AppPrefs.instance.isLoggedIn}');
    debugPrint('isEmployer : $_isEmployer');
    debugPrint('isMentor   : $_isMentor');
    debugPrint('isIntern   : $_isIntern');
    debugPrint('═══════════════════════');
    _fetchDashboard();
  }

  // CatalogController/manage_main_category  — all roles
  void _fetchCategories() {
    ref.read(manageMainCategoryControllerProvider.notifier)
        .fetchManageMainCategories(languageCode: _lang);
  }

  // Role-specific dashboard API call
  void _fetchDashboard({String? keyword}) {
    final kw = keyword ?? _keyword;

    if (_isEmployer) {
      ref.read(employerDashboardControllerProvider.notifier).fetchDashboard(
        userId:         _userId,
        mainCategoryId: _catId,
        languageCode:   _lang,
      );
    } else if (_isMentor) {
      ref.read(mentorDashboardControllerProvider.notifier).fetchDashboard(
        userId:         _userId,
        mainCategoryId: _catId,
        languageCode:   _lang,
      );
    } else {
      // Intern
      ref.read(employeeDashboardControllerProvider.notifier).fetchDashboard(
        userId:         _userId,
        mainCategoryId: _catId,
        languageCode:   _lang,
        keyword:        kw,
      );
    }
  }

  // ── Search — Kotlin: query >= 3 chars triggers searchData(query)
  //            clear → searchData("")
  void _onSearch(String query) {
    final trimmed = query.trim();
    if (trimmed.length >= 3 || trimmed.isEmpty) {
      _keyword = trimmed;
      _fetchDashboard(keyword: trimmed);
    }
  }

  // ── Category tap — Kotlin: openCategory(catId) → TabPagesActivity
  //   In Flutter: navigate to field detail screen
  void _onCategoryTap(String catId, String catName) {
    if (AppPrefs.instance.isLoggedIn) {
      context.push('${AppRoutes.fieldDetail}?main_category_id=$catId');
    } else {
      context.go(AppRoutes.login);
    }
  }

  // ── First-login role confirm dialog ───────────────────────────────────────
  void _checkFirstLogin() {
    final p = AppPrefs.instance;
    if (!p.isLoggedIn || p.generateProfileCheck.isNotEmpty) return;

    final currentRole = _roleId == RoleUtils.ROLE_ID_EMPLOYER
        ? AppUserRole.employer
        : _roleId == RoleUtils.ROLE_ID_MENTOR
        ? AppUserRole.mentor
        : AppUserRole.intern;

    showDialog(
      context:          context,
      barrierDismissible: false,
      builder: (_) => RoleConfirmDialog(
        currentRole: currentRole,
        onConfirmed: (confirmed) {
          AppPrefs.instance.appRole              = RoleUtils.toAppRoleString(confirmed);
          AppPrefs.instance.generateProfileCheck = 'done';
          context.go(RoleUtils.homeRouteFor(confirmed));
        },
      ),
    );
  }

  // ── View All routing ───────────────────────────────────────────────────────
  void _viewAll(String section) {
    switch (section) {
      case 'Available Opportunities': context.push(AppRoutes.opportunities);     return;
      case 'Got Jobs':                context.push(AppRoutes.opportunities);     return;
      case 'Available Candidate':     context.push(AppRoutes.opportunities);     return;
      case 'Job Post':                context.push(AppRoutes.opportunities);     return;
      case 'Competitions':            context.push(AppRoutes.competitions);      return;
      case 'Community':               context.push(AppRoutes.communityList);     return;
      case 'E Learn Era Shorts':      context.push(AppRoutes.videoList);         return;
      case 'Challenge':               context.push(AppRoutes.challengeTypeList); return;
      case 'Available Mentor':        context.push(AppRoutes.mentorList);        return;
      case 'My Mentees':              context.push(AppRoutes.mentorList);        return;
      case 'Quiz':                    context.push(AppRoutes.quizList);          return;
      case 'Testimonial':             context.push(AppRoutes.testimonialList);   return;
    }
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // BUILD
  // ═══════════════════════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    // Watch states
    final catState    = ref.watch(manageMainCategoryControllerProvider);
    final empState    = _isIntern   ? ref.watch(employeeDashboardControllerProvider)  : null;
    final emprState   = _isEmployer ? ref.watch(employerDashboardControllerProvider)  : null;
    final mentorState = _isMentor   ? ref.watch(mentorDashboardControllerProvider)    : null;

    final dashLoading = (empState?.isLoading ?? false) ||
        (emprState?.isLoading ?? false) || (mentorState?.isLoading ?? false);

    // Show error if API failed
    //final dashError = empState?.error ?? emprState?.error ?? mentorState?.error;
    // if (dashError != null) {
    //   debugPrint('HOME API ERROR: $dashError');
    // }
    debugPrint("empState error => ${empState?.error}");
    debugPrint("emprState error => ${emprState?.error}");
    debugPrint("mentorState error => ${mentorState?.error}");

    final dashError =
        empState?.error ??
            emprState?.error ??
            mentorState?.error;

    if (dashError != null) {
      debugPrint("HOME API ERROR: $dashError");
    }

    // Extract first data item from whichever response is active
    final emp.EmpHomeMainData?    ed = empState?.valueOrNull?.data.firstOrNull;
    final empr.HomeMainData?      rd = emprState?.valueOrNull?.data.firstOrNull;
    final mentor.MentorHomeMainData? md = mentorState?.valueOrNull?.data.firstOrNull;

    // Main categories for "Choose Your Field"
    final categories = catState.valueOrNull?.data ?? [];

    return Column(
      children: [
        _buildAppBar(context),

        // Search bar — Kotlin: ALL 3 fragments have etSearch (intern/mentor/employer)
        _buildSearchBar(context),

        Expanded(
          child: ColoredBox(
            color: context.colorScheme.background,
            child: dashLoading
                ? const Center(child: CircularProgressIndicator())
                : dashError != null
                ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline,
                        size: 48, color: Colors.red),
                    const SizedBox(height: 12),
                    Text('Failed to load data',
                        style: context.textTheme.titleMedium),
                    const SizedBox(height: 8),
                    Text(dashError.toString(),
                        style: context.textTheme.bodySmall,
                        textAlign: TextAlign.center),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _fetchAll,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            )
                : RefreshIndicator(
              onRefresh: () async => _fetchAll(),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),

                    // ── Choose Your Field — ManageMainCategory API ─────
                    _section('Choose Your Field', null),
                    _fieldsGrid(context, categories),
                    const SizedBox(height: 20),

                    // ─── INTERN SECTIONS ─────────────────────────────
                    if (_isIntern && ed != null) ...[
                      // Available Opportunities (only if available_job_status == "Active")
                      if (ed.available_job_status.toLowerCase() == 'active' &&
                          ed.job_list_data.isNotEmpty) ...[
                        _section('Available Opportunities', 'View All'),
                        _opportunitiesList(context, ed.job_list_data),
                        const SizedBox(height: 20),
                      ],

                      // Got Jobs (only if not empty)
                      if (ed.got_job_requests_data.isNotEmpty) ...[
                        _section('Got Jobs', 'View All'),
                        _gotJobsList(context, ed.got_job_requests_data),
                        const SizedBox(height: 20),
                      ],

                      // Competitions — ads Active only
                      ..._adsSection(context, ed.ads_data),

                      // Community — not empty
                      if (ed.community_data.isNotEmpty) ...[
                        _section('Community', 'View All'),
                        _communityList(context, ed.community_data),
                        const SizedBox(height: 20),
                      ],

                      // E Learn — not empty
                      if (ed.e_learn_data.isNotEmpty) ...[
                        _section('E Learn Era Shorts', 'View All'),
                        _elearnList(context, ed.e_learn_data),
                        const SizedBox(height: 20),
                      ],

                      // Challenge — not empty
                      if (ed.challenge_types_data.isNotEmpty) ...[
                        _section('Challenge', 'View All'),
                        _challengeList(context, ed.challenge_types_data),
                        const SizedBox(height: 20),
                      ],

                      // Available Mentor — not empty
                      if (ed.mentor_data.isNotEmpty) ...[
                        _section('Available Mentor', 'View All'),
                        _mentorList(context, ed.mentor_data),
                        const SizedBox(height: 20),
                      ],

                      // Quiz — not empty
                      if (ed.quiz_data.isNotEmpty) ...[
                        _section('Quiz', 'View All'),
                        _quizList(context, ed.quiz_data),
                        const SizedBox(height: 20),
                      ],
                    ],

                    // ─── EMPLOYER SECTIONS ────────────────────────────
                    // Kotlin HomeMainData fields:
                    //   available_employee_status + available_employees_data → candidates
                    //   job_post_status + employer_jobs_data → posted jobs
                    if (_isEmployer && rd != null) ...[
                      // Available Candidates
                      if (rd.available_employee_status.toLowerCase() == 'active' &&
                          rd.available_employees_data.isNotEmpty) ...[
                        _section('Available Candidate', 'View All'),
                        _candidateList(context, _toEmpJobs(rd.available_employees_data)),
                        const SizedBox(height: 20),
                      ],

                      // Job Post
                      if (rd.job_post_status.toLowerCase() == 'active' &&
                          rd.employer_jobs_data.isNotEmpty) ...[
                        _section('Job Post', 'View All'),
                        _jobPostList(context, _toEmpJobs(rd.employer_jobs_data)),
                        const SizedBox(height: 20),
                      ],

                      // Competitions — ads Active only
                      ..._adsSection(context, _toEmpAds(rd.ads_data)),

                      // Community — status Active && not empty
                      if (rd.community_status.toLowerCase() == 'active' &&
                          rd.community_data.isNotEmpty) ...[
                        _section('Community', 'View All'),
                        _communityList(context, _toEmpCommunity(rd.community_data)),
                        const SizedBox(height: 20),
                      ],

                      // E Learn — Active only
                      ...() {
                        final active = rd.e_learn_data
                            .where((e) => e.status.toLowerCase() == 'active')
                            .toList();
                        if (active.isEmpty) return <Widget>[];
                        return [
                          _section('E Learn Era Shorts', 'View All'),
                          _elearnList(context, _toEmpElearn(active)),
                          const SizedBox(height: 20),
                        ];
                      }(),

                      // Challenge — not empty
                      if (rd.challenge_types_data.isNotEmpty) ...[
                        _section('Challenge', 'View All'),
                        _challengeList(context, _toEmpChallenges(rd.challenge_types_data)),
                        const SizedBox(height: 20),
                      ],

                      // Available Mentor — not empty
                      if (rd.mentor_data.isNotEmpty) ...[
                        _section('Available Mentor', 'View All'),
                        _mentorList(context, _toEmpMentors(rd.mentor_data)),
                        const SizedBox(height: 20),
                      ],

                      // Reels — Active only
                      ...() {
                        final active = rd.reels_data
                            .where((r) => r.status.toLowerCase() == 'active')
                            .toList();
                        if (active.isEmpty) return <Widget>[];
                        return [
                          _section('E Learn Era Shorts', 'View All'),
                          _reelsList(context, _toEmpReels(active)),
                          const SizedBox(height: 20),
                        ];
                      }(),

                      // Quiz — not empty
                      if (rd.quiz_data.isNotEmpty) ...[
                        _section('Quiz', 'View All'),
                        _quizList(context, _toEmpQuiz(rd.quiz_data)),
                        const SizedBox(height: 20),
                      ],
                    ],

                    // ─── MENTOR SECTIONS ──────────────────────────────
                    if (_isMentor && md != null) ...[
                      // Available Opportunities
                      if (md.available_job_status.toLowerCase() == 'active' &&
                          md.job_list_data.isNotEmpty) ...[
                        _section('Available Opportunities', 'View All'),
                        _opportunitiesList(context, _toEmpJobs(md.job_list_data)),
                        const SizedBox(height: 20),
                      ],

                      // Got Jobs
                      if (md.got_job_status.toLowerCase() == 'active' &&
                          md.got_job_requests_data.isNotEmpty) ...[
                        _section('Got Jobs', 'View All'),
                        _gotJobsList(context, _toEmpGotJobs(md.got_job_requests_data)),
                        const SizedBox(height: 20),
                      ],

                      // Competitions
                      ..._adsSection(context, _toEmpAds(md.ads_data)),

                      // Community
                      if (md.community_status.toLowerCase() == 'active' &&
                          md.community_data.isNotEmpty) ...[
                        _section('Community', 'View All'),
                        _communityList(context, _toEmpCommunity(md.community_data)),
                        const SizedBox(height: 20),
                      ],

                      // E Learn
                      ...() {
                        final active = md.e_learn_data
                            .where((e) => e.status.toLowerCase() == 'active')
                            .toList();
                        if (active.isEmpty) return <Widget>[];
                        return [
                          _section('E Learn Era Shorts', 'View All'),
                          _elearnList(context, _toEmpElearn(active)),
                          const SizedBox(height: 20),
                        ];
                      }(),

                      // Challenge
                      if (md.challenge_types_data.isNotEmpty) ...[
                        _section('Challenge', 'View All'),
                        _challengeList(context, _toEmpChallenges(md.challenge_types_data)),
                        const SizedBox(height: 20),
                      ],

                      // Available Mentor — new_mentor_data
                      if (md.new_mentor_data.isNotEmpty) ...[
                        _section('Available Mentor', 'View All'),
                        _mentorList(context, _toEmpMentors(md.new_mentor_data)),
                        const SizedBox(height: 20),
                      ],

                      // My Mentees — mentor_data (MenteesData)
                      if (md.mentor_data.isNotEmpty) ...[
                        _section('My Mentees', 'View All'),
                        _menteesList(context, md.mentor_data),
                        const SizedBox(height: 20),
                      ],

                      // Reels
                      ...() {
                        final active = md.reels_data
                            .where((r) => r.status.toLowerCase() == 'active')
                            .toList();
                        if (active.isEmpty) return <Widget>[];
                        return [
                          _section('E Learn Era Shorts', 'View All'),
                          _reelsList(context, _toEmpReels(active)),
                          const SizedBox(height: 20),
                        ];
                      }(),

                      // Quiz
                      if (md.quiz_data.isNotEmpty) ...[
                        _section('Quiz', 'View All'),
                        _quizList(context, _toEmpQuiz(md.quiz_data)),
                        const SizedBox(height: 20),
                      ],
                    ],

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ── Type converters — models are structurally identical across packages ────
  // Convert empr/mentor types to emp types via JSON round-trip
  // (Same Kotlin data classes duplicated per package — fields are identical)
  // List<emp.JobListData> _toEmpJobs(List items) =>
  //     items.map((e) => emp.JobListData.fromJson(
  //         (e as dynamic).toJson() as Map<String, dynamic>)).toList();

  List<emp.JobListData> _toEmpJobs(List items) =>
      items.map((e) {
        final json = (e as dynamic).toJson() as Map<String, dynamic>;
        // Re-serialize nested lists to plain maps
        if (json['categories'] is List) {
          json['categories'] = (json['categories'] as List)
              .map((c) => c is Map ? c : (c as dynamic).toJson())
              .toList();
        }
        if (json['job_types'] is List) {
          json['job_types'] = (json['job_types'] as List)
              .map((c) => c is Map ? c : (c as dynamic).toJson())
              .toList();
        }
        if (json['sub_categories'] is List) {
          json['sub_categories'] = (json['sub_categories'] as List)
              .map((c) => c is Map ? c : (c as dynamic).toJson())
              .toList();
        }
        return emp.JobListData.fromJson(json);
      }).toList();
  List<emp.AdsData> _toEmpAds(List items) =>
      items.map((e) => emp.AdsData.fromJson(
          (e as dynamic).toJson() as Map<String, dynamic>)).toList();

  List<emp.CommunityData> _toEmpCommunity(List items) =>
      items.map((e) => emp.CommunityData.fromJson(
          (e as dynamic).toJson() as Map<String, dynamic>)).toList();

  List<emp.ELearnData> _toEmpElearn(List items) =>
      items.map((e) => emp.ELearnData.fromJson(
          (e as dynamic).toJson() as Map<String, dynamic>)).toList();

  List<emp.ReelsData> _toEmpReels(List items) =>
      items.map((e) => emp.ReelsData.fromJson(
          (e as dynamic).toJson() as Map<String, dynamic>)).toList();

  List<emp.ChallenegeTypeData> _toEmpChallenges(List items) =>
      items.map((e) => emp.ChallenegeTypeData.fromJson(
          (e as dynamic).toJson() as Map<String, dynamic>)).toList();

  // List<emp.MentorData> _toEmpMentors(List items) =>
  //     items.map((e) => emp.MentorData.fromJson(
  //         (e as dynamic).toJson() as Map<String, dynamic>)).toList();

  List<emp.MentorData> _toEmpMentors(List items) =>
      items.map((e) {
        final json = (e as dynamic).toJson() as Map<String, dynamic>;
        // sub_category_id is List from API but model expects String?
        if (json['sub_category_id'] is List) {
          json['sub_category_id'] = null;
        }
        for (final key in ['mentor_main_category', 'mentorMainCategory']) {
          if (json[key] is List) {
            json[key] = (json[key] as List)
                .map((c) => c is Map<String, dynamic> ? c : (c as dynamic).toJson() as Map<String, dynamic>)
                .toList();
          }
        }
        if (json['category_id'] is List) {
          json['category_id'] = (json['category_id'] as List)
              .map((c) => c?.toString() ?? '')
              .toList();
        }
        return emp.MentorData.fromJson(json);
      }).toList();

  List<emp.QuizData> _toEmpQuiz(List items) =>
      items.map((e) => emp.QuizData.fromJson(
          (e as dynamic).toJson() as Map<String, dynamic>)).toList();

  List<emp.GotJobData> _toEmpGotJobs(List items) =>
      items.map((e) => emp.GotJobData.fromJson(
          (e as dynamic).toJson() as Map<String, dynamic>)).toList();

  // ── Ads section helper ─────────────────────────────────────────────────────
  List<Widget> _adsSection(BuildContext context, List<emp.AdsData> ads) {
    final active = ads.where((a) => a.status.toLowerCase() == 'active').toList();
    if (active.isEmpty) return [];
    return [
      _section('Competitions', 'View All'),
      _competitionsList(context, active),
      const SizedBox(height: 20),
    ];
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // APP BAR — matches Kotlin topheader.xml
  // Hamburger left | "Home" title | streak🔥 | coins🪙 | bell🔔
  // Background: primary color with bottom rounded corners
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _buildAppBar(BuildContext context) {
    final scheme = context.colorScheme;
    final coins  = AppPrefs.instance.coinCountInt;

    return Container(
      decoration: BoxDecoration(
        color: scheme.primary,
        borderRadius: const BorderRadius.only(
          bottomLeft:  Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 3)),
        ],
      ),
      padding: EdgeInsets.only(
        top:    MediaQuery.of(context).padding.top + 10,
        bottom: 14, left: 16, right: 16,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: AppShell.openDrawer,
            child: Icon(Icons.menu, color: scheme.onPrimary, size: 26),
          ),
          const SizedBox(width: 14),
          Text('Home',
              style: context.textTheme.titleLarge
                  ?.copyWith(color: scheme.onPrimary, fontWeight: FontWeight.bold)),
          const Spacer(),

          // 🔥 Streak
          GestureDetector(
            onTap: () => context.push(AppRoutes.streakSummary),
            child: _appBarBadge(asset: AppAssets.fire, count: 0),
          ),
          const SizedBox(width: 14),

          // 🪙 Coins — real count from AppPrefs.coinCountInt
          GestureDetector(
            onTap: () => context.push(AppRoutes.coinRewards),
            child: _appBarBadge(asset: AppAssets.coin, count: coins),
          ),
          const SizedBox(width: 14),

          // 🔔 Notifications
          GestureDetector(
            onTap: () => context.push(AppRoutes.notifications),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(Icons.notifications_none_outlined,
                    color: context.colorScheme.onPrimary, size: 26),
                // notification count badge — integrate later
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _appBarBadge({required String asset, required int count}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Image.asset(asset, width: 26, height: 26,
            errorBuilder: (_, __, ___) =>
                Icon(Icons.local_fire_department, color: Colors.orange, size: 26)),
        if (count > 0)
          Positioned(
            top: -6, right: -8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(10)),
              child: Text('$count',
                  style: const TextStyle(
                      color: Colors.white, fontSize: 10,
                      fontWeight: FontWeight.bold)),
            ),
          ),
      ],
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // SEARCH BAR
  // Kotlin: ALL 3 fragments have etSearch (intern has it visible,
  //         employer has visibility="gone" initially but still present,
  //         mentor has it too)
  // In Flutter: show for all but employer hides it by visibility (or skip)
  // Decision: show for intern + mentor, hide for employer (matches fragment_empr_u_i_home.xml visibility="gone")
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _buildSearchBar(BuildContext context) {
    // Employer search is visibility=gone in Kotlin XML
    if (_isEmployer) return const SizedBox.shrink();

    return Container(
      color: context.colorScheme.background,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color:        context.colorScheme.surface,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
              color: context.colorScheme.outline.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.06),
                blurRadius: 6, offset: const Offset(0, 2)),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 14),
            Icon(Icons.search,
                color: context.colorScheme.primary, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _searchCtrl,
                onChanged:  _onSearch,
                onSubmitted: _onSearch,
                decoration: InputDecoration(
                  hintText: 'Search...',
                  hintStyle: context.textTheme.bodyMedium?.copyWith(
                      color: context.colorScheme.onBackground.withOpacity(0.4)),
                  border:         InputBorder.none,
                  isDense:        true,
                  contentPadding: EdgeInsets.zero,
                ),
                style: context.textTheme.bodyMedium,
              ),
            ),
            if (_searchCtrl.text.isNotEmpty)
              GestureDetector(
                onTap: () {
                  _searchCtrl.clear();
                  _onSearch('');
                },
                child: Icon(Icons.clear,
                    color: context.colorScheme.onBackground.withOpacity(0.5),
                    size: 20),
              ),
            const SizedBox(width: 6),
            Icon(Icons.mic_none_outlined,
                color: context.colorScheme.onBackground.withOpacity(0.5),
                size: 22),
            const SizedBox(width: 14),
          ],
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // SECTION HEADER
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _section(String title, String? action) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Container(
            width: 4, height: 22,
            decoration: BoxDecoration(
              color:        context.colorScheme.primary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Text(title, style: context.textTheme.titleMedium),
          const Spacer(),
          if (action != null)
            GestureDetector(
              onTap: () => _viewAll(title),
              child: Text(action,
                  style: context.textTheme.labelLarge
                      ?.copyWith(color: context.colorScheme.primary)),
            ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // CHOOSE YOUR FIELD — ManageMainCategory API
  // MainCategory: id, name, main_category_id, image, isSelected
  // Kotlin: GridLayoutManager(context, 2, HORIZONTAL, false)
  // ═══════════════════════════════════════════════════════════════════════════
  static const _fieldColors = [
    Color(0xFFFFF3E0), Color(0xFFEDE7F6), Color(0xFFFFF8E1),
    Color(0xFFE8EAF6), Color(0xFFE8F5E9), Color(0xFFFFF9C4),
    Color(0xFFE3F2FD), Color(0xFFFCE4EC),
  ];

  Widget _fieldsGrid(BuildContext context, List<MainCategory> categories) {
    if (categories.isEmpty) {
      // Fallback static
      return _staticFieldsGrid(context);
    }

    // 2-row horizontal grid matching Kotlin GridLayoutManager HORIZONTAL 2 rows
    final row1 = categories.take(categories.length ~/ 2 + categories.length % 2).toList();
    final row2 = categories.skip(row1.length).toList();

    return SizedBox(
      height: 280,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            Row(
              children: row1.asMap().entries.map((e) =>
                  _fieldCard(context, e.value, e.key)).toList(),
            ),
            const SizedBox(height: 10),
            Row(
              children: row2.asMap().entries.map((e) =>
                  _fieldCard(context, e.value, e.key + row1.length)).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fieldCard(BuildContext context, MainCategory cat, int index) {
    final bg = _fieldColors[index % _fieldColors.length];
    return GestureDetector(
      onTap: () => _onCategoryTap(cat.id.toString(), cat.name),
      child: Container(
        width:  120, height: 125,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color:        bg,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.06),
                blurRadius: 6, offset: const Offset(0, 2)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (cat.image.isNotEmpty)
              Image.network(cat.image, width: 70, height: 70, fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const Icon(Icons.category, size: 40))
            else
              const Icon(Icons.category, size: 40),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Text(cat.name,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w600,
                      color: Colors.black87)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _staticFieldsGrid(BuildContext context) {
    const static_ = [
      ('Engineering', '⚙️', Color(0xFFFFF3E0)),
      ('AI/ML',       '🧠', Color(0xFFEDE7F6)),
      ('Management',  '💼', Color(0xFFFFF8E1)),
      ('Computer/IT', '💻', Color(0xFFE8EAF6)),
      ('Science',     '⚛️', Color(0xFFE8F5E9)),
      ('Finance',     '💰', Color(0xFFFFF9C4)),
    ];
    final row1 = static_.take(3).toList();
    final row2 = static_.skip(3).toList();

    return SizedBox(
      height: 280,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [row1, row2].map((row) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: row.map((f) => GestureDetector(
                onTap: () => _onCategoryTap('', f.$1),
                child: Container(
                  width: 120, height: 125,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    color: f.$3, borderRadius: BorderRadius.circular(18),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06),
                        blurRadius: 6, offset: const Offset(0, 2))],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(f.$2, style: const TextStyle(fontSize: 40)),
                      const SizedBox(height: 8),
                      Text(f.$1, textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 12,
                              fontWeight: FontWeight.w600, color: Colors.black87)),
                    ],
                  ),
                ),
              )).toList(),
            ),
          )).toList(),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // AVAILABLE OPPORTUNITIES — job_list_data (intern + mentor)
  // JobListData: title, job_title, company_name, description, location,
  //              apply_status, created_at, image, profile_image
  // ═══════════════════════════════════════════════════════════════════════════
  static const _cardColors = [
    Color(0xFF1565C0), Color(0xFF2E7D32), Color(0xFFE65100),
    Color(0xFF6A1B9A), Color(0xFF00695C), Color(0xFF880E4F),
  ];

  // Widget _opportunitiesList(BuildContext context, List<emp.JobListData> jobs) {
  //   return SizedBox(
  //     height: 230,
  //     child: ListView.builder(
  //       scrollDirection: Axis.horizontal,
  //       padding:  const EdgeInsets.symmetric(horizontal: 16),
  //       physics:  const BouncingScrollPhysics(),
  //       itemCount: jobs.length,
  //       itemBuilder: (_, i) {
  //         final j     = jobs[i];
  //         final color = _cardColors[i % _cardColors.length];
  //         final title = j.title.isNotEmpty ? j.title : j.job_title;
  //         return GestureDetector(
  //           onTap: () => context.push(AppRoutes.opportunities),
  //           child: Container(
  //             width:  270,
  //             margin: const EdgeInsets.only(right: 14),
  //             padding: const EdgeInsets.all(14),
  //             decoration: _cardDecor(context),
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               mainAxisSize: MainAxisSize.min,
  //               children: [
  //                 Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
  //                   _logoBox(color, j.image, j.company_name),
  //                   const SizedBox(width: 10),
  //                   Expanded(child: Column(
  //                     crossAxisAlignment: CrossAxisAlignment.start,
  //                     children: [
  //                       Text(title, style: context.textTheme.labelLarge,
  //                           maxLines: 1, overflow: TextOverflow.ellipsis),
  //                       Text(j.company_name, style: context.textTheme.bodySmall,
  //                           maxLines: 1, overflow: TextOverflow.ellipsis),
  //                     ],
  //                   )),
  //                   Icon(Icons.bookmark_border,
  //                       size: 18, color: Colors.grey.shade400),
  //                 ]),
  //                 const SizedBox(height: 6),
  //                 Text(j.description, style: context.textTheme.bodySmall,
  //                     maxLines: 1, overflow: TextOverflow.ellipsis),
  //                 const SizedBox(height: 8),
  //                 Row(
  //                   children: [
  //                     Flexible(
  //                       child: _chip(
  //                         j.location.isNotEmpty ? j.location : 'Remote',
  //                         context.colorScheme.surfaceVariant,
  //                         context.colorScheme.onBackground,
  //                       ),
  //                     ),
  //                     const SizedBox(width: 6),
  //                     _gradChip(j.apply_status.isNotEmpty ? j.apply_status : 'Intern'),
  //                     //const Spacer(),
  //                     Icon(Icons.calendar_today_outlined, size: 11,
  //                         color: context.colorScheme.onBackground.withOpacity(0.5)),
  //                     const SizedBox(width: 4),
  //                     Flexible(
  //                       child: Text(
  //                         j.created_at.length >= 10
  //                             ? j.created_at.substring(0, 10) : j.created_at,
  //                         style: context.textTheme.bodySmall,
  //                         overflow: TextOverflow.ellipsis,
  //                         maxLines: 1,
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               ],
  //             ),
  //           ),
  //         );
  //       },
  //     ),
  //   );
  // }

  Widget _opportunitiesList(BuildContext context, List<emp.JobListData> jobs) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: jobs.length,
        itemBuilder: (_, i) {
          final j = jobs[i];
          final color = _cardColors[i % _cardColors.length];
          final title = j.title.isNotEmpty ? j.title : j.job_title;
          final jobTypesText = j.job_types.map((t) => t.job_type_names).where((t) => t.isNotEmpty).join(' · ');
          return GestureDetector(
            onTap: () => context.push(AppRoutes.opportunities),
            child: Container(
              width: 300,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: _cardDecor(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top row: logo + title/company + bookmark
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    _logoBox(color, j.profile_image.isNotEmpty ? j.profile_image : j.image, j.company_name),
                    const SizedBox(width: 10),
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: context.textTheme.labelLarge,
                            maxLines: 1, overflow: TextOverflow.ellipsis),
                        Text(j.company_name, style: context.textTheme.bodySmall,
                            maxLines: 1, overflow: TextOverflow.ellipsis),
                      ],
                    )),
                    Icon(Icons.bookmark_border, size: 18, color: Colors.grey.shade400),
                  ]),
                  const SizedBox(height: 8),
                  // Description — 2 lines like Kotlin
                  Text(j.description, style: context.textTheme.bodySmall,
                      maxLines: 2, overflow: TextOverflow.ellipsis),
                  const Spacer(),
                  // Bottom row: job types | date
                  Row(children: [
                    if (jobTypesText.isNotEmpty)
                      _chip(jobTypesText,
                          context.colorScheme.surfaceVariant,
                          context.colorScheme.onBackground),
                    const Spacer(),
                    Icon(Icons.calendar_today_outlined, size: 11,
                        color: context.colorScheme.onBackground.withOpacity(0.5)),
                    const SizedBox(width: 4),
                    Text(
                      j.created_at.length >= 10
                          ? j.created_at.substring(0, 10) : j.created_at,
                      style: context.textTheme.bodySmall,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ]),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // GOT JOBS — got_job_requests_data
  // GotJobData: employee_name, designation, profile_image, salary, salary_amount, salary_type
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _gotJobsList(BuildContext context, List<emp.GotJobData> list) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:  const EdgeInsets.symmetric(horizontal: 16),
        physics:  const BouncingScrollPhysics(),
        itemCount: list.length,
        itemBuilder: (_, i) {
          final g = list[i];
          final salary = g.salary.isNotEmpty ? g.salary
              : '${g.salary_amount} / ${g.salary_type}';
          return GestureDetector(
            onTap: () => context.push(AppRoutes.opportunities),
            child: Container(
              width:  260,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: _cardDecor(context),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                _avatar(context, g.profile_image, g.employee_name),
                const SizedBox(width: 12),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(g.employee_name, style: context.textTheme.labelLarge,
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Text(g.designation, style: context.textTheme.bodySmall,
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: context.colorScheme.outline.withOpacity(0.4))),
                      child: Text(salary,
                          style: context.textTheme.bodySmall
                              ?.copyWith(fontSize: 11)),
                    ),
                  ],
                )),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // AVAILABLE CANDIDATES (employer) — job_list_data
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _candidateList(BuildContext context, List<emp.JobListData> list) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:  const EdgeInsets.symmetric(horizontal: 16),
        physics:  const BouncingScrollPhysics(),
        itemCount: list.length,
        itemBuilder: (_, i) {
          final c      = list[i];
          final skills = c.skill.split(',').where((s) => s.trim().isNotEmpty).toList();
          return GestureDetector(
            onTap: () => context.push(AppRoutes.opportunities),
            child: Container(
              width:  290,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: _cardDecor(context),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                _avatar(context, c.profile_image, c.user_name, size: 52),
                const SizedBox(width: 12),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(c.designation.isNotEmpty ? c.designation : c.main_category_name,
                        style: context.textTheme.labelLarge,
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 3),
                    Text(c.user_name, style: context.textTheme.bodySmall,
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 6),
                    ...skills.take(2).map((s) => Row(children: [
                      const Icon(Icons.circle, size: 5),
                      const SizedBox(width: 4),
                      Expanded(child: Text(s, style: context.textTheme.bodySmall,
                          maxLines: 1, overflow: TextOverflow.ellipsis)),
                    ])),
                  ],
                )),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // JOB POST (employer) — employer_jobs_data (HomeMainData.employer_jobs_data)
  // This is different from job_list_data — it's posted jobs
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _jobPostList(BuildContext context, List<emp.JobListData> list) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:  const EdgeInsets.symmetric(horizontal: 16),
        physics:  const BouncingScrollPhysics(),
        itemCount: list.length,
        itemBuilder: (_, i) {
          final j     = list[i];
          final color = _cardColors[i % _cardColors.length];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.opportunities),
            child: Container(
              width:  270,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: _cardDecor(context),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _logoBox(color, '', j.company_name),
                  const SizedBox(width: 10),
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(j.title.isNotEmpty ? j.title : j.job_title,
                          style: context.textTheme.labelLarge,
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text('₹${j.salary_amount} / ${j.salary_type}',
                          style: context.textTheme.bodySmall?.copyWith(
                              color: context.colorScheme.primary,
                              fontWeight: FontWeight.w600),
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  )),
                ]),
                const SizedBox(height: 8),
                Row(children: [
                  const Icon(Icons.location_on_outlined, size: 13),
                  const SizedBox(width: 4),
                  Expanded(child: Text(j.location,
                      style: context.textTheme.bodySmall,
                      maxLines: 1, overflow: TextOverflow.ellipsis)),
                ]),
                const Spacer(),
                Row(children: [
                  _chip(j.job_types.isNotEmpty
                      ? j.job_types.first.job_type_names : 'Onsite',
                      context.colorScheme.surfaceVariant,
                      context.colorScheme.onBackground),
                  const SizedBox(width: 6),
                  _gradChip(j.apply_status.isNotEmpty ? j.apply_status : 'Intern'),
                ]),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // COMPETITIONS — ads_data (Active only)
  // AdsData: name, image, status
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _competitionsList(BuildContext context, List<emp.AdsData> ads) {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:  const EdgeInsets.symmetric(horizontal: 16),
        physics:  const BouncingScrollPhysics(),
        itemCount: ads.length,
        itemBuilder: (_, i) {
          final a     = ads[i];
          final color = _cardColors[i % _cardColors.length];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.competitions),
            child: Container(
              width:  220,
              margin: const EdgeInsets.only(right: 14),
              decoration: BoxDecoration(
                color: color, borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.12),
                    blurRadius: 8, offset: const Offset(0, 3))],
              ),
              child: Stack(children: [
                if (a.image.isNotEmpty)
                  ClipRRect(borderRadius: BorderRadius.circular(16),
                      child: Image.network(a.image,
                          width: 220, height: 160, fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const SizedBox())),
                Center(child: const Text('🏆',
                    style: TextStyle(fontSize: 52))),
                Positioned(bottom: 0, left: 0, right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.35),
                          borderRadius: const BorderRadius.only(
                              bottomLeft:  Radius.circular(16),
                              bottomRight: Radius.circular(16))),
                      child: Text(a.name,
                          style: const TextStyle(color: Colors.white,
                              fontWeight: FontWeight.bold, fontSize: 14)),
                    )),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // COMMUNITY — community_data
  // CommunityData: title, description, join_count, image, is_community_join
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _communityList(BuildContext context, List<emp.CommunityData> list) {
    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:  const EdgeInsets.symmetric(horizontal: 16),
        physics:  const BouncingScrollPhysics(),
        itemCount: list.length,
        itemBuilder: (_, i) {
          final c     = list[i];
          final color = _cardColors[i % _cardColors.length];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.communityList),
            child: Container(
              width:  270,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: _cardDecor(context),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  _avatar(context, c.image, c.title, size: 40, color: color),
                  const SizedBox(width: 10),
                  Expanded(child: Text(c.title,
                      style: context.textTheme.labelLarge,
                      maxLines: 1, overflow: TextOverflow.ellipsis)),
                ]),
                const SizedBox(height: 6),
                Expanded(child: Text(c.description,
                    style: context.textTheme.bodySmall,
                    maxLines: 2, overflow: TextOverflow.ellipsis)),
                Row(children: [
                  Icon(Icons.person_outline, size: 13,
                      color: context.colorScheme.onBackground.withOpacity(0.5)),
                  const SizedBox(width: 4),
                  Text('${c.join_count} Members',
                      style: context.textTheme.bodySmall),
                  const Spacer(),
                  _outlineBtn(
                      c.is_community_join == 1 ? 'Joined' : 'Follow',
                          () {}),
                ]),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // E LEARN ERA SHORTS — e_learn_data
  // ELearnData: title, video_url, e_learn_category_name, status
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _elearnList(BuildContext context, List<emp.ELearnData> list) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:  const EdgeInsets.symmetric(horizontal: 16),
        physics:  const BouncingScrollPhysics(),
        itemCount: list.length,
        itemBuilder: (_, i) {
          final s = list[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.videoList),
            child: Container(
              width:  220,
              margin: const EdgeInsets.only(right: 14),
              decoration: BoxDecoration(
                color: Colors.grey.shade900,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Stack(children: [
                Center(child: Icon(Icons.play_circle_fill,
                    size: 52, color: Colors.red.shade600)),
                Positioned(bottom: 0, left: 0, right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          borderRadius: const BorderRadius.only(
                              bottomLeft:  Radius.circular(16),
                              bottomRight: Radius.circular(16))),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(s.title,
                              style: const TextStyle(color: Colors.white,
                                  fontWeight: FontWeight.bold, fontSize: 13)),
                          Text(s.e_learn_category_name,
                              style: TextStyle(color: Colors.grey.shade400, fontSize: 10),
                              maxLines: 1, overflow: TextOverflow.ellipsis),
                        ],
                      ),
                    )),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // REELS — reels_data (Active only)
  // ReelsData: title, thumbnail, status, videoLow, videoHigh
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _reelsList(BuildContext context, List<emp.ReelsData> list) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:  const EdgeInsets.symmetric(horizontal: 16),
        physics:  const BouncingScrollPhysics(),
        itemCount: list.length,
        itemBuilder: (_, i) {
          final r = list[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.videoList),
            child: Container(
              width:  220,
              margin: const EdgeInsets.only(right: 14),
              decoration: BoxDecoration(
                  color: Colors.grey.shade900,
                  borderRadius: BorderRadius.circular(16)),
              child: Stack(children: [
                if (r.thumbnail.isNotEmpty)
                  ClipRRect(borderRadius: BorderRadius.circular(16),
                      child: Image.network(r.thumbnail,
                          width: 220, height: 180, fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const SizedBox())),
                Center(child: Icon(Icons.play_circle_fill,
                    size: 52, color: Colors.red.shade600)),
                Positioned(bottom: 0, left: 0, right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          borderRadius: const BorderRadius.only(
                              bottomLeft:  Radius.circular(16),
                              bottomRight: Radius.circular(16))),
                      child: Text(r.title,
                          style: const TextStyle(color: Colors.white,
                              fontWeight: FontWeight.bold, fontSize: 13)),
                    )),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // CHALLENGE — challenge_types_data
  // ChallenegeTypeData: title, description, challenge_image
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _challengeList(BuildContext context, List<emp.ChallenegeTypeData> list) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:  const EdgeInsets.symmetric(horizontal: 16),
        physics:  const BouncingScrollPhysics(),
        itemCount: list.length,
        itemBuilder: (_, i) {
          final c     = list[i];
          final color = _cardColors[i % _cardColors.length];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.challengeTypeList),
            child: Container(
              width:  270,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: _cardDecor(context),
              child: Row(children: [
                Container(
                  width: 52, height: 52,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: c.challenge_image.isNotEmpty
                      ? ClipRRect(borderRadius: BorderRadius.circular(12),
                      child: Image.network(c.challenge_image,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              Icon(Icons.code, color: color, size: 26)))
                      : Icon(Icons.code, color: color, size: 26),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment:  MainAxisAlignment.center,
                  children: [
                    Text(c.title, style: context.textTheme.labelLarge),
                    const SizedBox(height: 6),
                    Text(c.description,
                        style: context.textTheme.bodySmall,
                        maxLines: 4, overflow: TextOverflow.ellipsis),
                  ],
                )),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // AVAILABLE MENTOR — mentor_data (intern/employer) / new_mentor_data (mentor)
  // MentorData: name, mentorExperience, mentorEducation, averageRating,
  //             totalMenteesCount, mentorSkill, profileImage
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _mentorList(BuildContext context, List<emp.MentorData> list) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:  const EdgeInsets.symmetric(horizontal: 16),
        physics:  const BouncingScrollPhysics(),
        itemCount: list.length,
        itemBuilder: (_, i) {
          final m      = list[i];
          final name   = m.name ?? '';
          final rating = double.tryParse(m.averageRating ?? '0') ?? 0.0;
          return GestureDetector(
            onTap: () => context.push(
                '${AppRoutes.mentorDetail}?name=${Uri.encodeComponent(name)}'),
            child: Container(
              width:  270,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: _cardDecor(context),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  _avatar(context, m.profileImage ?? '', name, size: 52),
                  const SizedBox(width: 12),
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: context.textTheme.labelLarge,
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                      Row(children: [
                        const Icon(Icons.star, color: Colors.amber, size: 14),
                        Text(' $rating', style: context.textTheme.labelMedium),
                      ]),
                      Text(m.mentorSkill ?? '',
                          style: context.textTheme.bodySmall,
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  )),
                ]),
                const SizedBox(height: 10),
                Row(children: [
                  const Icon(Icons.work_outline, size: 13),
                  Text('  ${m.mentorExperience ?? ''} yr',
                      style: context.textTheme.bodySmall),
                  const SizedBox(width: 10),
                  const Icon(Icons.school_outlined, size: 13),
                  Expanded(child: Text('  ${m.mentorEducation ?? ''}',
                      style: context.textTheme.bodySmall,
                      overflow: TextOverflow.ellipsis)),
                ]),
                const Spacer(),
                Row(children: [
                  const Icon(Icons.people_outline, size: 13),
                  Text('  ${m.totalMenteesCount ?? '0'} Mentees',
                      style: context.textTheme.bodySmall),
                  const Spacer(),
                  _filledBtn('View Profile', () => context.push(
                      '${AppRoutes.mentorDetail}?name=${Uri.encodeComponent(name)}')),
                ]),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // MY MENTEES (mentor) — mentor_data (MenteesData)
  // MenteesData: name, designation, profileImage, averageRating, mentorSkill
  // ═══════════════════════════════════════════════════════════════════════════
  Widget _menteesList(BuildContext context, List<mentor.MenteesData> list) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:  const EdgeInsets.symmetric(horizontal: 16),
        physics:  const BouncingScrollPhysics(),
        itemCount: list.length,
        itemBuilder: (_, i) {
          final m    = list[i];
          final name = m.name ?? '';
          return Container(
            width:  200,
            margin: const EdgeInsets.only(right: 14),
            padding: const EdgeInsets.all(14),
            decoration: _cardDecor(context),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _avatar(context, m.profileImage ?? '', name, size: 52),
                const SizedBox(height: 8),
                Text(name, style: context.textTheme.labelLarge,
                    textAlign: TextAlign.center,
                    maxLines: 1, overflow: TextOverflow.ellipsis),
                Text(m.designation ?? '',
                    style: context.textTheme.bodySmall,
                    textAlign: TextAlign.center,
                    maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // QUIZ — quiz_data
  // QuizData: title, image
  // ═══════════════════════════════════════════════════════════════════════════
  static const _quizColors = [
    Color(0xFF37474F), Color(0xFF4A148C), Color(0xFF1B5E20), Color(0xFF880E4F),
  ];

  Widget _quizList(BuildContext context, List<emp.QuizData> list) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:  const EdgeInsets.symmetric(horizontal: 16),
        physics:  const BouncingScrollPhysics(),
        itemCount: list.length,
        itemBuilder: (_, i) {
          final q     = list[i];
          final color = _quizColors[i % _quizColors.length];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.quizList),
            child: Container(
              width:  200,
              margin: const EdgeInsets.only(right: 14),
              decoration: BoxDecoration(
                  color: color, borderRadius: BorderRadius.circular(16),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1),
                      blurRadius: 8, offset: const Offset(0, 2))]),
              child: Stack(children: [
                if (q.image.isNotEmpty)
                  ClipRRect(borderRadius: BorderRadius.circular(16),
                      child: Image.network(q.image,
                          width: 200, height: 150, fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const SizedBox())),
                Center(child: Icon(Icons.quiz, size: 52,
                    color: Colors.white.withOpacity(0.15))),
                Positioned(bottom: 0, left: 0, right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.3),
                          borderRadius: const BorderRadius.only(
                              bottomLeft:  Radius.circular(16),
                              bottomRight: Radius.circular(16))),
                      child: Text(q.title,
                          style: const TextStyle(color: Colors.white,
                              fontWeight: FontWeight.bold, fontSize: 13)),
                    )),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // SHARED HELPERS
  // ═══════════════════════════════════════════════════════════════════════════

  BoxDecoration _cardDecor(BuildContext context) => BoxDecoration(
    color:        context.colorScheme.surface,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.07),
        blurRadius: 10, offset: const Offset(0, 3))],
  );

  Widget _logoBox(Color color, String imageUrl, String fallbackText) {
    return Container(
      width: 42, height: 42,
      decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(8)),
      alignment: Alignment.center,
      child: imageUrl.isNotEmpty
          ? ClipRRect(borderRadius: BorderRadius.circular(8),
          child: Image.network(imageUrl, width: 42, height: 42,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Text(fallbackText.isNotEmpty ? fallbackText[0] : '?',
                      style: TextStyle(color: color,
                          fontWeight: FontWeight.bold, fontSize: 16))))
          : Text(fallbackText.isNotEmpty ? fallbackText[0] : '?',
          style: TextStyle(color: color,
              fontWeight: FontWeight.bold, fontSize: 16)),
    );
  }

  Widget _avatar(BuildContext context, String imageUrl, String name,
      {double size = 56, Color? color}) {
    final bg = color ?? context.colorScheme.primary;
    return ClipRRect(
      borderRadius: BorderRadius.circular(size / 4),
      child: imageUrl.isNotEmpty
          ? Image.network(imageUrl,
          width: size, height: size, fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _avatarFallback(context, name, size: size, color: bg))
          : _avatarFallback(context, name, size: size, color: bg),
    );
  }

  Widget _avatarFallback(BuildContext context, String name,
      {double size = 56, Color? color}) {
    final bg = color ?? context.colorScheme.primary;
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(
          color: bg.withOpacity(0.15),
          borderRadius: BorderRadius.circular(size / 4)),
      alignment: Alignment.center,
      child: Text(name.isNotEmpty ? name[0].toUpperCase() : '?',
          style: TextStyle(color: bg,
              fontSize: size * 0.35, fontWeight: FontWeight.bold)),
    );
  }

  Widget _chip(String label, Color bg, Color fg) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
    decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
    child: Text(label,
        style: TextStyle(color: fg, fontSize: 10, fontWeight: FontWeight.w600)),
  );

  Widget _gradChip(String type) {
    Color start, end;
    switch (type.toLowerCase()) {
      case 'fresher':
        start = const Color(0xFF2ECC71); end = const Color(0xFF26D0CE); break;
      case 'full time':
        start = const Color(0xFFE65100); end = const Color(0xFFFF8F00); break;
      default:
        start = const Color(0xFF1565C0); end = const Color(0xFF42A5F5);
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
          gradient:     LinearGradient(colors: [start, end]),
          borderRadius: BorderRadius.circular(20)),
      child: Text(type,
          style: const TextStyle(color: Colors.white,
              fontSize: 11, fontWeight: FontWeight.w600)),
    );
  }

  Widget _outlineBtn(String label, VoidCallback onTap) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      decoration: BoxDecoration(
        border:       Border.all(color: context.colorScheme.primary),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label,
          style: context.textTheme.labelMedium
              ?.copyWith(color: context.colorScheme.primary)),
    ),
  );

  Widget _filledBtn(String label, VoidCallback onTap) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      decoration: BoxDecoration(
          color:        context.colorScheme.primary,
          borderRadius: BorderRadius.circular(20)),
      child: Text(label,
          style: context.textTheme.labelMedium
              ?.copyWith(color: context.colorScheme.onPrimary)),
    ),
  );
}

// ── Helper data classes ────────────────────────────────────────────────────────
class _FieldStatic {
  final String label, emoji;
  final Color  bg;
  const _FieldStatic(this.label, this.emoji, this.bg);
}