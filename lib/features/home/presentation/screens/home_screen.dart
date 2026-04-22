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

///new
///

// lib/features/home/presentation/screens/home_screen.dart
//
// ENHANCED VERSION — UI improvements to match desired output screenshots.
// Logic, role-checks, routing, and data models are 100% preserved.
// Only widget-level styling / layout is improved.

// lib/features/home/presentation/screens/home_screen.dart
//
// ENHANCED VERSION — UI improvements to match desired output screenshots.
// Logic, role-checks, routing, and data models are 100% preserved.
// Only widget-level styling / layout is improved.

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
// LOCAL DATA MODELS  (unchanged)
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
  final String name, qualification, skills;
  const _Candidate(this.name, this.qualification, this.skills);
}

class _GotJob {
  final String name, qualification, salary, photoAsset;
  const _GotJob(this.name, this.qualification, this.salary, this.photoAsset);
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
// ═══════════════════════════════════════════════════════════════════════════════

class InternHomeScreen extends StatefulWidget {
  const InternHomeScreen({super.key});

  @override
  State<InternHomeScreen> createState() => _InternHomeScreenState();
}

class _InternHomeScreenState extends State<InternHomeScreen>
    with SingleTickerProviderStateMixin {
  // Employer speed-dial FAB state
  bool _fabOpen = false;
  late final AnimationController _dialCtrl;
  late final Animation<double> _dialAnim;

  // ── Role (unchanged) ──────────────────────────────────────────────────────
  AppUserRole get _role => RoleUtils.fromString(AppPrefs.instance.appRole);
  bool get _isEmployer  => _role == AppUserRole.employer;

  // ── Static data (unchanged) ───────────────────────────────────────────────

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
    _Candidate('Amruta Vilas Kajale',
        'MBA in Human Resource Management HRM',
        'Communication skill, problem solving'),
    _Candidate('Rahul Sharma',
        'AUTO Creative Designer',
        'Creativity, Figma, Adobe XD'),
    _Candidate('Priya Verma',
        'B.Tech Computer Science',
        'Flutter, Dart, Firebase'),
  ];

  static const _gotJobs = [
    _GotJob('Bhavesh Bhavsar',
        'MBA in Information Technology IT (Management specialization)',
        '₹8,000 – 12,000 / month', ''),
    _GotJob('Rahul Patil',
        'B.Tech Computer Science Engineering',
        '₹8,000 – 12,000 / month', ''),
    _GotJob('Aditi Govardhane',
        'BCA in Information Technology IT',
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

  // ── Lifecycle (unchanged) ─────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _dialCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
    _dialAnim = CurvedAnimation(parent: _dialCtrl, curve: Curves.easeOut);
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkFirstLogin());
  }

  @override
  void dispose() {
    _dialCtrl.dispose();
    super.dispose();
  }

  void _toggleDial() {
    setState(() => _fabOpen = !_fabOpen);
    _fabOpen ? _dialCtrl.forward() : _dialCtrl.reverse();
  }

  // ── First-login check (unchanged) ─────────────────────────────────────────

