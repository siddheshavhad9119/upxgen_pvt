// lib/features/home/presentation/screens/home_screen.dart
//
// Plain Column — NO Scaffold here. AppShell (ShellRoute) owns the Scaffold.
// AppBar hamburger calls AppShell.openDrawer() which works because AppShell
// is now always in the widget tree via ShellRoute.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/features/hackathon/presentation/screens/competitions_screen.dart';
import 'package:upxgen/widgets/AppShell/appshell.dart';

// ─────────────────────────────────────────────
// LOCAL DATA MODELS
// ─────────────────────────────────────────────

class _Field {
  final String title, emoji;
  final Color  bg;
  const _Field(this.title, this.emoji, this.bg);
}

class _Opportunity {
  final String company, role, desc, type, mode, date;
  final Color  color;
  const _Opportunity(this.company, this.role, this.desc, this.type, this.mode, this.date, this.color);
}

class _Competition {
  final String title, icon;
  final Color  bg;
  const _Competition(this.title, this.icon, this.bg);
}

class _Community {
  final String name, desc;
  final int    members;
  final Color  color;
  const _Community(this.name, this.desc, this.members, this.color);
}

class _Short {
  final String title, sub;
  const _Short(this.title, this.sub);
}

class _Challenge {
  final String title, desc;
  final Color  color;
  const _Challenge(this.title, this.desc, this.color);
}

class _Mentor {
  final String name, field, edu;
  final double rating;
  final int    exp, mentees;
  const _Mentor(this.name, this.rating, this.field, this.exp, this.edu, this.mentees);
}

class _Quiz {
  final String title;
  final Color  bg;
  const _Quiz(this.title, this.bg);
}

class _Testimonial {
  final String name, text, initial;
  const _Testimonial(this.name, this.text, this.initial);
}

// ─────────────────────────────────────────────
// HOME SCREEN
// ─────────────────────────────────────────────

class InternHomeScreen extends StatelessWidget {
  const InternHomeScreen({super.key});

  // ── static data ─────────────────────────────────────────────────────────

  static const _fields = [
    _Field('Engineering',   '⚙️', Color(0xFFFFF3E0)),
    _Field('AI/ML',         '🧠', Color(0xFFEDE7F6)),
    _Field('Management',    '💼', Color(0xFFFFF8E1)),
    _Field('Computer / IT', '💻', Color(0xFFE8EAF6)),
    _Field('Science',       '⚛️', Color(0xFFE8F5E9)),
    _Field('Finance',       '💰', Color(0xFFFFF9C4)),
  ];

  static const _opportunities = [
    _Opportunity('Sidhman',  'Frontend Developer – Ang...',
        "We are looking for UI experts to create 'Gov-template free' m...",
        'Intern',     'Remote',    '31-01-2026', Color(0xFF1565C0)),
    _Opportunity('UpX',      'Flutter Developer',
        'We need a creative Flutter developer for cross-platform apps...',
        'Fresher',    'Onsite',    '28-02-2026', Color(0xFF2E7D32)),
    _Opportunity('TechCorp', 'Backend Engineer',
        'Join our backend team to build scalable APIs and microservices...',
        'Full Time',  'Remote',    '15-03-2026', Color(0xFFE65100)),
  ];

  static const _competitions = [
    _Competition('HackaThon',     '🏆', Color(0xFF1565C0)),
    _Competition('CAD WAR',       '🖥️', Color(0xFF6A1B9A)),
    _Competition('Design Battle', '🎨', Color(0xFF2E7D32)),
  ];

