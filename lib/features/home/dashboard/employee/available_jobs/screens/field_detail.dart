// lib/features/authentication/presentation/field_detail.dart
//
// Opened when user taps any "Choose Your Field" card on Home Screen.
// 7 scrollable tabs — each lists data and navigates to existing screens
// already registered in app_router.dart.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// MAIN SCREEN
// ═══════════════════════════════════════════════════════════════════════════════

class OpportunitiesScreen extends StatefulWidget {
  final String fieldName;
  const OpportunitiesScreen({super.key, this.fieldName = ''});

  @override
  State<OpportunitiesScreen> createState() => _OpportunitiesScreenState();
}

class _OpportunitiesScreenState extends State<OpportunitiesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  static const _tabs = [
    'OPPORTUNITIES',
    'CHALLENGES',
    'MENTOR',
    'COMMUNITIES',
    'VOLUNTEERS',
    'COMPETITIONS',
    'PROJECTS',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(() => setState(() {})); // rebuild for filter icon
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Filter icon only shows on OPPORTUNITIES(0) and MENTOR(2)
  bool get _showFilter =>
      _tabController.index == 0 || _tabController.index == 2;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;

    return Scaffold(
      backgroundColor: scheme.background,
      body: Column(
        children: [
          // ── AppBar ──────────────────────────────────────────────────────────
          Container(
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              boxShadow: const [
                BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(0, 3)),
              ],
            ),
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 12,
              bottom: 16,
              left: 8,
              right: 8,
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => context.pop(),
                  icon: Image.asset(
                    AppAssets.arrowBack,
                    width: 24, height: 24,
                    color: scheme.onPrimary,
                    errorBuilder: (_, __, ___) =>
                        Icon(Icons.arrow_back, color: scheme.onPrimary, size: 24),
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Back To Home',
                    style: context.textTheme.titleLarge
                        ?.copyWith(color: scheme.onPrimary),
                  ),
                ),
                if (_showFilter)
                  IconButton(
                    onPressed: () {},
                    icon: Image.asset(
                      AppAssets.filter,
                      width: 22, height: 22,
                      color: scheme.onPrimary,
                      errorBuilder: (_, __, ___) =>
                          Icon(Icons.tune, color: scheme.onPrimary, size: 22),
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  )
                else
                  const SizedBox(width: 40),
              ],
            ),
          ),

          // ── Scrollable TabBar ────────────────────────────────────────────────
          Container(
            color: scheme.surface,
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              labelColor: scheme.primary,
              unselectedLabelColor: scheme.onSurface.withOpacity(0.45),
              labelStyle: const TextStyle(
                  fontWeight: FontWeight.w700, fontSize: 13),
              unselectedLabelStyle: const TextStyle(
                  fontWeight: FontWeight.w500, fontSize: 13),
              indicatorColor: scheme.primary,
              indicatorWeight: 2.5,
              indicatorSize: TabBarIndicatorSize.tab,
              dividerColor: Colors.grey.shade200,
              padding: EdgeInsets.zero,
              tabs: _tabs.map((t) => Tab(text: t)).toList(),
            ),
          ),

          // ── Tab Views ────────────────────────────────────────────────────────
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                _OpportunitiesTab(),   // → AppRoutes.opportunities (AvailableJobsScreen)
                _ChallengesTab(),      // → AppRoutes.challengeTypeList (ChallengeTypeListScreen)
                _MentorTab(),          // → AppRoutes.mentorDetail?name= (MentorDetailScreen)
                _CommunitiesTab(),     // → AppRoutes.communityList (CommunityListPage)
                _ComingSoonTab(),      // Volunteers — coming soon
                _CompetitionsTab(),   // → AppRoutes.competitions (CompetitionsScreen)
                _ComingSoonTab(),      // Projects — coming soon
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// TAB 1 — OPPORTUNITIES
// Tapping a card → AppRoutes.opportunities (AvailableJobsScreen)
// Tapping "View All" equivalent → same
// ═══════════════════════════════════════════════════════════════════════════════

