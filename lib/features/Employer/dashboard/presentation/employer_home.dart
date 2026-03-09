import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Home',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
        useMaterial3: false,
      ),
      home: const EmployerHomeScreen(),
    );
  }
}

class SkeletonBanner extends StatelessWidget {
  const SkeletonBanner({super.key});
  @override
  Widget build(BuildContext context) =>
      ShimmerBox(width: 260, height: 140, radius: 16);
}

// ─── FadeIn ───────────────────────────────────────────────────────
class FadeInWidget extends StatefulWidget {
  final Widget child;
  final int delayMs;
  const FadeInWidget({super.key, required this.child, this.delayMs = 0});
  @override
  State<FadeInWidget> createState() => _FadeInWidgetState();
}

class _FadeInWidgetState extends State<FadeInWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _opacity;
  late Animation<Offset> _slide;
  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _opacity = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    Future.delayed(Duration(milliseconds: widget.delayMs), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: _opacity,
    child: SlideTransition(position: _slide, child: widget.child),
  );
}

// ═══════════════════════════════════════════════════════════════════
// ── Card Widgets (full-width versions for ViewAllScreen) ───────────
// ═══════════════════════════════════════════════════════════════════

// ─── Field Card (horizontal tile for ViewAll) ─────────────────────
class FieldCard extends StatefulWidget {
  final String label, emoji;
  final Color bg;
  final bool fullWidth;
  const FieldCard({
    super.key,
    required this.label,
    required this.emoji,
    required this.bg,
    this.fullWidth = false,
  });
  @override
  State<FieldCard> createState() => _FieldCardState();
}

class _FieldCardState extends State<FieldCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      lowerBound: 0.95,
      upperBound: 1.0,
      value: 1.0,
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
        child: Stack(
          children: [
            Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        _buildSearchBar(),
                        const SizedBox(height: 24),
                        _buildChooseYourField(),
                        const SizedBox(height: 24),
                        _buildAvailableCandidate(),
                        const SizedBox(height: 24),
                        _buildJobPost(),
                        const SizedBox(height: 24),
                        _buildCompetitions(),
                        const SizedBox(height: 24),
                        _buildCommunity(),
                        const SizedBox(height: 24),
                        _buildELearnEraShorts(),
                        const SizedBox(height: 24),
                        _buildChallenge(),
                        const SizedBox(height: 24),
                        _buildAvailableMentor(),
                        const SizedBox(height: 24),
                        _buildQuiz(),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            // Animated FAB Buttons
            _buildAnimatedFabs(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ═══════════════════════════════════════════════════════════════
  //  HEADER
  // ═══════════════════════════════════════════════════════════════
  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1565C0),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.menu, color: Colors.white, size: 28),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(width: 16),
              const Text(
                'Home',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.all(8),
                child: const Text('🔥', style: TextStyle(fontSize: 24)),
              ),
              const SizedBox(width: 12),
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.notifications_outlined,
                  color: Colors.white,
                  size: 28,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════
  //  SEARCH BAR
  // ═══════════════════════════════════════════════════════════════
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: const Color(0xFFD0D0D0), width: 1.5),
        ),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Search',
            hintStyle: const TextStyle(color: Color(0xFFA0A0A0), fontSize: 16),
            prefixIcon: const Icon(
              Icons.search,
              color: Color(0xFF1565C0),
              size: 24,
            ),
            suffixIcon: const Icon(
              Icons.mic,
              color: Color(0xFF666666),
              size: 24,
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 14,
            ),
          ),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════
  //  CHOOSE YOUR FIELD
  // ═══════════════════════════════════════════════════════════════
  Widget _buildChooseYourField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              SizedBox(
                width: 4,
                height: 24,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: Color(0xFF1565C0)),
                ),
              ),
              SizedBox(width: 12),
              Text(
                'Choose Your Field',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 180,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _buildFieldCard('Engineering', '🏗️', const Color(0xFFFFF3E0)),
              _buildFieldCard('AI/ML', '🧠', const Color(0xFFE8EAF6)),
              _buildFieldCard('Management', '🏢', const Color(0xFFFFF3E0)),
              _buildFieldCard('Computer / IT', '💻', const Color(0xFFE8EAF6)),
              _buildFieldCard('Science', '⚛️', const Color(0xFFFFF3E0)),
              _buildFieldCard('Finance', '💰', const Color(0xFFE8EAF6)),
            ],
          ),
        ),
      ],
    ),
  );
}

