// lib/features/home/presentation/screens/employer_home_screen.dart
//
// Employer Home — same sections as Intern EXCEPT:
//  • Search bar below AppBar
//  • "Available Candidate" instead of "Available Opportunities"
//  • Floating Network + Chat speed-dial buttons (right side)
// No Scaffold — AppShell owns it.

import 'package:flutter/material.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/widgets/AppShell/appshell.dart';

// ─────────────────────────────────────────────
// LOCAL DATA MODELS
// ─────────────────────────────────────────────

class _Field {
  final String title, imagePath;
  final Color  bg;
  const _Field(this.title, this.imagePath, this.bg);
}

class _Candidate {
  final String name, qualification, skills, imagePath;
  const _Candidate(this.name, this.qualification, this.skills, this.imagePath);
}

class _Competition {
  final String title, imagePath;
  final Color  bg;
  const _Competition(this.title, this.imagePath, this.bg);
}

class _Community {
  final String name, desc, imagePath;
  final int    members;
  const _Community(this.name, this.desc, this.imagePath, this.members);
}

class _Short {
  final String title, sub, imagePath;
  const _Short(this.title, this.sub, this.imagePath);
}

class _Challenge {
  final String title, desc;
  final Color  iconBg;
  const _Challenge(this.title, this.desc, this.iconBg);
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
// EMPLOYER HOME SCREEN
// ─────────────────────────────────────────────

class EmployerHomeScreen extends StatefulWidget {
  const EmployerHomeScreen({super.key});