class _OpportunitiesTab extends StatelessWidget {
  static const _jobs = [
    _OppData(
      title: 'Assistant',
      company: 'Honesty India Corporation Nashik',
      location: 'Nashik',
      date: '27 January 2026',
      type: 'Fresher',
      salary: '₹8,000 – 12,000 / month 💸',
      tags: ['Part Time', 'Onsite'],
    ),
    _OppData(
      title: 'CAD Operator',
      company: 'Navkar Technologies',
      location: 'Nashik',
      date: '27 January 2026',
      type: 'Intern',
      salary: 'Paid 💸',
      tags: ['Onsite'],
    ),
    _OppData(
      title: 'Flutter Developer',
      company: 'UVK technologies Pvt Ltd',
      location: 'Nashik',
      date: '31 January 2026',
      type: 'Intern',
      salary: '₹8,000 – ₹12,000 / month',
      tags: ['Onsite'],
    ),
  ];

  const _OpportunitiesTab();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      itemCount: _jobs.length,
      itemBuilder: (_, i) => _OppCard(data: _jobs[i]),
    );
  }
}

class _OppData {
  final String title, company, location, date, type, salary;
  final List<String> tags;
  const _OppData({
    required this.title, required this.company, required this.location,
    required this.date, required this.type, required this.salary,
    required this.tags,
  });
}

class _OppCard extends StatefulWidget {
  final _OppData data;
  const _OppCard({required this.data});
  @override
  State<_OppCard> createState() => _OppCardState();
}

class _OppCardState extends State<_OppCard> {
  bool _saved = false;