// ─── Competition Card ─────────────────────────────────────────────
class CompetitionCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool fullWidth;
  const CompetitionCard({
    super.key,
    required this.data,
    this.fullWidth = false,
  });
  @override
  Widget build(BuildContext context) {
    final color = Color(data['color'] as int);
    if (fullWidth) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [color.withOpacity(0.9), color.withOpacity(0.6)],
          ),
        ),
        child: Row(
          children: [
            Text(data['emoji'], style: const TextStyle(fontSize: 32)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    (data['label'] as String).toUpperCase(),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    data['label'],
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.8),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════
  //  AVAILABLE CANDIDATE
  // ═══════════════════════════════════════════════════════════════
  Widget _buildAvailableCandidate() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              const SizedBox(
                width: 4,
                height: 24,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: Color(0xFF1565C0)),
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Available Candidate',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'View All',
                  style: TextStyle(color: Color(0xFF1565C0), fontSize: 16),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 160,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _buildCandidateCard(
                'MBA in Marketing',
                'Ganesh Jadhav',
                'Marketing',
              ),
              _buildCandidateCard('MBA in Finance', 'Priya Sharma', 'Finance'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCandidateCard(String degree, String name, String field) {
    return Container(
      width: 320,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.person, size: 30, color: Colors.grey),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  degree,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  name,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.lightbulb_outline,
                      size: 18,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      field,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Color(0xFF1565C0),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.group, color: Colors.white, size: 24),
          ),
      ],
    ),
  );
}

  // Other section builders (JobPost, Competitions, etc.) - simplified for brevity
  Widget _buildJobPost() => _buildSection('Job Post', [
    _buildJobCard(
      'Laboratory assistant',
      'Maintaining...',
      '₹5000 - ₹8000',
      'K.T.H.M. College',
      'Part Time',
    ),
  ]);

  Widget _buildCompetitions() =>
      _buildSection('Competitions', [_buildCompetitionCard('HackaThon')]);

  Widget _buildCommunity() =>
      _buildSection('Community', [_buildCommunityCard()]);
  Widget _buildELearnEraShorts() =>
      _buildSection('E Learn Era Shorts', [_buildVideoCard('Machine Vision')]);
  Widget _buildChallenge() =>
      _buildSection('Challenge', [_buildChallengeCard()]);
  Widget _buildAvailableMentor() =>
      _buildSection('Available Mentor', [_buildMentorCard()]);
  Widget _buildQuiz() =>
      _buildSection('Quiz', [_buildQuizCard('My Fifth Quiz')]);

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              const SizedBox(
                width: 4,
                height: 24,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: Color(0xFF1565C0)),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                data['title'],
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                  color: Color(0xFF111111),
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'View All',
                  style: TextStyle(color: Color(0xFF1565C0), fontSize: 16),
                ),
                maxLines: fullWidth ? 3 : 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        if (fullWidth) const SizedBox(width: 8),
        if (fullWidth)
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 14,
            color: Color(0xFFCCCCCC),
          ),
      ],
    ),
  );
}