  void _checkFirstLogin() {
    final prefs = AppPrefs.instance;
    if (prefs.isLoggedIn && prefs.generateProfileCheck.isEmpty) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => RoleConfirmDialog(
          currentRole: _role,
          onConfirmed: (confirmedRole) {
            AppPrefs.instance.appRole = confirmedRole == AppUserRole.employer
                ? RoleUtils.ROLE_EMPLOYER
                : confirmedRole == AppUserRole.mentor
                ? RoleUtils.ROLE_MENTOR
                : RoleUtils.ROLE_INTERN;
            AppPrefs.instance.generateProfileCheck = 'done';
            context.go(RoleUtils.homeRouteFor(confirmedRole));
          },
        ),
      );
    }
  }

  // ── View All routing (unchanged) ──────────────────────────────────────────

  void _onViewAll(BuildContext context, String section) {
    switch (section) {
      case 'Available Opportunities': context.push(AppRoutes.opportunities);    break;
      case 'Got Jobs':                context.push(AppRoutes.opportunities);    break;
      case 'Available Candidate':     context.push(AppRoutes.opportunities);    break;
      case 'Competitions':            context.push(AppRoutes.competitions);      break;
      case 'Community':               context.push(AppRoutes.communityList);     break;
      case 'E Learn Era Shorts':      context.push(AppRoutes.videoList);         break;
      case 'Challenge':               context.push(AppRoutes.challengeTypeList); break;
      case 'Available Mentor':        context.push(AppRoutes.mentorList);        break;
      case 'Quiz':                    context.push(AppRoutes.quizList);          break;
      case 'Testimonial':             context.push(AppRoutes.testimonialList);   break;
    }
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // BUILD
  // ═══════════════════════════════════════════════════════════════════════════

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            _buildAppBar(context),

            // Search bar — shown for all roles (matches screenshot)
            _buildSearchBar(context),

            Expanded(
              child: ColoredBox(
                color: context.colorScheme.background,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),

                      // ── Choose Your Field (all roles) ────────────────────
                      _header(context, 'Choose Your Field', null),
                      const SizedBox(height: 12),
                      _fieldsGrid(context),
                      const SizedBox(height: 24),

                      // ── Available Opportunities (intern + mentor) ─────────
                      if (!_isEmployer) ...[
                        _header(context, 'Available Opportunities', 'View All'),
                        const SizedBox(height: 12),
                        _opportunitiesList(context),
                        const SizedBox(height: 24),
                      ],

                      // ── Available Candidate (employer only) ───────────────
                      if (_isEmployer) ...[
                        _header(context, 'Available Candidate', 'View All'),
                        const SizedBox(height: 12),
                        _candidateList(context),
                        const SizedBox(height: 24),
                      ],

                      // ── Job Post (employer only) ──────────────────────────
                      if (_isEmployer) ...[
                        _header(context, 'Job Post', 'View All'),
                        const SizedBox(height: 12),
                        _jobPostList(context),
                        const SizedBox(height: 24),
                      ],

                      // ── Got Jobs (intern + mentor only) ──────────────────
                      if (!_isEmployer) ...[
                        _header(context, 'Got Jobs', 'View All'),
                        const SizedBox(height: 12),
                        _gotJobsList(context),
                        const SizedBox(height: 24),
                      ],

                      // ── Competitions (all roles) ──────────────────────────
                      _header(context, 'Competitions', 'View All'),
                      const SizedBox(height: 12),
                      _competitionsList(context),
                      const SizedBox(height: 24),

                      // ── Community (all roles) ─────────────────────────────
                      _header(context, 'Community', 'View All'),
                      const SizedBox(height: 12),
                      _communityList(context),
                      const SizedBox(height: 24),

                      // ── E Learn Era Shorts (all roles) ────────────────────
                      _header(context, 'E Learn Era Shorts', 'View All'),
                      const SizedBox(height: 12),
                      _shortsList(context),
                      const SizedBox(height: 24),

                      // ── Challenge (all roles) ─────────────────────────────
                      _header(context, 'Challenge', 'View All'),
                      const SizedBox(height: 12),
                      _challengesList(context),
                      const SizedBox(height: 24),

                      // ── Available Mentor (all roles) ──────────────────────
                      _header(context, 'Available Mentor', 'View All'),
                      const SizedBox(height: 12),
                      _mentorsList(context),
                      const SizedBox(height: 24),

                      // ── Quiz (all roles) ──────────────────────────────────
                      _header(context, 'Quiz', 'View All'),
                      const SizedBox(height: 12),
                      _quizList(context),
                      const SizedBox(height: 24),

                      // ── Testimonial (all roles) ───────────────────────────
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
        ),

        // ── Employer speed-dial: tap-away dismiss ───────────────────────
        if (_isEmployer && _fabOpen)
          Positioned.fill(
            child: GestureDetector(
              onTap: _toggleDial,
              child: Container(color: Colors.transparent),
            ),
          ),

        // ── Employer speed-dial FAB (bottom-right) ──────────────────────
        if (_isEmployer)
          Positioned(
            right: 16,
            bottom: 90,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                // ── Network pill ──────────────────────────────────────
                FadeTransition(
                  opacity: _dialAnim,
                  child: ScaleTransition(
                    scale: _dialAnim,
                    alignment: Alignment.bottomRight,
                    child: GestureDetector(
                      onTap: () {
                        _toggleDial();
                        context.go(AppRoutes.employerNetwork);
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 13),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.92),
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.18),
                                blurRadius: 12,
                                offset: const Offset(0, 4)),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.people,
                                color: context.colorScheme.primary, size: 22),
                            const SizedBox(width: 10),
                            Text('Network',
                                style: TextStyle(
                                    color: context.colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // ── Chat pill ─────────────────────────────────────────
                FadeTransition(
                  opacity: _dialAnim,
                  child: ScaleTransition(
                    scale: _dialAnim,
                    alignment: Alignment.bottomRight,
                    child: GestureDetector(
                      onTap: () {
                        _toggleDial();
                        context.push(AppRoutes.chatList);
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 13),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.92),
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.18),
                                blurRadius: 12,
                                offset: const Offset(0, 4)),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.chat_bubble_outline,
                                color: context.colorScheme.primary, size: 22),
                            const SizedBox(width: 10),
                            Text('Chat',
                                style: TextStyle(
                                    color: context.colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // ── Main circular FAB (people icon) ───────────────────
                GestureDetector(
                  onTap: _toggleDial,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    width: 58, height: 58,
                    decoration: BoxDecoration(
                      color: context.colorScheme.primary,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                            color: context.colorScheme.primary
                                .withOpacity(0.45),
                            blurRadius: 14,
                            offset: const Offset(0, 5)),
                      ],
                    ),
                    child: AnimatedRotation(
                      turns: _fabOpen ? 0.125 : 0,
                      duration: const Duration(milliseconds: 220),
                      child: Icon(
                        _fabOpen ? Icons.close : Icons.people,
                        color: Colors.white,
                        size: 26,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // APP BAR  — ENHANCED: added search icon hint, kept badge icons
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _buildAppBar(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: scheme.primary,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(0),
          bottomRight: Radius.circular(0),
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 10,
        bottom: 14,
        left: 16,
        right: 16,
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
                  ?.copyWith(color: scheme.onPrimary, fontWeight: FontWeight.bold)),
          const Spacer(),

          // 🔥 Streak
          GestureDetector(
            onTap: () => context.push(AppRoutes.streakSummary),
            child: const Icon(Icons.local_fire_department,
                color: Colors.orange, size: 26),
          ),
          const SizedBox(width: 16),

          // 🪙 Coin badge
          GestureDetector(
            onTap: () => context.push(AppRoutes.coinRewards),
            child: _badgeIcon(asset: AppAssets.coin, count: 110),
          ),
          const SizedBox(width: 16),

          // 🔔 Notifications badge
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
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(10)),
                    child: const Text('3',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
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
        Image.asset(asset, width: 26, height: 26),
        Positioned(
          top: -6, right: -8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
            decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(10)),
            child: Text('$count',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // SEARCH BAR  — ENHANCED: shown for all roles, mic icon on right
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _buildSearchBar(BuildContext context) {
    return ColoredBox(
      color: context.colorScheme.background,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
        child: Container(
          height: 50,
          decoration: BoxDecoration(
            color: context.colorScheme.surface,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
                color: context.colorScheme.outlineVariant, width: 1),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 6,
                  offset: const Offset(0, 2)),
            ],
          ),
          child: Row(
            children: [
              const SizedBox(width: 16),
              Icon(Icons.search,
                  color: context.colorScheme.primary, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: _isEmployer
                        ? 'Search candidates, roles...'
                        : 'Search...',
                    hintStyle: context.textTheme.bodyMedium?.copyWith(
                        color: context.colorScheme.onBackground
                            .withOpacity(0.4)),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: context.textTheme.bodyMedium,
                ),
              ),
              Icon(Icons.mic_none_outlined,
                  color: context.colorScheme.onBackground.withOpacity(0.5),
                  size: 22),
              const SizedBox(width: 16),
            ],
          ),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // SECTION HEADER  — ENHANCED: blue left bar + bold title + blue "View All"
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _header(BuildContext context, String title, String? action) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Container(
            width: 4, height: 22,
            decoration: BoxDecoration(
              color: context.colorScheme.primary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Text(title,
              style: context.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold)),
          const Spacer(),
          if (action != null)
            GestureDetector(
              onTap: () => _onViewAll(context, title),
              child: Text(action,
                  style: context.textTheme.labelLarge?.copyWith(
                      color: context.colorScheme.primary,
                      fontWeight: FontWeight.w600)),
            ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // FIELDS GRID  — ENHANCED: larger cards with clear image + label layout
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _fieldsGrid(BuildContext context) {
    final rows = [_fields.sublist(0, 3), _fields.sublist(3)];
    return SizedBox(
      height: 280,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: rows.map((row) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: row.map((f) {
                  return GestureDetector(
                    onTap: () =>
                        context.push(AppRoutes.fieldDetail, extra: f.title),
                    child: Container(
                      width: 128, height: 130,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: f.bg,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.07),
                              blurRadius: 6,
                              offset: const Offset(0, 3)),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            f.asset,
                            width: 72, height: 72,
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) => Text(
                              f.emoji,
                              style: const TextStyle(fontSize: 44),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: Text(f.title,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87)),
                          ),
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
  // AVAILABLE OPPORTUNITIES (intern + mentor)  — ENHANCED card styling
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _opportunitiesList(BuildContext context) {
    return SizedBox(
      height: 210,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _opportunities.length,
        itemBuilder: (_, i) {
          final o = _opportunities[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.opportunities),
            child: Container(
              width: 280,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: context.colorScheme.surface,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 10,
                      offset: const Offset(0, 3)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 44, height: 44,
                        decoration: BoxDecoration(
                          color: o.color.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        alignment: Alignment.center,
                        child: Text(o.company[0],
                            style: TextStyle(
                                color: o.color,
                                fontWeight: FontWeight.bold,
                                fontSize: 18)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(o.role,
                                style: context.textTheme.labelLarge,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis),
                            Text(o.company,
                                style: context.textTheme.bodySmall,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis),
                          ],
                        ),
                      ),
                      Icon(Icons.bookmark_border,
                          size: 20,
                          color: Colors.grey.shade400),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(o.desc,
                      style: context.textTheme.bodySmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis),
                  const Spacer(),
                  Row(
                    children: [
                      _chip(context, o.mode,
                          context.colorScheme.surfaceVariant,
                          context.colorScheme.onBackground),
                      const SizedBox(width: 6),
                      _typeChip(o.type),
                      const Spacer(),
                      Icon(Icons.calendar_today_outlined,
                          size: 12,
                          color: context.colorScheme.onBackground
                              .withOpacity(0.5)),
                      const SizedBox(width: 3),
                      Text(o.date, style: context.textTheme.bodySmall),
                    ],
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
  // GOT JOBS (intern + mentor) — ENHANCED with green accent bar
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _gotJobsList(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _gotJobs.length,
        itemBuilder: (_, i) {
          final g = _gotJobs[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.opportunities),
            child: Container(
              width: 260,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: context.colorScheme.surface,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.07),
                      blurRadius: 10,
                      offset: const Offset(0, 3)),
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
                        color: const Color(0xFF1565C0).withOpacity(0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(g.name[0],
                            style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1565C0))),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(g.name,
                            style: context.textTheme.labelLarge,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Text(g.qualification,
                            style: context.textTheme.bodySmall,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Text(g.salary,
                            style: context.textTheme.bodySmall?.copyWith(
                                color: const Color(0xFF2E7D32),
                                fontWeight: FontWeight.w600)),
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
  // JOB POST (employer only) — NEW section matching screenshot
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _jobPostList(BuildContext context) {
    // Reuses _opportunities data as job posts for employer view
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _opportunities.length,
        itemBuilder: (_, i) {
          final o = _opportunities[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.opportunities),
            child: Container(
              width: 240,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: context.colorScheme.surface,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 10,
                      offset: const Offset(0, 3)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Container(
                      width: 38, height: 38,
                      decoration: BoxDecoration(
                        color: o.color.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: Text(o.company[0],
                          style: TextStyle(
                              color: o.color,
                              fontWeight: FontWeight.bold,
                              fontSize: 16)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(o.role,
                          style: context.textTheme.labelLarge,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                    ),
                  ]),
                  const SizedBox(height: 8),
                  Text('₹8,000 – ₹12,000 / month',
                      style: context.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF2E7D32))),
                  const SizedBox(height: 6),
                  Row(children: [
                    Icon(Icons.location_on_outlined,
                        size: 12,
                        color: context.colorScheme.onBackground
                            .withOpacity(0.5)),
                    const SizedBox(width: 2),
                    Expanded(
                        child: Text('2nd floor, Adgaonkar plaza',
                            style: context.textTheme.bodySmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis)),
                  ]),
                  const Spacer(),
                  _chip(context, o.mode,
                      context.colorScheme.surfaceVariant,
                      context.colorScheme.onBackground),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════════════
  // AVAILABLE CANDIDATE (employer) — ENHANCED card with avatar
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _candidateList(BuildContext context) {
    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _candidates.length,
        itemBuilder: (_, i) {
          final c = _candidates[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.opportunities),
            child: Container(
              width: 260,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: context.colorScheme.surface,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.07),
                      blurRadius: 10,
                      offset: const Offset(0, 3)),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 46, height: 46,
                    decoration: BoxDecoration(
                      color: context.colorScheme.primary.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(c.name[0],
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: context.colorScheme.primary)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(c.qualification,
                            style: context.textTheme.labelLarge,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Text(c.name,
                            style: context.textTheme.bodySmall),
                        const SizedBox(height: 4),
                        Row(children: [
                          Icon(Icons.lightbulb_outline,
                              size: 12,
                              color: context.colorScheme.onBackground
                                  .withOpacity(0.5)),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(c.skills,
                                style: context.textTheme.bodySmall,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis),
                          ),
                        ]),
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
  // COMPETITIONS — ENHANCED: image fills card with gradient overlay
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _competitionsList(BuildContext context) {
    return SizedBox(
      height: 170,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _competitions.length,
        itemBuilder: (_, i) {
          final c = _competitions[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.competitions),
            child: Container(
              width: 230,
              margin: const EdgeInsets.only(right: 14),
              decoration: BoxDecoration(
                color: c.bg,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.12),
                      blurRadius: 8,
                      offset: const Offset(0, 3)),
                ],
              ),
              child: Stack(
                children: [
                  // Background emoji / icon large
                  Positioned.fill(
                    child: Center(
                      child: Text(c.icon,
                          style: const TextStyle(fontSize: 64)),
                    ),
                  ),
                  // Gradient overlay at bottom
                  Positioned(
                    bottom: 0, left: 0, right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.65),
                            Colors.transparent,
                          ],
                        ),
                        borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(18),
                            bottomRight: Radius.circular(18)),
                      ),
                      child: Text(c.title,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14)),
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
  // COMMUNITY — ENHANCED: colored avatar + Follow/Unfollow button
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _communityList(BuildContext context) {
    return SizedBox(
      height: 148,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _communities.length,
        itemBuilder: (_, i) {
          final c = _communities[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.communityList),
            child: Container(
              width: 280,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: context.colorScheme.surface,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.07),
                      blurRadius: 8,
                      offset: const Offset(0, 2)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    // Colored community avatar with image placeholder
                    Container(
                      width: 42, height: 42,
                      decoration: BoxDecoration(
                        color: c.color.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(c.name[0],
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: c.color)),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(c.name,
                          style: context.textTheme.labelLarge,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                    ),
                  ]),
                  const SizedBox(height: 6),
                  Text(c.desc,
                      style: context.textTheme.bodySmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis),
                  const Spacer(),
                  Row(children: [
                    Icon(Icons.person_outline,
                        size: 13,
                        color: context.colorScheme.onBackground
                            .withOpacity(0.5)),
                    const SizedBox(width: 4),
                    Text('${c.members} Members',
                        style: context.textTheme.bodySmall),
                    const Spacer(),
                    // Alternate follow/unfollow per card for demo
                    i % 2 == 0
                        ? _outlineBtn(context, 'Unfollow', () {})
                        : _outlineBtn(context, 'Follow', () {}),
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
  // E LEARN SHORTS — ENHANCED: darker video card with red play button
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _shortsList(BuildContext context) {
    return SizedBox(
      height: 190,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _shorts.length,
        itemBuilder: (_, i) {
          final s = _shorts[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.videoList),
            child: Container(
              width: 230,
              margin: const EdgeInsets.only(right: 14),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A2E),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.18),
                      blurRadius: 8,
                      offset: const Offset(0, 3)),
                ],
              ),
              child: Stack(
                children: [
                  // Play button centered
                  Center(
                    child: Container(
                      width: 50, height: 50,
                      decoration: BoxDecoration(
                        color: Colors.red.shade700,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.play_arrow,
                          color: Colors.white, size: 30),
                    ),
                  ),
                  // Bottom info
                  Positioned(
                    bottom: 0, left: 0, right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.75),
                            Colors.transparent,
                          ],
                        ),
                        borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(18),
                            bottomRight: Radius.circular(18)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(s.title,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13)),
                          const SizedBox(height: 2),
                          Text(s.sub,
                              style: TextStyle(
                                  color: Colors.grey.shade300,
                                  fontSize: 10),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                        ],
                      ),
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
  // CHALLENGES — ENHANCED: left-accent icon + subtle card
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _challengesList(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _challenges.length,
        itemBuilder: (_, i) {
          final c = _challenges[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.challengeTypeList),
            child: Container(
              width: 280,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: context.colorScheme.surface,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.07),
                      blurRadius: 8,
                      offset: const Offset(0, 2)),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 54, height: 54,
                    decoration: BoxDecoration(
                      color: c.color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(Icons.code, color: c.color, size: 28),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(c.title,
                            style: context.textTheme.labelLarge),
                        const SizedBox(height: 6),
                        Text(c.desc,
                            style: context.textTheme.bodySmall,
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis),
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
  // MENTORS — ENHANCED: avatar + star + View Profile button
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _mentorsList(BuildContext context) {
    return SizedBox(
      height: 210,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _mentors.length,
        itemBuilder: (_, i) {
          final m = _mentors[i];
          return GestureDetector(
            onTap: () => context.push(
              Uri(path: AppRoutes.mentorDetail,
                  queryParameters: {'name': m.name}).toString(),
            ),
            child: Container(
              width: 280,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: context.colorScheme.surface,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.07),
                      blurRadius: 10,
                      offset: const Offset(0, 3)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor:
                      context.colorScheme.primary.withOpacity(0.12),
                      child: Text(m.name[0],
                          style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: context.colorScheme.primary)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(m.name,
                              style: context.textTheme.labelLarge,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                          Row(children: [
                            const Icon(Icons.star,
                                color: Colors.amber, size: 14),
                            Text(' ${m.rating}',
                                style: context.textTheme.labelMedium),
                          ]),
                          Text(m.field,
                              style: context.textTheme.bodySmall),
                        ],
                      ),
                    ),
                  ]),
                  const SizedBox(height: 12),
                  Row(children: [
                    Icon(Icons.work_outline,
                        size: 13,
                        color: context.colorScheme.onBackground
                            .withOpacity(0.5)),
                    Text('  ${m.exp} year',
                        style: context.textTheme.bodySmall),
                    const SizedBox(width: 10),
                    Icon(Icons.school_outlined,
                        size: 13,
                        color: context.colorScheme.onBackground
                            .withOpacity(0.5)),
                    Expanded(
                      child: Text('  ${m.edu}',
                          style: context.textTheme.bodySmall,
                          overflow: TextOverflow.ellipsis),
                    ),
                  ]),
                  const Spacer(),
                  Row(children: [
                    Icon(Icons.people_outline,
                        size: 13,
                        color: context.colorScheme.onBackground
                            .withOpacity(0.5)),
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
  // QUIZ — ENHANCED: larger quiz icon + title overlay
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _quizList(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _quizzes.length,
        itemBuilder: (_, i) {
          final q = _quizzes[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.quizList),
            child: Container(
              width: 210,
              margin: const EdgeInsets.only(right: 14),
              decoration: BoxDecoration(
                color: q.bg,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.12),
                      blurRadius: 8,
                      offset: const Offset(0, 2)),
                ],
              ),
              child: Stack(
                children: [
                  // Q U I Z letter tiles — decorative
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: ['Q', 'U', 'I', 'Z'].asMap().entries.map((e) {
                        final colors = [
                          Colors.red.shade400,
                          Colors.blue.shade400,
                          Colors.green.shade400,
                          Colors.orange.shade400,
                        ];
                        return Container(
                          width: 34, height: 34,
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: BoxDecoration(
                            color: colors[e.key],
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Center(
                            child: Text(e.value,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16)),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  // Bottom label
                  Positioned(
                    bottom: 0, left: 0, right: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.35),
                        borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(18),
                            bottomRight: Radius.circular(18)),
                      ),
                      child: Text(q.title,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13)),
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
  // TESTIMONIALS — ENHANCED: quote icon + avatar initial
  // ═══════════════════════════════════════════════════════════════════════════

  Widget _testimonialList(BuildContext context) {
    return SizedBox(
      height: 165,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _testimonials.length,
        itemBuilder: (_, i) {
          final t = _testimonials[i];
          return GestureDetector(
            onTap: () => context.push(AppRoutes.testimonialList),
            child: Container(
              width: 290,
              margin: const EdgeInsets.only(right: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: context.colorScheme.surface,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.07),
                      blurRadius: 8,
                      offset: const Offset(0, 2)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: NetworkImage(
                          'https://i.pravatar.cc/80?u=${t.name}'),
                      onBackgroundImageError: (_, __) {},
                      backgroundColor:
                      context.colorScheme.primary.withOpacity(0.15),
                      child: Text(t.initial,
                          style: TextStyle(
                              color: context.colorScheme.primary,
                              fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                        child: Text(t.name,
                            style: context.textTheme.labelLarge)),
                    const Icon(Icons.format_quote,
                        color: Colors.amber, size: 22),
                  ]),
                  const SizedBox(height: 8),
                  Expanded(
                    child: Text(t.text,
                        style: context.textTheme.bodySmall,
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

  // Speed dial removed — employer FABs handled via speed-dial Stack overlay in build().

  // ═══════════════════════════════════════════════════════════════════════════
  // HELPERS — unchanged
  // ═══════════════════════════════════════════════════════════════════════════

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

  /// Type chip — colored based on type string
  Widget _typeChip(String type) {
    Color bg;
    Color fg;
    switch (type.toLowerCase()) {
      case 'intern':
        bg = const Color(0xFFE8F5E9);
        fg = const Color(0xFF2E7D32);
        break;
      case 'fresher':
        bg = const Color(0xFFE3F2FD);
        fg = const Color(0xFF1565C0);
        break;
      default:
        bg = const Color(0xFFFFF3E0);
        fg = const Color(0xFFE65100);
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(type,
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
          border: Border.all(color: context.colorScheme.primary),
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
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: context.colorScheme.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label,
            style: context.textTheme.labelMedium
                ?.copyWith(color: context.colorScheme.onPrimary)),
      ),
    );
  }
}