  static const _communities = [
    _Community('Engineering Community',
        'A space for all engineers: share concepts, clear doubts...', 9,  Color(0xFF1565C0)),
    _Community('CS Community',
        'Connect with CS students and professionals worldwide...',    3,  Color(0xFF6A1B9A)),
    _Community('AI/ML Hub',
        'Explore, learn, and grow in artificial intelligence...',     12, Color(0xFF00695C)),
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

  // ── BUILD ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    // SafeArea top is handled by the AppBar padding below.
    return Column(
      children: [
        _AppBar(),
        Expanded(
          child: ColoredBox(
            color: context.colorScheme.background,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  _header(context, 'Choose Your Field', null),
                  const SizedBox(height: 12),
                  _fieldsGrid(context),
                  const SizedBox(height: 24),
                  _header(context, 'Available Opportunities', 'View All'),
                  const SizedBox(height: 12),
                  _opportunitiesList(context),
                  const SizedBox(height: 24),
                  _header(context, 'Competitions', 'View All'),
                  const SizedBox(height: 12),
                  _competitionsList(context),
                  const SizedBox(height: 24),
                  _header(context, 'Community', 'View All'),
                  const SizedBox(height: 12),
                  _communityList(context),
                  const SizedBox(height: 24),
                  _header(context, 'E Learn Era Shorts', 'View All'),
                  const SizedBox(height: 12),
                  _shortsList(context),
                  const SizedBox(height: 24),
                  _header(context, 'Challenge', 'View All'),
                  const SizedBox(height: 12),
                  _challengesList(context),
                  const SizedBox(height: 24),
                  _header(context, 'Available Mentor', 'View All'),
                  const SizedBox(height: 12),
                  _mentorsList(context),
                  const SizedBox(height: 24),
                  _header(context, 'Quiz', 'View All'),
                  const SizedBox(height: 12),
                  _quizList(context),
                  const SizedBox(height: 24),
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

  // ── APP BAR ───────────────────────────────────────────────────────────────

 /* Widget _AppBar() {
    return Builder(builder: (context) {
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
            // Hamburger → opens AppShell drawer
            GestureDetector(
              onTap: AppShell.openDrawer,
              child: Icon(Icons.menu, color: scheme.onPrimary, size: 26),
            ),
            const SizedBox(width: 16),
            Text('Home',
                style: context.textTheme.titleLarge
                    ?.copyWith(color: scheme.onPrimary)),
            const Spacer(),
            // Flame
            const Text('🔥', style: TextStyle(fontSize: 22)),
            const SizedBox(width: 8),
            // Coin badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.amber.shade600,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('🪙', style: TextStyle(fontSize: 14)),
                  const SizedBox(width: 4),
                  Text('110',
                      style: TextStyle(
                          color: scheme.onPrimary,
                          fontWeight: FontWeight.bold,
                          fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Bell with red dot
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(Icons.notifications_outlined,
                    color: scheme.onPrimary, size: 26),
                Positioned(
                  top: -2, right: -2,
                  child: Container(
                    width: 8, height: 8,
                    decoration: const BoxDecoration(
                        color: Colors.red, shape: BoxShape.circle),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }*/

  // Replace your existing _AppBar() in home_screen.dart with this

  Widget _AppBar() {
    return Builder(builder: (context) {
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
            // Hamburger
            GestureDetector(
              onTap: AppShell.openDrawer,
              child: Icon(Icons.menu, color: scheme.onPrimary, size: 26),
            ),
            const SizedBox(width: 16),
            Text('Home',
                style: context.textTheme.titleLarge
                    ?.copyWith(color: scheme.onPrimary)),
            const Spacer(),

            // 🔥 Fire icon + orange badge count
            GestureDetector(
              onTap: () => context.push(AppRoutes.streakSummary),
              child: _badgeIcon(
                asset: AppAssets.fire,
                count: 1,
                color: null
              ),
            ),
            const SizedBox(width: 14),

            // 🪙 Coin icon + orange badge count
            GestureDetector(
              onTap: () => context.push(AppRoutes.coinRewards),
              child: _badgeIcon(
                asset: AppAssets.coin,
                count: 110,
                color: null
              ),
            ),
            const SizedBox(width: 14),

            // 🔔 Notification bell + orange badge count
            // _badgeIcon(
            //   asset: AppAssets.baselineNotifications24,
            //   count: 3,
            //   color: scheme.onPrimary,
            // ),
            // 🔔 Notification bell + orange badge count
// Use Material Icon instead (matches baseline_notifications_none_24 style)
            GestureDetector(
              onTap: () => context.push(AppRoutes.notifications),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(
                    Icons.notifications_none_outlined,
                    color: scheme.onPrimary,
                    size: 26,
                  ),
                  Positioned(
                    top: -6, right: -8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        '3',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  /// Icon with orange circular badge (count) at top-right — matches Kotlin AppBar
  Widget _badgeIcon({
    required String asset,
    required int    count,
    Color?          color,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Image.asset(
          asset,
          width: 28,
          height: 28,
          //color: color ?? Colors.white,
          color: color,
        ),
        // Orange badge top-right
        Positioned(
          top: -6, right: -8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.orange,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '$count',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ── SECTION HEADER ────────────────────────────────────────────────────────

 /* Widget _header(BuildContext context, String title, String? action) {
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
          Text(title, style: context.textTheme.titleMedium),
          const Spacer(),
          if (action != null)
            GestureDetector(
              onTap: () {},
              child: Text(action,
                  style: context.textTheme.labelLarge
                      ?.copyWith(color: context.colorScheme.primary)),
            ),
        ],
      ),
    );
  }
*/
  // PATCH for lib/features/home/presentation/screens/home_screen.dart
//
// 1. Add import at top of home_screen.dart:
//  import 'package:upxgen/features/common/competitions/presentation/screens/competitions_screen.dart';
//
// 2. Replace _header() widget with this version that handles
//    "View All" navigation per section title:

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
          Text(title, style: context.textTheme.titleMedium),
          const Spacer(),
          if (action != null)
            GestureDetector(
              onTap: () => _onViewAll(context, title),  // ← passes title
              child: Text(action,
                  style: context.textTheme.labelLarge
                      ?.copyWith(color: context.colorScheme.primary)),
            ),
        ],
      ),
    );
  }

  // Handles View All navigation per section
  void _onViewAll(BuildContext context, String section) {
    switch (section) {
      case 'Competitions':
        context.push(AppRoutes.competitions);
        break;
    case 'Available Opportunities':
      context.push(AppRoutes.opportunities);
      break;
      case 'Community':
        context.push(AppRoutes.communityList);
        break;
    case 'Challenge':
      context.push(AppRoutes.challengeTypeList);
      break;
    case 'Available Mentor':
      context.push(AppRoutes.mentorList);
      break;
    case 'Quiz':
      context.push(AppRoutes.quizList);
      break;
      case 'E Learn Era Shorts':
        context.push(AppRoutes.videoList);
        break;
    // case 'Available Opportunities':
    //   context.push(AppRoutes.opportunities);
    //   break;
      case 'Testimonial':
        context.push(AppRoutes.testimonialList);
        break;
      default:
        break;
    }
  }

  // ── FIELDS GRID ───────────────────────────────────────────────────────────
  // 2 rows × 3 columns, scrolls horizontally

  // Widget _fieldsGrid(BuildContext context) {
  //   final rows = [_fields.sublist(0, 3), _fields.sublist(3)];
  //   return SizedBox(
  //     height: 272, // 2 × 125 + 10 gap + 12 padding
  //     child: SingleChildScrollView(
  //       scrollDirection: Axis.horizontal,
  //       padding: const EdgeInsets.symmetric(horizontal: 16),
  //       physics: const BouncingScrollPhysics(),
  //       child: Column(
  //         children: rows.map((row) {
  //           return Padding(
  //             padding: const EdgeInsets.only(bottom: 10),
  //             child: Row(
  //               children: row.map((f) {
  //                 return Container(
  //                   width: 110, height: 120,
  //                   margin: const EdgeInsets.only(right: 12),
  //                   decoration: BoxDecoration(
  //                     color: f.bg,
  //                     borderRadius: BorderRadius.circular(16),
  //                     boxShadow: [
  //                       BoxShadow(
  //                           color: Colors.black.withOpacity(0.06),
  //                           blurRadius: 6,
  //                           offset: const Offset(0, 2)),
  //                     ],
  //                   ),
  //                   child: Column(
  //                     mainAxisAlignment: MainAxisAlignment.center,
  //                     children: [
  //                       Text(f.emoji, style: const TextStyle(fontSize: 34)),
  //                       const SizedBox(height: 8),
  //                       Text(f.title,
  //                           textAlign: TextAlign.center,
  //                           style: const TextStyle(
  //                               fontSize: 11,
  //                               fontWeight: FontWeight.w600,
  //                               color: Colors.black87)),
  //                     ],
  //                   ),
  //                 );
  //               }).toList(),
  //             ),
  //           );
  //         }).toList(),
  //       ),
  //     ),
  //   );
  // }


  Widget _fieldsGrid(BuildContext context) {
    final rows = [_fields.sublist(0, 3), _fields.sublist(3)];
    return SizedBox(
      height: 272,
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
                    onTap: () => context.push(
                      AppRoutes.fieldDetail,
                      extra: f.title,   // passes field name e.g. 'Engineering'
                    ),
                    child: Container(
                      width: 110, height: 120,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: f.bg,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.06),
                              blurRadius: 6,
                              offset: const Offset(0, 2)),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(f.emoji,
                              style: const TextStyle(fontSize: 34)),
                          const SizedBox(height: 8),
                          Text(f.title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87)),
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

  // ── OPPORTUNITIES ─────────────────────────────────────────────────────────

  Widget _opportunitiesList(BuildContext context) {
    return SizedBox(
      height: 185,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _opportunities.length,
        itemBuilder: (_, i) {
          final o = _opportunities[i];
          return Container(
            width: 280,
            margin: const EdgeInsets.only(right: 14),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: context.colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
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
                  children: [
                    // Company logo placeholder
                    Container(
                      width: 36, height: 36,
                      decoration: BoxDecoration(
                        color: o.color.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      alignment: Alignment.center,
                      child: Text(o.company[0],
                          style: TextStyle(
                              color: o.color, fontWeight: FontWeight.bold)),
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
                          Text(o.company, style: context.textTheme.bodySmall),
                        ],
                      ),
                    ),
                    Icon(Icons.bookmark_border,
                        size: 18,
                        color: context.colorScheme.onBackground
                            .withOpacity(0.4)),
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
                    _chip(context, o.type, o.color.withOpacity(0.12), o.color),
                    const Spacer(),
                    Icon(Icons.calendar_today_outlined,
                        size: 11,
                        color: context.colorScheme.onBackground
                            .withOpacity(0.5)),
                    const SizedBox(width: 3),
                    Text(o.date, style: context.textTheme.bodySmall),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ── COMPETITIONS ──────────────────────────────────────────────────────────

  Widget _competitionsList(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _competitions.length,
        itemBuilder: (_, i) {
          final c = _competitions[i];
          return Container(
            width: 220,
            margin: const EdgeInsets.only(right: 14),
            decoration: BoxDecoration(
              color: c.bg,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 3)),
              ],
            ),
            child: Stack(
              children: [
                Center(
                    child: Text(c.icon,
                        style: const TextStyle(fontSize: 52))),
                Positioned(
                  bottom: 0, left: 0, right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.35),
                      borderRadius: const BorderRadius.only(
                          bottomLeft:  Radius.circular(16),
                          bottomRight: Radius.circular(16)),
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
          );
        },
      ),
    );
  }

  // ── COMMUNITY ─────────────────────────────────────────────────────────────

  Widget _communityList(BuildContext context) {
    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _communities.length,
        itemBuilder: (_, i) {
          final c = _communities[i];
          return Container(
            width: 270,
            margin: const EdgeInsets.only(right: 14),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: context.colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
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
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: c.color.withOpacity(0.15),
                      child: Text(c.name[0],
                          style: TextStyle(
                              color: c.color, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(c.name,
                          style: context.textTheme.labelLarge,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(c.desc,
                    style: context.textTheme.bodySmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis),
                const Spacer(),
                Row(
                  children: [
                    Icon(Icons.person_outline,
                        size: 13,
                        color: context.colorScheme.onBackground
                            .withOpacity(0.5)),
                    const SizedBox(width: 4),
                    Text('${c.members} Members',
                        style: context.textTheme.bodySmall),
                    const Spacer(),
                    _outlineBtn(context, 'Follow', () {}),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ── E LEARN SHORTS ────────────────────────────────────────────────────────

  Widget _shortsList(BuildContext context) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _shorts.length,
        itemBuilder: (_, i) {
          final s = _shorts[i];
          return Container(
            width: 220,
            margin: const EdgeInsets.only(right: 14),
            decoration: BoxDecoration(
              color: Colors.grey.shade900,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 3)),
              ],
            ),
            child: Stack(
              children: [
                Center(
                    child: Icon(Icons.play_circle_fill,
                        size: 52, color: Colors.red.shade600)),
                Positioned(
                  bottom: 0, left: 0, right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      borderRadius: const BorderRadius.only(
                          bottomLeft:  Radius.circular(16),
                          bottomRight: Radius.circular(16)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.title,
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13)),
                        Text(s.sub,
                            style: TextStyle(
                                color: Colors.grey.shade400, fontSize: 10),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ── CHALLENGES ────────────────────────────────────────────────────────────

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
          return Container(
            width: 270,
            margin: const EdgeInsets.only(right: 14),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: context.colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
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
                  width: 52, height: 52,
                  decoration: BoxDecoration(
                    color: c.color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.code, color: c.color, size: 26),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(c.title, style: context.textTheme.labelLarge),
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
          );
        },
      ),
    );
  }

  // ── MENTORS ───────────────────────────────────────────────────────────────

  Widget _mentorsList(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _mentors.length,
        itemBuilder: (_, i) {
          final m = _mentors[i];
          return Container(
            width: 270,
            margin: const EdgeInsets.only(right: 14),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: context.colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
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
                Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: context.colorScheme.surfaceVariant,
                      child: Text(m.name[0],
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: context.colorScheme.onBackground
                                  .withOpacity(0.5))),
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
                          Row(
                            children: [
                              const Icon(Icons.star,
                                  color: Colors.amber, size: 14),
                              Text(' ${m.rating}',
                                  style: context.textTheme.labelMedium),
                            ],
                          ),
                          Text(m.field, style: context.textTheme.bodySmall),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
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
                  ],
                ),
                const Spacer(),
                Row(
                  children: [
                    Icon(Icons.people_outline,
                        size: 13,
                        color: context.colorScheme.onBackground
                            .withOpacity(0.5)),
                    Text('  ${m.mentees} Mentees',
                        style: context.textTheme.bodySmall),
                    const Spacer(),
                    _filledBtn(context, 'View Profile', () {}),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ── QUIZ ──────────────────────────────────────────────────────────────────

  Widget _quizList(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _quizzes.length,
        itemBuilder: (_, i) {
          final q = _quizzes[i];
          return Container(
            width: 200,
            margin: const EdgeInsets.only(right: 14),
            decoration: BoxDecoration(
              color: q.bg,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 2)),
              ],
            ),
            child: Stack(
              children: [
                Center(
                    child: Icon(Icons.quiz,
                        size: 52,
                        color: Colors.white.withOpacity(0.15))),
                Positioned(
                  bottom: 0, left: 0, right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      borderRadius: const BorderRadius.only(
                          bottomLeft:  Radius.circular(16),
                          bottomRight: Radius.circular(16)),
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
          );
        },
      ),
    );
  }

  // ── TESTIMONIALS ──────────────────────────────────────────────────────────

  Widget _testimonialList(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _testimonials.length,
        itemBuilder: (_, i) {
          final t = _testimonials[i];
          return Container(
            width: 280,
            margin: const EdgeInsets.only(right: 14),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: context.colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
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
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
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
                          style: context.textTheme.labelLarge),
                    ),
                    const Icon(Icons.format_quote,
                        color: Colors.amber, size: 20),
                  ],
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: Text(t.text,
                      style: context.textTheme.bodySmall,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ── HELPERS ───────────────────────────────────────────────────────────────

  Widget _chip(BuildContext context, String label, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
          color: bg, borderRadius: BorderRadius.circular(20)),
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
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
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