// ─── Mentor Card ──────────────────────────────────────────────────
class MentorCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool fullWidth;
  const MentorCard({super.key, required this.data, this.fullWidth = false});
  @override
  Widget build(BuildContext context) {
    final initials = (data['name'] as String)
        .split(' ')
        .take(2)
        .map((w) => w[0])
        .join();
    return Container(
      width: fullWidth ? double.infinity : 270,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F0FF),
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  initials,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                    color: kBlue,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data['name'],
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                        color: Color(0xFF111111),
                      ),
                    ),
                    Row(
                      children: [
                        const Text('⭐', style: TextStyle(fontSize: 12)),
                        const SizedBox(width: 2),
                        Text(
                          '${data['rating']}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                            color: Color(0xFF888888),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            data['area'],
            style: const TextStyle(fontSize: 11, color: Color(0xFF666666)),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.location_on, size: 16, color: Colors.grey),
              const SizedBox(width: 4),
              Text(
                data['exp'],
                style: const TextStyle(fontSize: 11, color: Color(0xFF555555)),
              ),
              const SizedBox(width: 12),
              const Text('💡', style: TextStyle(fontSize: 11)),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  'Skilled in ${data['skill']}…',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF555555),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFE3F2FD),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              type,
              style: const TextStyle(fontSize: 12, color: Color(0xFF1565C0)),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Quiz Card ────────────────────────────────────────────────────
class QuizBanner extends StatelessWidget {
  const QuizBanner({super.key});
  @override
  Widget build(BuildContext context) => Container(
    width: 260,
    height: 140,
    decoration: BoxDecoration(
      color: const Color(0xFF1E293B),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: ['Q', 'U', 'I', 'Z'].asMap().entries.map((e) {
        final colors = [
          const Color(0xFFFDE047),
          const Color(0xFFF87171),
          const Color(0xFFF87171),
          const Color(0xFF4ADE80),
        ];
        return Container(
          width: 44,
          height: 52,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: colors[e.key],
            borderRadius: BorderRadius.circular(6),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 0,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            e.value,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 22,
              color: Color(0xFF111111),
            ),
          ),
        );
      }).toList(),
    ),
  );
}

class QuizCard extends StatelessWidget {
  final Map<String, dynamic> data;
  const QuizCard({super.key, required this.data});
  @override
  Widget build(BuildContext context) {
    final color = Color(data['color'] as int);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.35),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey[300],
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Engineering Community',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'A space for all engineers: share concepts, clear doubts, col...',
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: Color(0xFF1565C0),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.group, color: Colors.white, size: 24),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.people, size: 18, color: Colors.grey),
              const SizedBox(width: 6),
              const Text(
                '9 Members',
                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),
              const Spacer(),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF4CAF50)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  'Unfollow',
                  style: TextStyle(color: Color(0xFF4CAF50)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _pill(String text) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.2),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 10,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

