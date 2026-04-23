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
//   final String name, qualification, skills;
//   const _Candidate(this.name, this.qualification, this.skills);
// }
//
// // Got Jobs section (intern + mentor)
// class _GotJob {
//   final String name, qualification, salary, photoAsset;
//   const _GotJob(this.name, this.qualification, this.salary, this.photoAsset);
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
// // ═══════════════════════════════════════════════════════════════════════════════
//
// class InternHomeScreen extends StatefulWidget {
//   const InternHomeScreen({super.key});
//
//   @override
//   State<InternHomeScreen> createState() => _InternHomeScreenState();
// }
//
// class _InternHomeScreenState extends State<InternHomeScreen>
//     with SingleTickerProviderStateMixin {
//   // Speed dial (employer only)
//   bool _speedDialOpen = false;
//   late final AnimationController _dialCtrl;
//   late final Animation<double> _dialAnim;
//
//   // ── Role resolved once per build ──────────────────────────────────────────
//   // Mentor == Intern. Only employer is different.
//   AppUserRole get _role    => RoleUtils.fromString(AppPrefs.instance.appRole);
//   bool get _isEmployer     => _role == AppUserRole.employer;
//
//   // ── Static data shared across all roles ───────────────────────────────────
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
//   // Intern + Mentor section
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
//   // Employer section
//   static const _candidates = [
//     _Candidate('Amruta Vilas Kajale',
//         'MBA in Human Resource Management HRM',
//         'Communication skill, problem solving'),
//     _Candidate('Rahul Sharma',
//         'AUTO Creative Designer',
//         'Creativity, Figma, Adobe XD'),
//     _Candidate('Priya Verma',
//         'B.Tech Computer Science',
//         'Flutter, Dart, Firebase'),
//   ];
//
//   // Got Jobs section (intern + mentor) — people who found jobs via upXgen
//   static const _gotJobs = [
//     _GotJob('Bhavesh Bhavsar',
//         'MBA in Information Technology IT (Management specialization)',
//         '₹8,000 – 12,000 / month',
//         ''),
//     _GotJob('Rahul Patil',
//         'B.Tech Computer Science Engineering',
//         '₹8,000 – 12,000 / month',
//         ''),
//     _GotJob('Aditi Govardhane',
//         'BCA in Information Technology IT',
//         '₹10,000 – 15,000 / month',
//         ''),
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
//   // ── Lifecycle ────────────────────────────────────────────────────────────────
//
//   @override
//   void initState() {
//     super.initState();
//     _dialCtrl = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 220),
//     );
//     _dialAnim = CurvedAnimation(parent: _dialCtrl, curve: Curves.easeOut);
//
//     // First-login role-confirm dialog (mirrors Kotlin generate_profile_check)
//     WidgetsBinding.instance.addPostFrameCallback((_) => _checkFirstLogin());
//   }
//
//   @override
//   void dispose() {
//     _dialCtrl.dispose();
//     super.dispose();
//   }
//
//   void _toggleDial() {
//     setState(() => _speedDialOpen = !_speedDialOpen);
//     _speedDialOpen ? _dialCtrl.forward() : _dialCtrl.reverse();
//   }
//
//   // ── First-login check ────────────────────────────────────────────────────────
//
//   void _checkFirstLogin() {
//     final prefs = AppPrefs.instance;
//     if (prefs.isLoggedIn && prefs.generateProfileCheck.isEmpty) {
//       showDialog(
//         context: context,
//         barrierDismissible: false,
//         builder: (_) => RoleConfirmDialog(
//           currentRole: _role,
//           onConfirmed: (confirmedRole) {
//             // Save confirmed role string (exact Kotlin values)
//             AppPrefs.instance.appRole = confirmedRole == AppUserRole.employer
//                 ? RoleUtils.ROLE_EMPLOYER
//                 : confirmedRole == AppUserRole.mentor
//                 ? RoleUtils.ROLE_MENTOR
//                 : RoleUtils.ROLE_INTERN;
//             AppPrefs.instance.generateProfileCheck = 'done';
//             // Navigate to correct shell
//             context.go(RoleUtils.homeRouteFor(confirmedRole));
//           },
//         ),
//       );
//     }
//   }
//
//   // ── View All routing ─────────────────────────────────────────────────────────
//
//   void _onViewAll(BuildContext context, String section) {
//     switch (section) {
//       case 'Available Opportunities': context.push(AppRoutes.opportunities);    break;
//       case 'Got Jobs':                context.push(AppRoutes.opportunities);    break;
//       case 'Available Candidate':     context.push(AppRoutes.opportunities);    break;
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
//   // ── BUILD ────────────────────────────────────────────────────────────────────
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Column(
//           children: [
//             _buildAppBar(context),
//
//             // Search bar — employer only
//             if (_isEmployer) _buildSearchBar(context),
//
//             Expanded(
//               child: ColoredBox(
//                 color: context.colorScheme.background,
//                 child: SingleChildScrollView(
//                   physics: const BouncingScrollPhysics(),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const SizedBox(height: 20),
//
//                       // ── Choose Your Field (all roles) ──────────────────────
//                       _header(context, 'Choose Your Field', null),
//                       const SizedBox(height: 12),
//                       _fieldsGrid(context),
//                       const SizedBox(height: 24),
//
//                       // ── Available Opportunities (intern + mentor) ──────────
//                       if (!_isEmployer) ...[
//                         _header(context, 'Available Opportunities', 'View All'),
//                         const SizedBox(height: 12),
//                         _opportunitiesList(context),
//                         const SizedBox(height: 24),
//                       ],
//
//                       // ── Available Candidate (employer only) ────────────────
//                       if (_isEmployer) ...[
//                         _header(context, 'Available Candidate', 'View All'),
//                         const SizedBox(height: 12),
//                         _candidateList(context),
//                         const SizedBox(height: 24),
//                       ],
//
//                       // ── Got Jobs (intern + mentor only) ───────────────────
//                       if (!_isEmployer) ...[
//                         _header(context, 'Got Jobs', 'View All'),
//                         const SizedBox(height: 12),
//                         _gotJobsList(context),
//                         const SizedBox(height: 24),
//                       ],
//
//                       // ── Competitions (all roles) ───────────────────────────
//                       _header(context, 'Competitions', 'View All'),
//                       const SizedBox(height: 12),
//                       _competitionsList(context),
//                       const SizedBox(height: 24),
//
//                       // ── Community (all roles) ──────────────────────────────
//                       _header(context, 'Community', 'View All'),
//                       const SizedBox(height: 12),
//                       _communityList(context),
//                       const SizedBox(height: 24),
//
//                       // ── E Learn Era Shorts (all roles) ────────────────────
//                       _header(context, 'E Learn Era Shorts', 'View All'),
//                       const SizedBox(height: 12),
//                       _shortsList(context),
//                       const SizedBox(height: 24),
//
//                       // ── Challenge (all roles) ─────────────────────────────
//                       _header(context, 'Challenge', 'View All'),
//                       const SizedBox(height: 12),
//                       _challengesList(context),
//                       const SizedBox(height: 24),
//
//                       // ── Available Mentor (all roles) ─────────────────────
//                       _header(context, 'Available Mentor', 'View All'),
//                       const SizedBox(height: 12),
//                       _mentorsList(context),
//                       const SizedBox(height: 24),
//
//                       // ── Quiz (all roles) ──────────────────────────────────
//                       _header(context, 'Quiz', 'View All'),
//                       const SizedBox(height: 12),
//                       _quizList(context),
//                       const SizedBox(height: 24),
//
//                       // ── Testimonial (all roles) ───────────────────────────
//                       _header(context, 'Testimonial', 'View All'),
//                       const SizedBox(height: 12),
//                       _testimonialList(context),
//                       const SizedBox(height: 32),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//
//         // ── Speed dial tap-away (employer only) ──────────────────────────────
//         if (_isEmployer && _speedDialOpen)
//           GestureDetector(
//             onTap: _toggleDial,
//             child: Container(color: Colors.transparent),
//           ),
//
//         // ── Speed dial buttons (employer only) ───────────────────────────────
//         if (_isEmployer)
//           Positioned(
//             right: 12,
//             bottom: 80,
//             child: FadeTransition(
//               opacity: _dialAnim,
//               child: ScaleTransition(
//                 scale: _dialAnim,
//                 alignment: Alignment.bottomRight,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.end,
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     _speedDialItem(context,
//                         icon: Icons.people,
//                         label: 'Network',
//                         onTap: () {
//                           _toggleDial();
//                           context.go(AppRoutes.internNetwork);
//                         }),
//                     const SizedBox(height: 12),
//                     _speedDialItem(context,
//                         icon: Icons.chat_bubble_outline,
//                         label: 'Chat',
//                         onTap: () {
//                           _toggleDial();
//                           context.push(AppRoutes.chatList);
//                         }),
//                   ],
//                 ),
//               ),
//             ),
//           ),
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
//           bottomLeft: Radius.circular(24),
//           bottomRight: Radius.circular(24),
//         ),
//         boxShadow: const [
//           BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 3)),
//         ],
//       ),
//       padding: EdgeInsets.only(
//         top: MediaQuery.of(context).padding.top + 12,
//         bottom: 16,
//         left: 16,
//         right: 16,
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
//                         color: Colors.orange,
//                         borderRadius: BorderRadius.circular(10)),
//                     child: const Text('3',
//                         style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 10,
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
//             padding:
//             const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
//             decoration: BoxDecoration(
//                 color: Colors.orange,
//                 borderRadius: BorderRadius.circular(10)),
//             child: Text('$count',
//                 style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 10,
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
//             color: context.colorScheme.surface,
//             borderRadius: BorderRadius.circular(28),
//             boxShadow: [
//               BoxShadow(
//                   color: Colors.black.withOpacity(0.07),
//                   blurRadius: 8,
//                   offset: const Offset(0, 2)),
//             ],
//           ),
//           child: Row(
//             children: [
//               const SizedBox(width: 14),
//               Icon(Icons.search,
//                   color: context.colorScheme.primary, size: 22),
//               const SizedBox(width: 10),
//               Expanded(
//                 child: TextField(
//                   decoration: InputDecoration(
//                     hintText: _isEmployer
//                         ? 'Search candidates, roles...'
//                         : 'Search...',
//                     hintStyle: context.textTheme.bodyMedium?.copyWith(
//                         color: context.colorScheme.onBackground
//                             .withOpacity(0.4)),
//                     border: InputBorder.none,
//                     isDense: true,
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
//               color: context.colorScheme.primary,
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
//   // FIELDS GRID (all roles, tappable → OpportunitiesScreen)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _fieldsGrid(BuildContext context) {
//     final rows = [_fields.sublist(0, 3), _fields.sublist(3)];
//     return SizedBox(
//       height: 272,
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         physics: const BouncingScrollPhysics(),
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
//                       width: 120, height: 125,
//                       margin: const EdgeInsets.only(right: 12),
//                       decoration: BoxDecoration(
//                         color: f.bg,
//                         borderRadius: BorderRadius.circular(18),
//                         boxShadow: [
//                           BoxShadow(
//                               color: Colors.black.withOpacity(0.06),
//                               blurRadius: 6,
//                               offset: const Offset(0, 2)),
//                         ],
//                       ),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           // 3D image with emoji fallback
//                           Image.asset(
//                             f.asset,
//                             width: 70,
//                             height: 70,
//                             fit: BoxFit.contain,
//                             errorBuilder: (_, __, ___) => Text(
//                               f.emoji,
//                               style: const TextStyle(fontSize: 40),
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Text(f.title,
//                               textAlign: TextAlign.center,
//                               style: const TextStyle(
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.w600,
//                                   color: Colors.black87)),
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
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         physics: const BouncingScrollPhysics(),
//         itemCount: _opportunities.length,
//         itemBuilder: (_, i) {
//           final o = _opportunities[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.opportunities),
//             child: Container(
//               width: 270,
//               margin: const EdgeInsets.only(right: 14),
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color: context.colorScheme.surface,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color: Colors.black.withOpacity(0.08),
//                       blurRadius: 10,
//                       offset: const Offset(0, 3)),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // ── Header: logo + title + bookmark ─────────────────────
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Company logo
//                       Container(
//                         width: 42, height: 42,
//                         decoration: BoxDecoration(
//                           color: o.color.withOpacity(0.12),
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         alignment: Alignment.center,
//                         child: Text(o.company[0],
//                             style: TextStyle(
//                                 color: o.color,
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 16)),
//                       ),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(o.role,
//                                 style: context.textTheme.labelLarge,
//                                 maxLines: 1,
//                                 overflow: TextOverflow.ellipsis),
//                             Text(o.company,
//                                 style: context.textTheme.bodySmall,
//                                 maxLines: 1,
//                                 overflow: TextOverflow.ellipsis),
//                           ],
//                         ),
//                       ),
//                       Image.asset(AppAssets.bookmark,
//                           width: 18, height: 18,
//                           color: Colors.grey.shade400,
//                           errorBuilder: (_, __, ___) => Icon(
//                               Icons.bookmark_border,
//                               size: 18,
//                               color: Colors.grey.shade400)),
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//                   // ── Description ──────────────────────────────────────────
//                   Text(o.desc,
//                       style: context.textTheme.bodySmall,
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis),
//                   const Spacer(),
//                   // ── Mode chip + type pill + date ─────────────────────────
//                   Row(
//                     children: [
//                       _chip(context, o.mode,
//                           context.colorScheme.surfaceVariant,
//                           context.colorScheme.onBackground),
//                       const SizedBox(width: 6),
//                       _typeChip(o.type),
//                       const Spacer(),
//                       Image.asset(AppAssets.history,
//                           width: 12, height: 12,
//                           color: context.colorScheme.onBackground.withOpacity(0.5),
//                           errorBuilder: (_, __, ___) => Icon(
//                               Icons.calendar_today_outlined,
//                               size: 11,
//                               color: context.colorScheme.onBackground.withOpacity(0.5))),
//                       const SizedBox(width: 3),
//                       Text(o.date, style: context.textTheme.bodySmall),
//                     ],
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
//   // GOT JOBS (intern + mentor) — people who found jobs via upXgen
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _gotJobsList(BuildContext context) {
//     return SizedBox(
//       height: 160,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         physics: const BouncingScrollPhysics(),
//         itemCount: _gotJobs.length,
//         itemBuilder: (_, i) {
//           final g = _gotJobs[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.opportunities),
//             child: Container(
//               width: 260,
//               margin: const EdgeInsets.only(right: 14),
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color: context.colorScheme.surface,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color: Colors.black.withOpacity(0.07),
//                       blurRadius: 10,
//                       offset: const Offset(0, 3)),
//                 ],
//               ),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Person photo / avatar
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(10),
//                     child: g.photoAsset.isNotEmpty
//                         ? Image.asset(g.photoAsset,
//                         width: 56, height: 56, fit: BoxFit.cover)
//                         : Container(
//                       width: 56, height: 56,
//                       decoration: BoxDecoration(
//                         color: context.colorScheme.primary.withOpacity(0.12),
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Center(
//                         child: Text(g.name[0],
//                             style: TextStyle(
//                                 fontSize: 22,
//                                 fontWeight: FontWeight.bold,
//                                 color: context.colorScheme.primary)),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(g.name,
//                             style: context.textTheme.labelLarge,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis),
//                         const SizedBox(height: 4),
//                         Text(g.qualification,
//                             style: context.textTheme.bodySmall,
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis),
//                         const Spacer(),
//                         // Salary pill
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
//   // ── Type pill (Intern = blue gradient, Fresher = green) ──────────────────
//   Widget _typeChip(String type) {
//     Color start;
//     Color end;
//     switch (type.toLowerCase()) {
//       case 'fresher':
//         start = const Color(0xFF2ECC71);
//         end   = const Color(0xFF26D0CE);
//         break;
//       case 'full time':
//         start = const Color(0xFFE65100);
//         end   = const Color(0xFFFF8F00);
//         break;
//       default: // intern
//         start = const Color(0xFF1565C0);
//         end   = const Color(0xFF42A5F5);
//     }
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(colors: [start, end]),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Text(type,
//           style: const TextStyle(
//               color: Colors.white,
//               fontSize: 11,
//               fontWeight: FontWeight.w600)),
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════════════════════
//   // AVAILABLE CANDIDATE (employer only)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _candidateList(BuildContext context) {
//     return SizedBox(
//       height: 130,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         physics: const BouncingScrollPhysics(),
//         itemCount: _candidates.length,
//         itemBuilder: (_, i) {
//           final c = _candidates[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.opportunities),
//             child: Container(
//               width: 280,
//               margin: const EdgeInsets.only(right: 14),
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color: context.colorScheme.surface,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color: Colors.black.withOpacity(0.07),
//                       blurRadius: 10,
//                       offset: const Offset(0, 3)),
//                 ],
//               ),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Container(
//                     width: 52, height: 52,
//                     decoration: BoxDecoration(
//                       color: context.colorScheme.primary.withOpacity(0.12),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     alignment: Alignment.center,
//                     child: Text(c.name[0],
//                         style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                             color: context.colorScheme.primary)),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(c.qualification,
//                             style: context.textTheme.labelLarge,
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis),
//                         const SizedBox(height: 4),
//                         Text(c.name,
//                             style: context.textTheme.bodySmall),
//                         const SizedBox(height: 4),
//                         Row(children: [
//                           Icon(Icons.lightbulb_outline,
//                               size: 12,
//                               color: context.colorScheme.onBackground
//                                   .withOpacity(0.5)),
//                           const SizedBox(width: 4),
//                           Expanded(
//                             child: Text(c.skills,
//                                 style: context.textTheme.bodySmall,
//                                 maxLines: 1,
//                                 overflow: TextOverflow.ellipsis),
//                           ),
//                         ]),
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
//   // COMPETITIONS (all roles)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _competitionsList(BuildContext context) {
//     return SizedBox(
//       height: 160,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         physics: const BouncingScrollPhysics(),
//         itemCount: _competitions.length,
//         itemBuilder: (_, i) {
//           final c = _competitions[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.competitions),
//             child: Container(
//               width: 220,
//               margin: const EdgeInsets.only(right: 14),
//               decoration: BoxDecoration(
//                 color: c.bg,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 8,
//                       offset: const Offset(0, 3)),
//                 ],
//               ),
//               child: Stack(
//                 children: [
//                   Center(
//                       child: Text(c.icon,
//                           style: const TextStyle(fontSize: 52))),
//                   Positioned(
//                     bottom: 0, left: 0, right: 0,
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 12, vertical: 10),
//                       decoration: BoxDecoration(
//                         color: Colors.black.withOpacity(0.35),
//                         borderRadius: const BorderRadius.only(
//                             bottomLeft: Radius.circular(16),
//                             bottomRight: Radius.circular(16)),
//                       ),
//                       child: Text(c.title,
//                           style: const TextStyle(
//                               color: Colors.white,
//                               fontWeight: FontWeight.bold,
//                               fontSize: 14)),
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
//   // COMMUNITY (all roles)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _communityList(BuildContext context) {
//     return SizedBox(
//       height: 140,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         physics: const BouncingScrollPhysics(),
//         itemCount: _communities.length,
//         itemBuilder: (_, i) {
//           final c = _communities[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.communityList),
//             child: Container(
//               width: 270,
//               margin: const EdgeInsets.only(right: 14),
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color: context.colorScheme.surface,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color: Colors.black.withOpacity(0.07),
//                       blurRadius: 8,
//                       offset: const Offset(0, 2)),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(children: [
//                     CircleAvatar(
//                       radius: 20,
//                       backgroundColor: c.color.withOpacity(0.15),
//                       child: Text(c.name[0],
//                           style: TextStyle(
//                               color: c.color,
//                               fontWeight: FontWeight.bold)),
//                     ),
//                     const SizedBox(width: 10),
//                     Expanded(
//                       child: Text(c.name,
//                           style: context.textTheme.labelLarge,
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis),
//                     ),
//                   ]),
//                   const SizedBox(height: 6),
//                   Text(c.desc,
//                       style: context.textTheme.bodySmall,
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis),
//                   const Spacer(),
//                   Row(children: [
//                     Icon(Icons.person_outline,
//                         size: 13,
//                         color: context.colorScheme.onBackground
//                             .withOpacity(0.5)),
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
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         physics: const BouncingScrollPhysics(),
//         itemCount: _shorts.length,
//         itemBuilder: (_, i) {
//           final s = _shorts[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.videoList),
//             child: Container(
//               width: 220,
//               margin: const EdgeInsets.only(right: 14),
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade900,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color: Colors.black.withOpacity(0.15),
//                       blurRadius: 8,
//                       offset: const Offset(0, 3)),
//                 ],
//               ),
//               child: Stack(
//                 children: [
//                   Center(
//                       child: Icon(Icons.play_circle_fill,
//                           size: 52, color: Colors.red.shade600)),
//                   Positioned(
//                     bottom: 0, left: 0, right: 0,
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 12, vertical: 8),
//                       decoration: BoxDecoration(
//                         color: Colors.black.withOpacity(0.5),
//                         borderRadius: const BorderRadius.only(
//                             bottomLeft: Radius.circular(16),
//                             bottomRight: Radius.circular(16)),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(s.title,
//                               style: const TextStyle(
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 13)),
//                           Text(s.sub,
//                               style: TextStyle(
//                                   color: Colors.grey.shade400,
//                                   fontSize: 10),
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis),
//                         ],
//                       ),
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
//   // CHALLENGES (all roles)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _challengesList(BuildContext context) {
//     return SizedBox(
//       height: 150,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         physics: const BouncingScrollPhysics(),
//         itemCount: _challenges.length,
//         itemBuilder: (_, i) {
//           final c = _challenges[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.challengeTypeList),
//             child: Container(
//               width: 270,
//               margin: const EdgeInsets.only(right: 14),
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color: context.colorScheme.surface,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color: Colors.black.withOpacity(0.07),
//                       blurRadius: 8,
//                       offset: const Offset(0, 2)),
//                 ],
//               ),
//               child: Row(
//                 children: [
//                   Container(
//                     width: 52, height: 52,
//                     decoration: BoxDecoration(
//                       color: c.color.withOpacity(0.12),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Icon(Icons.code, color: c.color, size: 26),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text(c.title,
//                             style: context.textTheme.labelLarge),
//                         const SizedBox(height: 6),
//                         Text(c.desc,
//                             style: context.textTheme.bodySmall,
//                             maxLines: 4,
//                             overflow: TextOverflow.ellipsis),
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
//   // AVAILABLE MENTOR (intern + employer)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _mentorsList(BuildContext context) {
//     return SizedBox(
//       height: 200,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         physics: const BouncingScrollPhysics(),
//         itemCount: _mentors.length,
//         itemBuilder: (_, i) {
//           final m = _mentors[i];
//           return GestureDetector(
//             onTap: () => context.push(
//               Uri(path: AppRoutes.mentorDetail,
//                   queryParameters: {'name': m.name}).toString(),
//             ),
//             child: Container(
//               width: 270,
//               margin: const EdgeInsets.only(right: 14),
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color: context.colorScheme.surface,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color: Colors.black.withOpacity(0.07),
//                       blurRadius: 10,
//                       offset: const Offset(0, 3)),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(children: [
//                     CircleAvatar(
//                       radius: 26,
//                       backgroundColor:
//                       context.colorScheme.surfaceVariant,
//                       child: Text(m.name[0],
//                           style: TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                               color: context.colorScheme.onBackground
//                                   .withOpacity(0.5))),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(m.name,
//                               style: context.textTheme.labelLarge,
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis),
//                           Row(children: [
//                             const Icon(Icons.star,
//                                 color: Colors.amber, size: 14),
//                             Text(' ${m.rating}',
//                                 style: context.textTheme.labelMedium),
//                           ]),
//                           Text(m.field,
//                               style: context.textTheme.bodySmall),
//                         ],
//                       ),
//                     ),
//                   ]),
//                   const SizedBox(height: 10),
//                   Row(children: [
//                     Icon(Icons.work_outline,
//                         size: 13,
//                         color: context.colorScheme.onBackground
//                             .withOpacity(0.5)),
//                     Text('  ${m.exp} year',
//                         style: context.textTheme.bodySmall),
//                     const SizedBox(width: 10),
//                     Icon(Icons.school_outlined,
//                         size: 13,
//                         color: context.colorScheme.onBackground
//                             .withOpacity(0.5)),
//                     Expanded(
//                       child: Text('  ${m.edu}',
//                           style: context.textTheme.bodySmall,
//                           overflow: TextOverflow.ellipsis),
//                     ),
//                   ]),
//                   const Spacer(),
//                   Row(children: [
//                     Icon(Icons.people_outline,
//                         size: 13,
//                         color: context.colorScheme.onBackground
//                             .withOpacity(0.5)),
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
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         physics: const BouncingScrollPhysics(),
//         itemCount: _quizzes.length,
//         itemBuilder: (_, i) {
//           final q = _quizzes[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.quizList),
//             child: Container(
//               width: 200,
//               margin: const EdgeInsets.only(right: 14),
//               decoration: BoxDecoration(
//                 color: q.bg,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color: Colors.black.withOpacity(0.1),
//                       blurRadius: 8,
//                       offset: const Offset(0, 2)),
//                 ],
//               ),
//               child: Stack(
//                 children: [
//                   Center(
//                       child: Icon(Icons.quiz,
//                           size: 52,
//                           color: Colors.white.withOpacity(0.15))),
//                   Positioned(
//                     bottom: 0, left: 0, right: 0,
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 12, vertical: 10),
//                       decoration: BoxDecoration(
//                         color: Colors.black.withOpacity(0.3),
//                         borderRadius: const BorderRadius.only(
//                             bottomLeft: Radius.circular(16),
//                             bottomRight: Radius.circular(16)),
//                       ),
//                       child: Text(q.title,
//                           style: const TextStyle(
//                               color: Colors.white,
//                               fontWeight: FontWeight.bold,
//                               fontSize: 13)),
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
//   // TESTIMONIALS (all roles)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _testimonialList(BuildContext context) {
//     return SizedBox(
//       height: 160,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         physics: const BouncingScrollPhysics(),
//         itemCount: _testimonials.length,
//         itemBuilder: (_, i) {
//           final t = _testimonials[i];
//           return GestureDetector(
//             onTap: () => context.push(AppRoutes.testimonialList),
//             child: Container(
//               width: 280,
//               margin: const EdgeInsets.only(right: 14),
//               padding: const EdgeInsets.all(14),
//               decoration: BoxDecoration(
//                 color: context.colorScheme.surface,
//                 borderRadius: BorderRadius.circular(16),
//                 boxShadow: [
//                   BoxShadow(
//                       color: Colors.black.withOpacity(0.07),
//                       blurRadius: 8,
//                       offset: const Offset(0, 2)),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(children: [
//                     CircleAvatar(
//                       radius: 20,
//                       backgroundColor:
//                       context.colorScheme.primary.withOpacity(0.15),
//                       child: Text(t.initial,
//                           style: TextStyle(
//                               color: context.colorScheme.primary,
//                               fontWeight: FontWeight.bold)),
//                     ),
//                     const SizedBox(width: 10),
//                     Expanded(
//                         child: Text(t.name,
//                             style: context.textTheme.labelLarge)),
//                     const Icon(Icons.format_quote,
//                         color: Colors.amber, size: 20),
//                   ]),
//                   const SizedBox(height: 8),
//                   Expanded(
//                     child: Text(t.text,
//                         style: context.textTheme.bodySmall,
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
//   // SPEED DIAL (employer only)
//   // ═══════════════════════════════════════════════════════════════════════════
//
//   Widget _speedDialItem(BuildContext context,
//       {required IconData icon,
//         required String label,
//         required VoidCallback onTap}) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//         decoration: BoxDecoration(
//           color: context.colorScheme.surface,
//           borderRadius: BorderRadius.circular(28),
//           boxShadow: [
//             BoxShadow(
//                 color: Colors.black.withOpacity(0.15),
//                 blurRadius: 10,
//                 offset: const Offset(0, 4)),
//           ],
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(icon, color: context.colorScheme.primary, size: 22),
//             const SizedBox(width: 10),
//             Text(label, style: context.textTheme.labelLarge),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // ═══════════════════════════════════════════════════════════════════════════
//   // HELPERS
//   // ═══════════════════════════════════════════════════════════════════════════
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
//   Widget _outlineBtn(
//       BuildContext context, String label, VoidCallback onTap) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
//         decoration: BoxDecoration(
//           border: Border.all(color: context.colorScheme.primary),
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: Text(label,
//             style: context.textTheme.labelMedium
//                 ?.copyWith(color: context.colorScheme.primary)),
//       ),
//     );
//   }
//
//   Widget _filledBtn(
//       BuildContext context, String label, VoidCallback onTap) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
//         decoration: BoxDecoration(
//           color: context.colorScheme.primary,
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: Text(label,
//             style: context.textTheme.labelMedium
//                 ?.copyWith(color: context.colorScheme.onPrimary)),
//       ),
//     );
//   }
// }
//
//


///NEW
///

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/core/utils/role_utils.dart';
import 'package:upxgen/features/home/presentation/screens/role_confirm_dialog.dart';
import 'package:upxgen/widgets/AppShell/appshell.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// LOCAL DATA MODELS
// ═══════════════════════════════════════════════════════════════════════════════

class _Field {
  final String title, emoji, asset;
  final Color bg;
  const _Field(this.title, this.emoji, this.asset, this.bg);
}

class _Opportunity {
  final String company, role, desc, type, mode, date;
  final Color color;
  const _Opportunity(this.company, this.role, this.desc, this.type, this.mode,
      this.date, this.color);
}

class _Candidate {
  final String name, qualification;
  final List<String> skills;
  const _Candidate(this.name, this.qualification, this.skills);
}

class _GotJob {
  final String name, qualification, salary, photoAsset;
  const _GotJob(this.name, this.qualification, this.salary, this.photoAsset);
}

class _JobPost {
  final String title, salary, location, mode, type;
  final Color color;
  const _JobPost(this.title, this.salary, this.location, this.mode, this.type,
      this.color);
}

class _Competition {
  final String title, icon;
  final Color bg;
  const _Competition(this.title, this.icon, this.bg);
}

class _Community {
  final String name, desc;
  final int members;
  final Color color;
  const _Community(this.name, this.desc, this.members, this.color);
}

class _Short {
  final String title, sub;
  const _Short(this.title, this.sub);
}

class _Challenge {
  final String title, desc;
  final Color color;
  const _Challenge(this.title, this.desc, this.color);
}

class _Mentor {
  final String name, field, edu;
  final double rating;
  final int exp, mentees;
  const _Mentor(this.name, this.rating, this.field, this.exp, this.edu,
      this.mentees);
}

class _Quiz {
  final String title;
  final Color bg;
  const _Quiz(this.title, this.bg);
}

class _Testimonial {
  final String name, text, initial;
  const _Testimonial(this.name, this.text, this.initial);
}

// ═══════════════════════════════════════════════════════════════════════════════
// UNIFIED HOME SCREEN
// Handles all 3 roles: intern (roleId "3"), employer (roleId "2"),
// mentor (roleId "4") — mirrors Kotlin's 3 home fragments in one widget.
// ═══════════════════════════════════════════════════════════════════════════════

class InternHomeScreen extends StatefulWidget {
  const InternHomeScreen({super.key});

  @override
  State<InternHomeScreen> createState() => _InternHomeScreenState();
}

class _InternHomeScreenState extends State<InternHomeScreen> {

  // ── Role — matches Kotlin AppRole values + roleId fallback ────────────────
  String get _roleId    => AppPrefs.instance.roleId;
  String get _appRole   => AppPrefs.instance.appRole;

  bool get _isEmployer {
    if (_appRole == 'Hire Top Talent') return true;
    if (_roleId  == '2')               return true;
    if (_appRole.toLowerCase() == 'employer') return true;
    return false;
  }

  bool get _isMentor {
    if (_appRole == 'Mentor')          return true;
    if (_roleId  == '4')               return true;
    if (_appRole.toLowerCase() == 'mentor') return true;
    return false;
  }

  bool get _isIntern => !_isEmployer && !_isMentor;

  // ── Static data ────────────────────────────────────────────────────────────

  static const _fields = [
    _Field('Engineering',   '⚙️', 'assets/engineering_3d.png',  Color(0xFFFFF3E0)),
    _Field('AI/ML',         '🧠', 'assets/ai_ml_3d.png',        Color(0xFFEDE7F6)),
    _Field('Management',    '💼', 'assets/management_3d.png',   Color(0xFFFFF8E1)),
    _Field('Computer / IT', '💻', 'assets/computer_it_3d.png',  Color(0xFFE8EAF6)),
    _Field('Science',       '⚛️', 'assets/science_3d.png',      Color(0xFFE8F5E9)),
    _Field('Finance',       '💰', 'assets/finance_3d.png',      Color(0xFFFFF9C4)),
  ];

  static const _opportunities = [
    _Opportunity('Sidhman', 'Frontend Developer – Ang...',
        "We are looking for UI experts to create 'Gov-template free' m...",
        'Intern', 'Remote', '31-01-2026', Color(0xFF1565C0)),
    _Opportunity('UpX', 'Flutter Developer',
        'We need a creative Flutter developer for cross-platform apps...',
        'Fresher', 'Onsite', '28-02-2026', Color(0xFF2E7D32)),
    _Opportunity('TechCorp', 'Backend Engineer',
        'Join our backend team to build scalable APIs and microservices...',
        'Full Time', 'Remote', '15-03-2026', Color(0xFFE65100)),
  ];

  static const _candidates = [
    _Candidate('Pavan Bhika Bawaskar', 'MBA in Finance',
        ['MS Excel,Word & PowerPoint', 'Computer Handling Lead Gen...']),
    _Candidate('Rahul Sharma', 'AUTO Creative Designer',
        ['Creativity, Figma', 'Adobe XD, Branding']),
    _Candidate('Priya Verma', 'B.Tech Computer Science',
        ['Flutter, Dart', 'Firebase, REST APIs']),
  ];

  static const _jobPosts = [
    _JobPost('React Native Developer', '₹8,000 – 12,000 / month',
        '2nd floor, Adgaonkar plaza, Trambak...', 'Onsite', 'Intern',
        Color(0xFFD32F2F)),
    _JobPost('Flutter Developer', '₹10,000 – 15,000 / month',
        'Remote, Maharashtra', 'Remote', 'Fresher', Color(0xFF1565C0)),
    _JobPost('Backend Engineer', '₹12,000 – 18,000 / month',
        'Pune, Maharashtra', 'Onsite', 'Full Time', Color(0xFF2E7D32)),
  ];

  static const _gotJobs = [
    _GotJob('Bhavesh Bhavsar',
        'MBA in Information Technology IT (Management specialization)',
        '₹8,000 – 12,000 / month', ''),
    _GotJob('Rahul Patil', 'B.Tech Computer Science Engineering',
        '₹8,000 – 12,000 / month', ''),
    _GotJob('Aditi Govardhane', 'BCA in Information Technology IT',
        '₹10,000 – 15,000 / month', ''),
  ];

  static const _competitions = [
    _Competition('HackaThon',     '🏆', Color(0xFF1565C0)),
    _Competition('CAD WAR',       '🖥️', Color(0xFF6A1B9A)),
    _Competition('Design Battle', '🎨', Color(0xFF2E7D32)),
  ];

  static const _communities = [
    _Community('Engineering Community',
        'A space for all engineers: share concepts, clear doubts...', 9,
        Color(0xFF1565C0)),
    _Community('CS Community',
        'Connect with CS students and professionals worldwide...', 3,
        Color(0xFF6A1B9A)),
    _Community('AI/ML Hub',
        'Explore, learn, and grow in artificial intelligence...', 12,
        Color(0xFF00695C)),
  ];

  static const _shorts = [
    _Short('Machine Vision',    'Leveraging Industry 4.0 Applications'),
    _Short('Assembly Language', 'Leveraging Industry 4.0 (IOT & ML)'),
    _Short('Deep Learning 101', 'A beginner guide to neural networks'),
  ];

  static const _challenges = [
    _Challenge('IT / Software / Coding',
        'This challenge is designed for students, freshers, and professionals '
            'who want to test, improve, and showcase their coding and software development skills...',
        Color(0xFF1565C0)),
    _Challenge('Electrical Engineering',
        'Test your knowledge in circuits, power systems, and electronics...',
        Color(0xFFF57F17)),
    _Challenge('Data Science',
        'Prove your analytical skills with real-world data problems...',
        Color(0xFF2E7D32)),
  ];

  static const _mentors = [
    _Mentor('Pradipkumar Rane', 5.0, 'Closures',    23, 'B.E. Mechanical', 27),
    _Mentor('Rahul Sharma',     4.5, 'Engineering', 22, 'M.Tech',          18),
    _Mentor('Priya Verma',      4.8, 'AI/ML',       10, 'PhD',             32),
  ];

  static const _quizzes = [
    _Quiz('Quiz Demo 5',    Color(0xFF37474F)),
    _Quiz('My Fourth Quiz', Color(0xFF4A148C)),
    _Quiz('Flutter Basics', Color(0xFF1B5E20)),
  ];

  static const _testimonials = [
    _Testimonial('Neeraj Bachhav',
        "Hey there I'm Neeraj. I had theoretical knowledge but no real skills. "
            "UpXGen gave me access to practical projects where I could actually "
            "apply what I learned. It made a huge difference!", 'N'),
    _Testimonial('Aditi Govardhane',
        "Hello I'm Aditi. I needed to upgrade my skills and UpXGen provided "
            "the perfect platform with mentors and real opportunities!", 'A'),
  ];

  // ── Lifecycle ──────────────────────────────────────────────────────────────
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkFirstLogin());
  }

  // ── First-login role-confirm dialog ───────────────────────────────────────
  void _checkFirstLogin() {
    final prefs = AppPrefs.instance;
    if (prefs.isLoggedIn && prefs.generateProfileCheck.isEmpty) {
      // Map roleId → AppUserRole for the existing dialog
      final currentRole = _roleId == '2'
          ? AppUserRole.employer
          : _roleId == '4'
          ? AppUserRole.mentor
          : AppUserRole.intern;

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => RoleConfirmDialog(
          currentRole: currentRole,
          onConfirmed: (confirmedRole) {
            // Save confirmed role
            AppPrefs.instance.appRole = confirmedRole == AppUserRole.employer
                ? RoleUtils.ROLE_EMPLOYER
                : confirmedRole == AppUserRole.mentor
                ? RoleUtils.ROLE_MENTOR
                : RoleUtils.ROLE_INTERN;
            AppPrefs.instance.generateProfileCheck = 'done';
            // Navigate to correct home
            final route = confirmedRole == AppUserRole.employer
                ? AppRoutes.employer
                : confirmedRole == AppUserRole.mentor
                ? AppRoutes.mentor
                : AppRoutes.home;
            context.go(route);
          },
        ),
      );
    }
  }

  // ── View All routing ───────────────────────────────────────────────────────
  void _onViewAll(BuildContext context, String section) {
    switch (section) {
      case 'Available Opportunities': context.push(AppRoutes.opportunities);     break;
      case 'Got Jobs':                context.push(AppRoutes.opportunities);     break;
      case 'Available Candidate':     context.push(AppRoutes.opportunities);     break;
      case 'Job Post':                context.push(AppRoutes.opportunities);     break;
      case 'Competitions':            context.push(AppRoutes.competitions);      break;
      case 'Community':               context.push(AppRoutes.communityList);     break;
      case 'E Learn Era Shorts':      context.push(AppRoutes.videoList);         break;
      case 'Challenge':               context.push(AppRoutes.challengeTypeList); break;
      case 'Available Mentor':        context.push(AppRoutes.mentorList);        break;
      case 'Quiz':                    context.push(AppRoutes.quizList);          break;
      case 'Testimonial':             context.push(AppRoutes.testimonialList);   break;
    }
  }

  // ── BUILD ──────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildAppBar(context),

        // Search bar — employer only (matches Kotlin EmprUIHomeFragment)
        if (_isEmployer) _buildSearchBar(context),

        Expanded(
          child: ColoredBox(
            color: context.colorScheme.background,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  // ── Choose Your Field (all roles) ──────────────────────────
                  _header(context, 'Choose Your Field', null),
                  const SizedBox(height: 12),
                  _fieldsGrid(context),
                  const SizedBox(height: 24),

                  // ── Available Opportunities (intern + mentor only) ──────────
                  if (!_isEmployer) ...[
                    _header(context, 'Available Opportunities', 'View All'),
                    const SizedBox(height: 12),
                    _opportunitiesList(context),
                    const SizedBox(height: 24),
                  ],

                  // ── Available Candidate (employer only) ────────────────────
                  if (_isEmployer) ...[
                    _header(context, 'Available Candidate', 'View All'),
                    const SizedBox(height: 12),
                    _candidateList(context),
                    const SizedBox(height: 24),

                    // ── Job Post (employer only) ─────────────────────────────
                    _header(context, 'Job Post', 'View All'),
                    const SizedBox(height: 12),
                    _jobPostList(context),
                    const SizedBox(height: 24),
                  ],

                  // ── Got Jobs (intern + mentor only) ───────────────────────
                  if (!_isEmployer) ...[
                    _header(context, 'Got Jobs', 'View All'),
                    const SizedBox(height: 12),
                    _gotJobsList(context),
                    const SizedBox(height: 24),
                  ],

                  // ── Competitions (all roles) ───────────────────────────────
                  _header(context, 'Competitions', 'View All'),
                  const SizedBox(height: 12),
                  _competitionsList(context),
                  const SizedBox(height: 24),

                  // ── Community (all roles) ──────────────────────────────────
                  _header(context, 'Community', 'View All'),
                  const SizedBox(height: 12),
                  _communityList(context),
                  const SizedBox(height: 24),

                  // ── E Learn Era Shorts (all roles) ─────────────────────────
                  _header(context, 'E Learn Era Shorts', 'View All'),
                  const SizedBox(height: 12),
                  _shortsList(context),
                  const SizedBox(height: 24),

                  // ── Challenge (all roles) ──────────────────────────────────
                  _header(context, 'Challenge', 'View All'),
                  const SizedBox(height: 12),
                  _challengesList(context),
                  const SizedBox(height: 24),

                  // ── Available Mentor (all roles) ───────────────────────────
                  _header(context, 'Available Mentor', 'View All'),
                  const SizedBox(height: 12),
                  _mentorsList(context),
                  const SizedBox(height: 24),

                  // ── Quiz (all roles) ───────────────────────────────────────
                  _header(context, 'Quiz', 'View All'),
                  const SizedBox(height: 12),
                  _quizList(context),
                  const SizedBox(height: 24),

                  // ── Testimonial (all roles) ────────────────────────────────
                  _header(context, 'Testimonial', 'View All'),
                  const SizedBox(height: 12),
                  _testimonialList(context),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // APP BAR
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _buildAppBar(BuildContext context) {
    final scheme = context.colorScheme;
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
        top:    MediaQuery.of(context).padding.top + 12,
        bottom: 16,
        left:   16,
        right:  16,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: AppShell.openDrawer,
            child: Icon(Icons.menu, color: scheme.onPrimary, size: 26),
          ),
          const SizedBox(width: 16),
          Text('Home',
              style: context.textTheme.titleLarge
                  ?.copyWith(color: scheme.onPrimary)),
          const Spacer(),

          // 🔥 Streak
          GestureDetector(
            onTap: () => context.push(AppRoutes.streakSummary),
            child: _badgeIcon(asset: AppAssets.fire, count: 1),
          ),
          const SizedBox(width: 14),

          // 🪙 Coin
          GestureDetector(
            onTap: () => context.push(AppRoutes.coinRewards),
            child: _badgeIcon(asset: AppAssets.coin, count: 110),
          ),
          const SizedBox(width: 14),

          // 🔔 Notifications
          GestureDetector(
            onTap: () => context.push(AppRoutes.notifications),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(Icons.notifications_none_outlined,
                    color: scheme.onPrimary, size: 26),
                Positioned(
                  top: -6, right: -8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 5, vertical: 2),
                    decoration: BoxDecoration(
                        color:        Colors.orange,
                        borderRadius: BorderRadius.circular(10)),
                    child: const Text('3',
                        style: TextStyle(
                            color:      Colors.white,
                            fontSize:   10,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _badgeIcon({required String asset, required int count}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Image.asset(asset, width: 28, height: 28),
        Positioned(
          top: -6, right: -8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
            decoration: BoxDecoration(
                color:        Colors.orange,
                borderRadius: BorderRadius.circular(10)),
            child: Text('$count',
                style: const TextStyle(
                    color:      Colors.white,
                    fontSize:   10,
                    fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // SEARCH BAR (employer only)
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _buildSearchBar(BuildContext context) {
    return ColoredBox(
      color: context.colorScheme.background,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            color:        context.colorScheme.surface,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                  color:      Colors.black.withOpacity(0.07),
                  blurRadius: 8,
                  offset:     const Offset(0, 2)),
            ],
          ),
          child: Row(
            children: [
              const SizedBox(width: 14),
              Icon(Icons.search, color: context.colorScheme.primary, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search candidates, roles...',
                    hintStyle: context.textTheme.bodyMedium?.copyWith(
                        color: context.colorScheme.onBackground
                            .withOpacity(0.4)),
                    border:         InputBorder.none,
                    isDense:        true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: context.textTheme.bodyMedium,
                ),
              ),
              Icon(Icons.mic_none_outlined,
                  color: context.colorScheme.onBackground.withOpacity(0.5),
                  size: 22),
              const SizedBox(width: 14),
            ],
          ),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // SECTION HEADER
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _header(BuildContext context, String title, String? action) {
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
              onTap: () => _onViewAll(context, title),
              child: Text(action,
                  style: context.textTheme.labelLarge
                      ?.copyWith(color: context.colorScheme.primary)),
            ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // FIELDS GRID (all roles)
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _fieldsGrid(BuildContext context) {
    final rows = [_fields.sublist(0, 3), _fields.sublist(3)];
    return SizedBox(
      height: 272,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding:  const EdgeInsets.symmetric(horizontal: 16),
        physics:  const BouncingScrollPhysics(),
        child: Column(
          children: rows.map((row) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: row.map((f) {
                  return GestureDetector(
                    onTap: () => context.push(
                      AppRoutes.fieldDetail,
                      extra: f.title,
                    ),
                    child: Container(
                      width:  120, height: 125,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color:        f.bg,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                              color:      Colors.black.withOpacity(0.06),
                              blurRadius: 6,
                              offset:     const Offset(0, 2)),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(f.asset,
                              width: 70, height: 70, fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) =>
                                  Text(f.emoji,
                                      style: const TextStyle(fontSize: 40))),
                          const SizedBox(height: 8),
                          Text(f.title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontSize:   12,
                                  fontWeight: FontWeight.w600,
                                  color:      Colors.black87)),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // AVAILABLE OPPORTUNITIES (intern + mentor)
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _opportunitiesList(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:     const EdgeInsets.symmetric(horizontal: 16),
        physics:     const BouncingScrollPhysics(),
        itemCount:   _opportunities.length,
        itemBuilder: (_, i) {
          final o = _opportunities[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.opportunities),
            child: Container(
              width:  270,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color:        context.colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color:      Colors.black.withOpacity(0.08),
                      blurRadius: 10,
                      offset:     const Offset(0, 3)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(
                      width: 42, height: 42,
                      decoration: BoxDecoration(
                        color:        o.color.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: Text(o.company[0],
                          style: TextStyle(
                              color:      o.color,
                              fontWeight: FontWeight.bold,
                              fontSize:   16)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(o.role,
                              style:    context.textTheme.labelLarge,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                          Text(o.company,
                              style:    context.textTheme.bodySmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                        ],
                      ),
                    ),
                    Image.asset(AppAssets.bookmark,
                        width: 18, height: 18,
                        color: Colors.grey.shade400,
                        errorBuilder: (_, __, ___) => Icon(
                            Icons.bookmark_border,
                            size:  18,
                            color: Colors.grey.shade400)),
                  ]),
                  const SizedBox(height: 8),
                  Text(o.desc,
                      style:    context.textTheme.bodySmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis),
                  const Spacer(),
                  Row(children: [
                    _chip(context, o.mode,
                        context.colorScheme.surfaceVariant,
                        context.colorScheme.onBackground),
                    const SizedBox(width: 6),
                    _typeChip(o.type),
                    const Spacer(),
                    Image.asset(AppAssets.history,
                        width: 12, height: 12,
                        color: context.colorScheme.onBackground.withOpacity(0.5),
                        errorBuilder: (_, __, ___) => Icon(
                            Icons.calendar_today_outlined,
                            size:  11,
                            color: context.colorScheme.onBackground
                                .withOpacity(0.5))),
                    const SizedBox(width: 3),
                    Text(o.date, style: context.textTheme.bodySmall),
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
  // GOT JOBS (intern + mentor)
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _gotJobsList(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:     const EdgeInsets.symmetric(horizontal: 16),
        physics:     const BouncingScrollPhysics(),
        itemCount:   _gotJobs.length,
        itemBuilder: (_, i) {
          final g = _gotJobs[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.opportunities),
            child: Container(
              width:  260,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color:        context.colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color:      Colors.black.withOpacity(0.07),
                      blurRadius: 10,
                      offset:     const Offset(0, 3)),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: g.photoAsset.isNotEmpty
                        ? Image.asset(g.photoAsset,
                        width: 56, height: 56, fit: BoxFit.cover)
                        : Container(
                      width: 56, height: 56,
                      decoration: BoxDecoration(
                        color:        context.colorScheme.primary
                            .withOpacity(0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(g.name[0],
                            style: TextStyle(
                                fontSize:   22,
                                fontWeight: FontWeight.bold,
                                color:      context.colorScheme.primary)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(g.name,
                            style:    context.textTheme.labelLarge,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Text(g.qualification,
                            style:    context.textTheme.bodySmall,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: context.colorScheme.outline
                                    .withOpacity(0.4)),
                          ),
                          child: Text(g.salary,
                              style: context.textTheme.bodySmall
                                  ?.copyWith(fontSize: 11)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // AVAILABLE CANDIDATE (employer only)
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _candidateList(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:     const EdgeInsets.symmetric(horizontal: 16),
        physics:     const BouncingScrollPhysics(),
        itemCount:   _candidates.length,
        itemBuilder: (_, i) {
          final c = _candidates[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.opportunities),
            child: Container(
              width:  290,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color:        context.colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color:      Colors.black.withOpacity(0.07),
                      blurRadius: 10,
                      offset:     const Offset(0, 3)),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset('assets/person_3d.png',
                      width: 52, height: 52, fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => Container(
                        width: 52, height: 52,
                        decoration: BoxDecoration(
                          color:        context.colorScheme.primary
                              .withOpacity(0.10),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Center(
                            child: Text('👷',
                                style: TextStyle(fontSize: 26))),
                      )),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment:  MainAxisAlignment.center,
                      children: [
                        Text(c.qualification,
                            style:    context.textTheme.labelLarge,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 3),
                        Text(c.name,
                            style:    context.textTheme.bodySmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 5),
                        ...c.skills.map((s) => Padding(
                          padding: const EdgeInsets.only(bottom: 2),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.lightbulb_outline,
                                  size:  12,
                                  color: context.colorScheme.onBackground
                                      .withOpacity(0.5)),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text('• $s',
                                    style:    context.textTheme.bodySmall,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis),
                              ),
                            ],
                          ),
                        )),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // JOB POST (employer only)
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _jobPostList(BuildContext context) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:     const EdgeInsets.symmetric(horizontal: 16),
        physics:     const BouncingScrollPhysics(),
        itemCount:   _jobPosts.length,
        itemBuilder: (_, i) {
          final j = _jobPosts[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.opportunities),
            child: Container(
              width:  270,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color:        context.colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color:      Colors.black.withOpacity(0.08),
                      blurRadius: 10,
                      offset:     const Offset(0, 3)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(
                      width: 42, height: 42,
                      decoration: BoxDecoration(
                        color:        j.color,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: Image.asset(AppAssets.logo,
                          width: 28, height: 28,
                          errorBuilder: (_, __, ___) => const Text('U',
                              style: TextStyle(
                                  color:      Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize:   18))),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(j.title,
                              style:    context.textTheme.labelLarge,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                          Text(j.salary,
                              style: context.textTheme.bodySmall?.copyWith(
                                  color:      context.colorScheme.primary,
                                  fontWeight: FontWeight.w600),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                        ],
                      ),
                    ),
                  ]),
                  const SizedBox(height: 8),
                  Row(children: [
                    Icon(Icons.location_on_outlined,
                        size:  13,
                        color: context.colorScheme.onBackground.withOpacity(0.5)),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(j.location,
                          style:    context.textTheme.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                    ),
                  ]),
                  const Spacer(),
                  Row(children: [
                    _chip(context, j.mode,
                        context.colorScheme.surfaceVariant,
                        context.colorScheme.onBackground),
                    const SizedBox(width: 6),
                    _typeChip(j.type),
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
  // COMPETITIONS (all roles)
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _competitionsList(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:     const EdgeInsets.symmetric(horizontal: 16),
        physics:     const BouncingScrollPhysics(),
        itemCount:   _competitions.length,
        itemBuilder: (_, i) {
          final c = _competitions[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.competitions),
            child: Container(
              width:  220,
              margin: const EdgeInsets.only(right: 14),
              decoration: BoxDecoration(
                color:        c.bg,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color:      Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset:     const Offset(0, 3)),
                ],
              ),
              child: Stack(children: [
                Center(child: Text(c.icon,
                    style: const TextStyle(fontSize: 52))),
                Positioned(
                  bottom: 0, left: 0, right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color:        Colors.black.withOpacity(0.35),
                      borderRadius: const BorderRadius.only(
                          bottomLeft:  Radius.circular(16),
                          bottomRight: Radius.circular(16)),
                    ),
                    child: Text(c.title,
                        style: const TextStyle(
                            color:      Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize:   14)),
                  ),
                ),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // COMMUNITY (all roles)
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _communityList(BuildContext context) {
    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:     const EdgeInsets.symmetric(horizontal: 16),
        physics:     const BouncingScrollPhysics(),
        itemCount:   _communities.length,
        itemBuilder: (_, i) {
          final c = _communities[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.communityList),
            child: Container(
              width:  270,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color:        context.colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color:      Colors.black.withOpacity(0.07),
                      blurRadius: 8,
                      offset:     const Offset(0, 2)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    CircleAvatar(
                      radius:          20,
                      backgroundColor: c.color.withOpacity(0.15),
                      child: Text(c.name[0],
                          style: TextStyle(
                              color:      c.color,
                              fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(c.name,
                          style:    context.textTheme.labelLarge,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                    ),
                  ]),
                  const SizedBox(height: 6),
                  Text(c.desc,
                      style:    context.textTheme.bodySmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis),
                  const Spacer(),
                  Row(children: [
                    Icon(Icons.person_outline,
                        size:  13,
                        color: context.colorScheme.onBackground.withOpacity(0.5)),
                    const SizedBox(width: 4),
                    Text('${c.members} Members',
                        style: context.textTheme.bodySmall),
                    const Spacer(),
                    _outlineBtn(context, 'Follow', () {}),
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
  // E LEARN SHORTS (all roles)
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _shortsList(BuildContext context) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:     const EdgeInsets.symmetric(horizontal: 16),
        physics:     const BouncingScrollPhysics(),
        itemCount:   _shorts.length,
        itemBuilder: (_, i) {
          final s = _shorts[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.videoList),
            child: Container(
              width:  220,
              margin: const EdgeInsets.only(right: 14),
              decoration: BoxDecoration(
                color:        Colors.grey.shade900,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color:      Colors.black.withOpacity(0.15),
                      blurRadius: 8,
                      offset:     const Offset(0, 3)),
                ],
              ),
              child: Stack(children: [
                Center(child: Icon(Icons.play_circle_fill,
                    size: 52, color: Colors.red.shade600)),
                Positioned(
                  bottom: 0, left: 0, right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color:        Colors.black.withOpacity(0.5),
                      borderRadius: const BorderRadius.only(
                          bottomLeft:  Radius.circular(16),
                          bottomRight: Radius.circular(16)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.title,
                            style: const TextStyle(
                                color:      Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize:   13)),
                        Text(s.sub,
                            style:    TextStyle(
                                color:    Colors.grey.shade400, fontSize: 10),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                ),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // CHALLENGES (all roles)
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _challengesList(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:     const EdgeInsets.symmetric(horizontal: 16),
        physics:     const BouncingScrollPhysics(),
        itemCount:   _challenges.length,
        itemBuilder: (_, i) {
          final c = _challenges[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.challengeTypeList),
            child: Container(
              width:  270,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color:        context.colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color:      Colors.black.withOpacity(0.07),
                      blurRadius: 8,
                      offset:     const Offset(0, 2)),
                ],
              ),
              child: Row(children: [
                Container(
                  width: 52, height: 52,
                  decoration: BoxDecoration(
                    color:        c.color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.code, color: c.color, size: 26),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment:  MainAxisAlignment.center,
                    children: [
                      Text(c.title, style: context.textTheme.labelLarge),
                      const SizedBox(height: 6),
                      Text(c.desc,
                          style:    context.textTheme.bodySmall,
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // AVAILABLE MENTOR (all roles)
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _mentorsList(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:     const EdgeInsets.symmetric(horizontal: 16),
        physics:     const BouncingScrollPhysics(),
        itemCount:   _mentors.length,
        itemBuilder: (_, i) {
          final m = _mentors[i];
          return GestureDetector(
            onTap: () => context.push(
              Uri(path: AppRoutes.mentorDetail,
                  queryParameters: {'name': m.name}).toString(),
            ),
            child: Container(
              width:  270,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color:        context.colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color:      Colors.black.withOpacity(0.07),
                      blurRadius: 10,
                      offset:     const Offset(0, 3)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    CircleAvatar(
                      radius:          26,
                      backgroundColor: context.colorScheme.surfaceVariant,
                      child: Text(m.name[0],
                          style: TextStyle(
                              fontSize:   20,
                              fontWeight: FontWeight.bold,
                              color:      context.colorScheme.onBackground
                                  .withOpacity(0.5))),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(m.name,
                              style:    context.textTheme.labelLarge,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                          Row(children: [
                            const Icon(Icons.star, color: Colors.amber, size: 14),
                            Text(' ${m.rating}',
                                style: context.textTheme.labelMedium),
                          ]),
                          Text(m.field, style: context.textTheme.bodySmall),
                        ],
                      ),
                    ),
                  ]),
                  const SizedBox(height: 10),
                  Row(children: [
                    Icon(Icons.work_outline,
                        size:  13,
                        color: context.colorScheme.onBackground.withOpacity(0.5)),
                    Text('  ${m.exp} year', style: context.textTheme.bodySmall),
                    const SizedBox(width: 10),
                    Icon(Icons.school_outlined,
                        size:  13,
                        color: context.colorScheme.onBackground.withOpacity(0.5)),
                    Expanded(
                      child: Text('  ${m.edu}',
                          style:    context.textTheme.bodySmall,
                          overflow: TextOverflow.ellipsis),
                    ),
                  ]),
                  const Spacer(),
                  Row(children: [
                    Icon(Icons.people_outline,
                        size:  13,
                        color: context.colorScheme.onBackground.withOpacity(0.5)),
                    Text('  ${m.mentees} Mentees',
                        style: context.textTheme.bodySmall),
                    const Spacer(),
                    _filledBtn(context, 'View Profile', () {
                      context.push(
                        Uri(path: AppRoutes.mentorDetail,
                            queryParameters: {'name': m.name}).toString(),
                      );
                    }),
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
  // QUIZ (all roles)
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _quizList(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:     const EdgeInsets.symmetric(horizontal: 16),
        physics:     const BouncingScrollPhysics(),
        itemCount:   _quizzes.length,
        itemBuilder: (_, i) {
          final q = _quizzes[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.quizList),
            child: Container(
              width:  200,
              margin: const EdgeInsets.only(right: 14),
              decoration: BoxDecoration(
                color:        q.bg,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color:      Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset:     const Offset(0, 2)),
                ],
              ),
              child: Stack(children: [
                Center(child: Icon(Icons.quiz,
                    size: 52, color: Colors.white.withOpacity(0.15))),
                Positioned(
                  bottom: 0, left: 0, right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color:        Colors.black.withOpacity(0.3),
                      borderRadius: const BorderRadius.only(
                          bottomLeft:  Radius.circular(16),
                          bottomRight: Radius.circular(16)),
                    ),
                    child: Text(q.title,
                        style: const TextStyle(
                            color:      Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize:   13)),
                  ),
                ),
              ]),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // TESTIMONIALS (all roles)
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _testimonialList(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding:     const EdgeInsets.symmetric(horizontal: 16),
        physics:     const BouncingScrollPhysics(),
        itemCount:   _testimonials.length,
        itemBuilder: (_, i) {
          final t = _testimonials[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.testimonialList),
            child: Container(
              width:  280,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color:        context.colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color:      Colors.black.withOpacity(0.07),
                      blurRadius: 8,
                      offset:     const Offset(0, 2)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    CircleAvatar(
                      radius:          20,
                      backgroundColor: context.colorScheme.primary
                          .withOpacity(0.15),
                      child: Text(t.initial,
                          style: TextStyle(
                              color:      context.colorScheme.primary,
                              fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: Text(t.name,
                        style: context.textTheme.labelLarge)),
                    const Icon(Icons.format_quote,
                        color: Colors.amber, size: 20),
                  ]),
                  const SizedBox(height: 8),
                  Expanded(
                    child: Text(t.text,
                        style:    context.textTheme.bodySmall,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // HELPERS
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _typeChip(String type) {
    Color start, end;
    switch (type.toLowerCase()) {
      case 'fresher':
        start = const Color(0xFF2ECC71); end = const Color(0xFF26D0CE);
        break;
      case 'full time':
        start = const Color(0xFFE65100); end = const Color(0xFFFF8F00);
        break;
      default:
        start = const Color(0xFF1565C0); end = const Color(0xFF42A5F5);
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        gradient:     LinearGradient(colors: [start, end]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(type,
          style: const TextStyle(
              color:      Colors.white,
              fontSize:   11,
              fontWeight: FontWeight.w600)),
    );
  }

  Widget _chip(BuildContext context, String label, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration:
      BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(label,
          style: TextStyle(
              color: fg, fontSize: 10, fontWeight: FontWeight.w600)),
    );
  }

  Widget _outlineBtn(BuildContext context, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        decoration: BoxDecoration(
          border:       Border.all(color: context.colorScheme.primary),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label,
            style: context.textTheme.labelMedium
                ?.copyWith(color: context.colorScheme.primary)),
      ),
    );
  }

  Widget _filledBtn(BuildContext context, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
        decoration: BoxDecoration(
          color:        context.colorScheme.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label,
            style: context.textTheme.labelMedium
                ?.copyWith(color: context.colorScheme.onPrimary)),
      ),
    );
  }
}