  Color _typeColor(String t) {
    switch (t.toLowerCase()) {
      case 'fresher': return const Color(0xFF2ECC71);
      case 'intern':  return const Color(0xFF2563EB);
      default:        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final d = widget.data;

    return GestureDetector(
      // Tap card → AvailableJobsScreen (full job list)
      onTap: () => context.push(AppRoutes.opportunities),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 8, offset: const Offset(0, 3))],
        ),
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──────────────────────────────────────────────────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // upX logo
                Container(
                  width: 52, height: 52,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                        colors: [Color(0xFF1565C0), Color(0xFF42A5F5)]),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Image.asset(
                      AppAssets.upexgenLogoClean,
                      width: 34, height: 34,
                      errorBuilder: (_, __, ___) => const Text('upX',
                          style: TextStyle(color: Colors.white,
                              fontWeight: FontWeight.bold, fontSize: 11)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(d.title,
                          style: context.textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text(d.company,
                          style: context.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurface.withOpacity(0.6))),
                    ],
                  ),
                ),
                // Bookmark — AppAssets.bookmark colored
                GestureDetector(
                  onTap: () => setState(() => _saved = !_saved),
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 6, top: 2),
                    child: Image.asset(
                      AppAssets.bookmark,
                      width: 22, height: 22,
                      color: _saved ? scheme.primary : Colors.grey.shade400,
                      errorBuilder: (_, __, ___) => Icon(
                        _saved ? Icons.bookmark : Icons.bookmark_border,
                        color: _saved ? scheme.primary : Colors.grey.shade400,
                        size: 22,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // ── Location ────────────────────────────────────────────────────
            Row(children: [
              Image.asset(AppAssets.locationSmall,
                  width: 14, height: 14,
                  color: scheme.onSurface.withOpacity(0.5),
                  errorBuilder: (_, __, ___) => Icon(Icons.location_on_outlined,
                      size: 14, color: scheme.onSurface.withOpacity(0.5))),
              const SizedBox(width: 4),
              Text(d.location,
                  style: context.textTheme.bodySmall
                      ?.copyWith(color: scheme.onSurface.withOpacity(0.55))),
            ]),
            const SizedBox(height: 4),

            // ── Date + type pill ────────────────────────────────────────────
            Row(children: [
              Text(d.date,
                  style: context.textTheme.bodySmall
                      ?.copyWith(color: scheme.onSurface.withOpacity(0.55))),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                decoration: BoxDecoration(
                    color: _typeColor(d.type),
                    borderRadius: BorderRadius.circular(20)),
                child: Text(d.type,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 12,
                        fontWeight: FontWeight.w600)),
              ),
            ]),
            const SizedBox(height: 10),

            // ── Salary + tags ───────────────────────────────────────────────
            Wrap(
              spacing: 8, runSpacing: 6,
              children: [
                _Pill(d.salary),
                ...d.tags.map((t) => _Pill(t)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// TAB 2 — CHALLENGES
// Tapping a card → AppRoutes.challengeTypeList (ChallengeTypeListScreen)
// ═══════════════════════════════════════════════════════════════════════════════

class _ChallengesTab extends StatelessWidget {
  static const _items = [
    _ChalData(
      title: 'IT / Software / Coding',
      desc: 'This challenge is designed for students, freshers, and professionals '
          'who want to test, improve, and showcase their coding and software development skills.\n...',
    ),
    _ChalData(
      title: 'Electrical & Electronic',
      desc: 'Challenges focused on electrical systems, electronic components, circuit design, '
          'troubleshooting, safety practices, and efficient power usage in industrial or practical environments.',
    ),
    _ChalData(
      title: 'Mechanical / Automotive',
      desc: 'This challenge is designed for students, freshers, and professionals in the '
          'Mechanical and Automotive engineering domain who want to test, improve, and showcase '
          'their technical skills, problem-solving abilitie...',
    ),
    _ChalData(
      title: 'Aviation / Defence',
      desc: 'Challenges aimed at maintaining product or service quality through inspections, '
          'testing, compliance with standards, defect reduction, and continuous improvement.',
    ),
  ];

  const _ChallengesTab();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      itemCount: _items.length,
      itemBuilder: (_, i) {
        final d = _items[i];
        final scheme = context.colorScheme;
        return GestureDetector(
          // → ChallengeTypeListScreen
          onTap: () => context.push(AppRoutes.challengeTypeList),
          child: Container(
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(
                  color: Colors.black.withOpacity(0.07),
                  blurRadius: 8, offset: const Offset(0, 3))],
            ),
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Thumbnail — uses AppAssets.challenge
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    AppAssets.challenge,
                    width: 72, height: 72, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 72, height: 72,
                      decoration: BoxDecoration(
                        color: scheme.primary.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.code, color: scheme.primary, size: 32),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(d.title,
                          style: context.textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 8),
                      Text(d.desc,
                          style: context.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurface.withOpacity(0.65)),
                          maxLines: 5,
                          overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ChalData {
  final String title, desc;
  const _ChalData({required this.title, required this.desc});
}

// ═══════════════════════════════════════════════════════════════════════════════
// TAB 3 — MENTOR
// Card taps → AppRoutes.mentorDetail?name= (MentorDetailScreen)
// ═══════════════════════════════════════════════════════════════════════════════

class _MentorTab extends StatelessWidget {
  static const _mentors = [
    _MData(
      name: 'Pradipkumar Rane',
      rating: 5.0,
      field: 'Closures',
      exp: '23 year.',
      edu: 'Design and Development of BIW components',
      mentees: 27,
    ),
    _MData(
      name: 'Dr Karthick Jayaram',
      rating: 5.0,
      field: 'Automotive, Mechanical, Industrial, IT',
      exp: '22 Years',
      edu: 'Program Management, Career Coach, Counselling, Talent Develop...',
      mentees: 18,
    ),
    _MData(
      name: 'Vikrant Husale',
      rating: 5.0,
      field: 'AI, ML, WEB AND MOBILE APP, IOT 4, INDUSTRIAL IT SOLUTIONS',
      exp: '15',
      edu: 'AI, ML, WEB AND MOBILE APP, IOT 4, INDUSTRIAL IT SOLUTIONS',
      mentees: 18,
    ),
  ];

  const _MentorTab();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      itemCount: _mentors.length,
      itemBuilder: (_, i) => _MentorCard(data: _mentors[i]),
    );
  }
}

class _MData {
  final String name, field, exp, edu;
  final double rating;
  final int mentees;
  const _MData({
    required this.name, required this.rating, required this.field,
    required this.exp, required this.edu, required this.mentees,
  });
}

class _MentorCard extends StatelessWidget {
  final _MData data;
  const _MentorCard({required this.data});

  void _goToDetail(BuildContext context) {
    // → MentorDetailScreen(mentorName: name) via query param
    context.push(
      Uri(path: AppRoutes.mentorDetail,
          queryParameters: {'name': data.name}).toString(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;

    return GestureDetector(
      onTap: () => _goToDetail(context),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 8, offset: const Offset(0, 3))],
        ),
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Top row: photo + name + rating + field ───────────────────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar — initials (no network photo in demo)
                Container(
                  width: 64, height: 64,
                  decoration: BoxDecoration(
                    color: scheme.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: scheme.outline.withOpacity(0.2)),
                  ),
                  child: Center(
                    child: Text(data.name[0],
                        style: TextStyle(
                            color: scheme.primary, fontSize: 26,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(data.name,
                          style: context.textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Row(children: [
                        const Icon(Icons.star, color: Colors.amber, size: 16),
                        const SizedBox(width: 4),
                        Text('${data.rating}',
                            style: context.textTheme.labelMedium
                                ?.copyWith(fontWeight: FontWeight.w700)),
                      ]),
                      const SizedBox(height: 4),
                      Text(data.field,
                          style: context.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurface.withOpacity(0.6)),
                          maxLines: 2, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // ── Exp + Education ──────────────────────────────────────────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(AppAssets.baselineWork24,
                    width: 15, height: 15,
                    color: scheme.onSurface.withOpacity(0.55),
                    errorBuilder: (_, __, ___) => Icon(Icons.work_outline,
                        size: 15, color: scheme.onSurface.withOpacity(0.55))),
                const SizedBox(width: 6),
                Text('${data.exp}',
                    style: context.textTheme.bodySmall),
                const SizedBox(width: 12),
                Image.asset(AppAssets.education,
                    width: 15, height: 15,
                    color: scheme.onSurface.withOpacity(0.55),
                    errorBuilder: (_, __, ___) => Icon(Icons.lightbulb_outline,
                        size: 15, color: scheme.onSurface.withOpacity(0.55))),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(data.edu,
                      style: context.textTheme.bodySmall
                          ?.copyWith(fontWeight: FontWeight.w600),
                      maxLines: 2, overflow: TextOverflow.ellipsis),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // ── Mentees + View Profile button ────────────────────────────────
            Row(children: [
              Image.asset(AppAssets.baselinePerson24,
                  width: 15, height: 15,
                  color: scheme.onSurface.withOpacity(0.55),
                  errorBuilder: (_, __, ___) => Icon(Icons.person_outline,
                      size: 15, color: scheme.onSurface.withOpacity(0.55))),
              const SizedBox(width: 6),
              Text('${data.mentees} Mentees',
                  style: context.textTheme.bodySmall),
              const Spacer(),
              GestureDetector(
                onTap: () => _goToDetail(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Text('View Profile',
                      style: TextStyle(
                          color: scheme.onPrimary,
                          fontWeight: FontWeight.w600,
                          fontSize: 13)),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// TAB 4 — COMMUNITIES
// Tapping chevron / card → AppRoutes.communityDetail (SubCommunityListPage)
// Follow button → stays on screen (local toggle)
// ═══════════════════════════════════════════════════════════════════════════════

class _CommunitiesTab extends StatelessWidget {
  static const _communities = [
    _ComData(
      name: 'Engineering Community',
      desc: 'A space for all engineers: share concepts, clear doubts, collaborate on projects & a...',
      members: 10,
    ),
    _ComData(
      name: 'Tech & Coding Community',
      desc: 'Web/App dev, AI/ML, cybersecurity, DSA & hackathon updates + GitHub showcase ...',
      members: 10,
    ),
    _ComData(
      name: 'Management & Business Community',
      desc: 'BBA/MBA students & entrepreneurs discussing startups, marketing, finance ...',
      members: 4,
    ),
    _ComData(
      name: 'Study Abroad Community',
      desc: 'For IELTS/TOEFL/SAT prep, visa guidance, country groups, scholarship support & u...',
      members: 4,
    ),
    _ComData(
      name: 'Skill-Building Community',
      desc: 'Communication, leadership, confidence, productivity & mindset improvement ch...',
      members: 6,
    ),
  ];

  const _CommunitiesTab();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      itemCount: _communities.length,
      itemBuilder: (_, i) => _CommunityCard(data: _communities[i]),
    );
  }
}

class _ComData {
  final String name, desc;
  final int members;
  const _ComData({required this.name, required this.desc, required this.members});
}

class _CommunityCard extends StatefulWidget {
  final _ComData data;
  const _CommunityCard({required this.data});
  @override
  State<_CommunityCard> createState() => _CommunityCardState();
}

class _CommunityCardState extends State<_CommunityCard> {
  bool _following = false;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final d = widget.data;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 8, offset: const Offset(0, 3))],
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Community thumbnail — AppAssets.community
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  AppAssets.community,
                  width: 64, height: 64, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 64, height: 64,
                    decoration: BoxDecoration(
                      color: scheme.primary.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(child: Text(d.name[0],
                        style: TextStyle(color: scheme.primary,
                            fontSize: 24, fontWeight: FontWeight.bold))),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(d.name,
                              style: context.textTheme.titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w700)),
                        ),
                        // Chevron → SubCommunityListPage
                        GestureDetector(
                          onTap: () => context.push(AppRoutes.communityDetail),
                          child: Container(
                            width: 30, height: 30,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: scheme.outline.withOpacity(0.4)),
                            ),
                            child: Icon(Icons.chevron_right,
                                size: 18,
                                color: scheme.onSurface.withOpacity(0.5)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(d.desc,
                        style: context.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurface.withOpacity(0.6)),
                        maxLines: 2, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(children: [
            Image.asset(AppAssets.baselinePerson24,
                width: 15, height: 15,
                color: scheme.onSurface.withOpacity(0.55),
                errorBuilder: (_, __, ___) => Icon(Icons.person_outline,
                    size: 15, color: scheme.onSurface.withOpacity(0.55))),
            const SizedBox(width: 6),
            Text('${d.members} Members',
                style: context.textTheme.bodySmall),
            const Spacer(),
            // Follow button — local toggle
            GestureDetector(
              onTap: () => setState(() => _following = !_following),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
                decoration: BoxDecoration(
                  color: _following ? Colors.grey.shade300 : scheme.primary,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                  _following ? 'Following' : 'Follow',
                  style: TextStyle(
                      color: _following
                          ? scheme.onSurface.withOpacity(0.7)
                          : scheme.onPrimary,
                      fontWeight: FontWeight.w600,
                      fontSize: 13),
                ),
              ),
            ),
          ]),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// TAB 5 / 7 — COMING SOON (Volunteers & Projects)
// Uses AppAssets.comingSoon
// ═══════════════════════════════════════════════════════════════════════════════

class _ComingSoonTab extends StatelessWidget {
  const _ComingSoonTab();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        AppAssets.comingSoon,
        width: 280,
        errorBuilder: (_, __, ___) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.hourglass_empty,
                size: 80,
                color: context.colorScheme.primary.withOpacity(0.25)),
            const SizedBox(height: 16),
            Text('Coming soon !',
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: context.colorScheme.onSurface.withOpacity(0.35))),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// TAB 6 — COMPETITIONS
// Tapping card → AppRoutes.competitions (CompetitionsScreen)
// ═══════════════════════════════════════════════════════════════════════════════

class _CompetitionsTab extends StatelessWidget {
  static const _items = [
    _CompData(title: 'HackaThon',     asset: AppAssets.hackathon),
    _CompData(title: 'CAD WAR',       asset: AppAssets.hackathon),
    _CompData(title: 'EVThon',        asset: AppAssets.hackathon),
    _CompData(title: 'Design Battle', asset: AppAssets.hackathon),
  ];

  const _CompetitionsTab();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      itemCount: _items.length,
      itemBuilder: (_, i) {
        final d = _items[i];
        return GestureDetector(
          // → CompetitionsScreen
          onTap: () => context.push(AppRoutes.competitions),
          child: Container(
            margin: const EdgeInsets.only(bottom: 14),
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(
                  color: Colors.black.withOpacity(0.12),
                  blurRadius: 10, offset: const Offset(0, 4))],
            ),
            clipBehavior: Clip.hardEdge,
            child: Stack(
              children: [
                // Full-width background image
                Positioned.fill(
                  child: Image.asset(
                    d.asset,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: const Color(0xFF1565C0),
                      child: Center(
                        child: Text(d.title,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 28,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
                ),
                // Bottom label overlay
                Positioned(
                  bottom: 0, left: 0, right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    color: Colors.black.withOpacity(0.45),
                    child: Text(d.title,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CompData {
  final String title, asset;
  const _CompData({required this.title, required this.asset});
}

// ═══════════════════════════════════════════════════════════════════════════════
// SHARED OUTLINE PILL
// ═══════════════════════════════════════════════════════════════════════════════

class _Pill extends StatelessWidget {
  final String label;
  const _Pill(this.label);

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: scheme.outline.withOpacity(0.45)),
      ),
      child: Text(label,
          style: TextStyle(fontSize: 12,
              color: scheme.onSurface.withOpacity(0.7))),
    );
  }
}