// ═══════════════════════════════════════════════════════════════════
// ── Section Header — now with onTap ───────────────────────────────
// ═══════════════════════════════════════════════════════════════════
class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onViewAll; // ✅ clickable callback

  const SectionHeader({super.key, required this.title, this.onViewAll});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Row(
        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.9),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.play_arrow,
                color: Colors.white,
                size: 32,
              ),
            ),
          ),
          const Spacer(),
          // ✅ Tappable "View All" with ripple
          GestureDetector(
            onTap: onViewAll,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: kBlue.withOpacity(0.08),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'View All',
                style: TextStyle(
                  fontSize: 12,
                  color: kBlue,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Bouncing FAB ─────────────────────────────────────────────────
class BouncingFab extends StatefulWidget {
  final Widget child;
  final Color background;
  final Color? borderColor;
  final double delay;
  final VoidCallback onTap;
  const BouncingFab({
    super.key,
    required this.child,
    required this.background,
    this.borderColor,
    this.delay = 0,
    required this.onTap,
  });
  @override
  State<BouncingFab> createState() => _BouncingFabState();
}

class _BouncingFabState extends State<BouncingFab>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _bounce;
  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );
    _bounce = Tween<double>(
      begin: 0,
      end: -4,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
    Future.delayed(Duration(milliseconds: (widget.delay * 1000).toInt()), () {
      if (mounted) _ctrl.repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _bounce,
    builder: (_, child) =>
        Transform.translate(offset: Offset(0, _bounce.value), child: child),
    child: GestureDetector(
      onTap: widget.onTap,
      child: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: widget.background,
          shape: BoxShape.circle,
          border: widget.borderColor != null
              ? Border.all(color: widget.borderColor!, width: 2)
              : null,
          boxShadow: [
            BoxShadow(
              color: widget.background == Colors.white
                  ? Colors.black.withOpacity(0.12)
                  : kBlue.withOpacity(0.45),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: widget.child,
      ),
    ),
  );
}

// ═══════════════════════════════════════════════════════════════════
// ✅ EmployerHome — clean, no inner bottom nav
// ═══════════════════════════════════════════════════════════════════
class EmployerHome extends StatefulWidget {
  const EmployerHome({super.key});
  @override
  State<EmployerHome> createState() => _EmployerHomeState();
}

class _EmployerHomeState extends State<EmployerHome> {
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 2200), () {
      if (mounted) setState(() => _loading = false);
    });
  }

  // ── Navigate to ViewAllScreen ────────────────────────────────────
  void _goToViewAll<T>({
    required String title,
    required List<T> items,
    required Widget Function(T) builder,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            ViewAllScreen<T>(title: title, items: items, itemBuilder: builder),
      ),
    );
  }

  Widget _hRow({required List<Widget> children}) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: const Color(0xFF1565C0),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'IT / Software / Coding',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 4),
                Text(
                  'This challenge is designed for students, freshers, and professionals...',
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                  maxLines: 3,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMentorCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey[300],
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'GAURAV PRADIP PATIL',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 16),
                        SizedBox(width: 4),
                        Text(
                          '5',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: Color(0xFF1565C0),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.group, color: Colors.white, size: 24),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.people, size: 18, color: Colors.grey),
              const SizedBox(width: 6),
              const Text('10 Mentees', style: TextStyle(fontSize: 14)),
              const Spacer(),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  'View Profile',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuizCard(String title) {
    return Container(
      width: 280,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: const Color(0xFF424242),
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════
  //  ANIMATED FAB BUTTONS
  // ═══════════════════════════════════════════════════════════════
  Widget _buildAnimatedFabs() {
    return Positioned(
      right: 16,
      bottom: 100,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Group FAB (animated)
          ScaleTransition(
            scale: _fabAnimation,
            child: FadeTransition(
              opacity: _fabAnimation,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: FloatingActionButton(
                  heroTag: 'groupFab',
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Group FAB pressed')),
                    );
                  },
                  backgroundColor: const Color(0xFF1565C0),
                  child: const Icon(Icons.group, color: Colors.white, size: 28),
                ),
              ),
            ),
          ),

          // Chat FAB (animated)
          ScaleTransition(
            scale: _fabAnimation,
            child: FadeTransition(
              opacity: _fabAnimation,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: FloatingActionButton(
                    heroTag: 'chatFab',
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Chat FAB pressed')),
                      );
                    },
                    backgroundColor: Colors.white,
                    elevation: 0,
                    child: const Text('🤖', style: TextStyle(fontSize: 28)),
                  ),
                ),
              ),
            ),
          ),

          // Main FAB (always visible, rotates when opened)
          AnimatedBuilder(
            animation: _fabAnimation,
            builder: (context, child) {
              return Transform.rotate(
                angle: _fabAnimation.value * math.pi / 4,
                child: FloatingActionButton(
                  heroTag: 'mainFab',
                  onPressed: _toggleFab,
                  backgroundColor: const Color(0xFF1565C0),
                  child: Icon(
                    _isFabOpen ? Icons.close : Icons.add,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════
  //  BOTTOM NAV
  // ═══════════════════════════════════════════════════════════════
  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1565C0),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      padding: const EdgeInsets.only(top: 12, bottom: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home, 'Home', 0),
          _buildNavItem(Icons.article_outlined, '', 1),
          const SizedBox(width: 56),
          _buildNavItem(Icons.work_outline, '', 3),
          _buildNavItem(Icons.person_outline, '', 4),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isSelected ? Colors.white : Colors.white60,
            size: 26,
          ),
          if (label.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.white60,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