  @override
  State<EmployerHomeScreen> createState() => _EmployerHomeScreenState();
}

class _EmployerHomeScreenState extends State<EmployerHomeScreen>
    with SingleTickerProviderStateMixin {

  bool _speedDialOpen = false;
  late final AnimationController _dialCtrl;
  late final Animation<double>   _dialAnim;

  // ── static data ──────────────────────────────────────────────────────────

  static const _fields = [
    _Field('Engineering',   '', Color(0xFFFFF3E0)),
    _Field('AI/ML',         '', Color(0xFFEDE7F6)),
    _Field('Management',    '', Color(0xFFFFF8E1)),
    _Field('Computer / IT', '', Color(0xFFE8EAF6)),
    _Field('Science',       '', Color(0xFFE8F5E9)),
    _Field('Finance',       '', Color(0xFFFFF9C4)),
  ];

  static const _fieldEmojis = ['⚙️', '🧠', '💼', '💻', '⚛️', '💰'];

  static const _candidates = [
    _Candidate(
      'MBA in Human Resource Management HRM',
      'Amruta Vilas Kajale',
      'Communication skill, problem solving',
      '',
    ),
    _Candidate(
      'AUTO Creative Designer',
      'Rahul Sharma',
      'Creativity, Figma, Adobe XD',
      '',
    ),
  ];

  static const _competitions = [
    _Competition('HackaThon',     '', Color(0xFF1565C0)),
    _Competition('CAD WAR',       '', Color(0xFF6A1B9A)),
    _Competition('Design Battle', '', Color(0xFF2E7D32)),
  ];

  static const _communities = [
    _Community('Engineering Community',
        'A space for all engineers: share concepts, clear doubts...', '', 8),
    _Community('CS Community',
        'Connect with CS students and professionals worldwide...',    '', 3),
    _Community('AI/ML Hub',
        'Explore, learn, and grow in artificial intelligence...',     '', 12),
  ];

  static const _shorts = [
    _Short('Machine Vision',    'Leveraging Industry 4.0 Applications', ''),
    _Short('Assembly Language', 'Leveraging Industry 4.0 (IOT & ML)',   ''),
    _Short('Deep Learning 101', 'A beginner guide to neural networks',   ''),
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
    _Mentor('Pradipkumar Rane', 5.0, 'Closures',    23, 'Design and Develop...', 27),
    _Mentor('Rahul Sharma',     4.5, 'Engineering', 22, 'M.Tech',                18),
    _Mentor('Priya Verma',      4.8, 'AI/ML',       10, 'PhD',                   32),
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

  // ── lifecycle ─────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _dialCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
    _dialAnim = CurvedAnimation(parent: _dialCtrl, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _dialCtrl.dispose();
    super.dispose();
  }

  void _toggleDial() {
    setState(() => _speedDialOpen = !_speedDialOpen);
    _speedDialOpen ? _dialCtrl.forward() : _dialCtrl.reverse();
  }

  // ── BUILD ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // ── Main scrollable content ──────────────────────────────────────────
        Column(
          children: [
            _buildAppBar(context),
            _buildSearchBar(context),
            Expanded(
              child: ColoredBox(
                color: context.colorScheme.background,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      _header(context, 'Choose Your Field', null),
                      const SizedBox(height: 12),
                      _fieldsGrid(context),
                      const SizedBox(height: 24),
                      _header(context, 'Available Candidate', 'View All'),
                      const SizedBox(height: 12),
                      _candidateList(context),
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
        ),

        // ── Speed dial overlay (tap anywhere to close) ───────────────────────
        if (_speedDialOpen)
          GestureDetector(
            onTap: _toggleDial,
            child: Container(color: Colors.transparent),
          ),

        // ── Speed dial buttons (right side, above bottom nav) ────────────────
        Positioned(
          right: 12,
          bottom: 80,
          child: FadeTransition(
            opacity: _dialAnim,
            child: ScaleTransition(
              scale: _dialAnim,
              alignment: Alignment.bottomRight,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _speedDialItem(
                    context,
                    icon: Icons.people,
                    label: 'Network',
                    onTap: () {
                      _toggleDial();
                      // context.go(AppRoutes.internNetwork);
                    },
                  ),
                  const SizedBox(height: 12),
                  _speedDialItem(
                    context,
                    icon: Icons.chat_bubble_outline,
                    label: 'Chat',
                    onTap: () {
                      _toggleDial();
                      // context.go(AppRoutes.chatList);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ── APP BAR ───────────────────────────────────────────────────────────────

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
          // Flame with streak badge
          Stack(
            clipBehavior: Clip.none,
            children: [
              const Text('🔥', style: TextStyle(fontSize: 22)),
              Positioned(
                top: -6, right: -8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade600,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text('2',
                      style: TextStyle(
                          color: scheme.onPrimary,
                          fontWeight: FontWeight.bold,
                          fontSize: 10)),
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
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
                Text('80',
                    style: TextStyle(
                        color: scheme.onPrimary,
                        fontWeight: FontWeight.bold,
                        fontSize: 13)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Bell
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
  }

  // ── SEARCH BAR ────────────────────────────────────────────────────────────

  Widget _buildSearchBar(BuildContext context) {
    return Container(
      color: context.colorScheme.background,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: context.colorScheme.surface,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.07),
                blurRadius: 8,
                offset: const Offset(0, 2)),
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
                decoration: InputDecoration(
                  hintText: 'Search',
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
            const SizedBox(width: 14),
          ],
        ),
      ),
    );
  }

  // ── SECTION HEADER ────────────────────────────────────────────────────────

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
              onTap: () {},
              child: Text(action,
                  style: context.textTheme.labelLarge
                      ?.copyWith(color: context.colorScheme.primary)),
            ),
        ],
      ),
    );
  }

  // ── FIELDS GRID ───────────────────────────────────────────────────────────

  Widget _fieldsGrid(BuildContext context) {
    final rows = [
      List.generate(3, (i) => i),
      List.generate(3, (i) => i + 3),
    ];
    return SizedBox(
      height: 272,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: rows.map((rowIdxs) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: rowIdxs.map((i) {
                  final f = _fields[i];
                  return Container(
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
                        Text(_fieldEmojis[i],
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
                  );
                }).toList(),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // ── AVAILABLE CANDIDATE ───────────────────────────────────────────────────

  Widget _candidateList(BuildContext context) {
    return SizedBox(
      height: 130,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        itemCount: _candidates.length,
        itemBuilder: (_, i) {
          final c = _candidates[i];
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
                    blurRadius: 10,
                    offset: const Offset(0, 3)),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar
                Container(
                  width: 52, height: 52,
                  decoration: BoxDecoration(
                    color: context.colorScheme.surfaceVariant,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: Text(c.name[0],
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: context.colorScheme.primary)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c.name,
                          style: context.textTheme.labelLarge,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 4),
                      Text(c.qualification,
                          style: context.textTheme.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 4),
                      Row(
                        children: [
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
                        ],
                      ),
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

  // ── COMPETITIONS ──────────────────────────────────────────────────────────

  Widget _competitionsList(BuildContext context) {
    const competitionEmojis = ['🏆', '🖥️', '🎨'];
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
                    child: Text(competitionEmojis[i],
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
    const colors = [Color(0xFF1565C0), Color(0xFF6A1B9A), Color(0xFF00695C)];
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
                      backgroundColor: colors[i].withOpacity(0.15),
                      child: Text(c.name[0],
                          style: TextStyle(
                              color: colors[i],
                              fontWeight: FontWeight.bold)),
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
                    color: c.iconBg.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.code, color: c.iconBg, size: 26),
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
                    const SizedBox(width: 8),
                    Icon(Icons.design_services_outlined,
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
                            style: context.textTheme.labelLarge)),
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

  // ── SPEED DIAL ITEM ───────────────────────────────────────────────────────

  Widget _speedDialItem(
      BuildContext context, {
        required IconData icon,
        required String label,
        required VoidCallback onTap,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: context.colorScheme.surface,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 4)),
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

  // ── HELPERS ───────────────────────────────────────────────────────────────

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