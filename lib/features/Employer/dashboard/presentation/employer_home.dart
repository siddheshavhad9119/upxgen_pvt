import 'package:flutter/material.dart';
import 'dart:async';
import 'package:upxgen/features/Employer/dashboard/presentation/aviailable_candidate_view_all/prsentation/aviailable_candidate_view_all.dart';
import 'package:upxgen/core/routing/app_router.dart';

// ─── Colors ───────────────────────────────────────────────────────
const kBlue = Color(0xFF1A56DB);
const kBg = Color(0xFFF1F4F8);
const kShimmerBase = Color(0xFFE8EDF2);
const kShimmerHigh = Color(0xFFF5F7FA);

// ─── Data ─────────────────────────────────────────────────────────
const fields = [
  {'label': 'Engineering', 'emoji': '⚙️', 'bg': 0xFFFFF8EE},
  {'label': 'AI/ML', 'emoji': '🧠', 'bg': 0xFFEEF2FF},
  {'label': 'Management', 'emoji': '💼', 'bg': 0xFFFFF4E8},
  {'label': 'Computer/IT', 'emoji': '💻', 'bg': 0xFFF0F0F8},
  {'label': 'Science', 'emoji': '⚗️', 'bg': 0xFFEEFAF4},
  {'label': 'Finance', 'emoji': '💰', 'bg': 0xFFFFFBE8},
];
const candidates = [
  {'name': 'Ganesh Jadhav', 'degree': 'MBA in Marketing', 'field': 'Marketing'},
  {
    'name': 'Priya Sharma',
    'degree': 'B.Tech in Computer Sci',
    'field': 'Software',
  },
  {
    'name': 'Rahul Mehta',
    'degree': 'BCA in Data Science',
    'field': 'Analytics',
  },
  {'name': 'Sneha Patil', 'degree': 'MBA in Finance', 'field': 'Finance'},
];
const jobs = [
  {
    'title': 'Laboratory Assistant',
    'desc':
        'Maintaining laboratory instruments and assisting in research activities.',
    'pay': '₹5000 – ₹8000',
    'loc': 'K.T.H.M. College, Nashik',
    'type': 'Part Time',
  },
  {
    'title': 'React Developer',
    'desc': 'Build modern web applications using React and TypeScript.',
    'pay': '₹20k – ₹35k',
    'loc': 'Remote',
    'type': 'Full Time',
  },
  {
    'title': 'UI/UX Designer',
    'desc': 'Design intuitive user interfaces for mobile and web apps.',
    'pay': '₹18k – ₹30k',
    'loc': 'Pune, Maharashtra',
    'type': 'Full Time',
  },
  {
    'title': 'Data Analyst',
    'desc': 'Analyse datasets and create reports for business decisions.',
    'pay': '₹15k – ₹25k',
    'loc': 'Mumbai',
    'type': 'Full Time',
  },
];
const competitions = [
  {'label': 'HackaThon', 'emoji': '🏆', 'color': 0xFF2563EB},
  {'label': 'CAD Design', 'emoji': '📐', 'color': 0xFF7C3AED},
  {'label': 'Quiz Bowl', 'emoji': '🧠', 'color': 0xFF059669},
  {'label': 'Pitch Deck', 'emoji': '📊', 'color': 0xFFDC2626},
];
const communities = [
  {
    'label': 'Engineering Community',
    'desc': 'A space for all engineers: share concepts, clear doubts,…',
  },
  {
    'label': 'AI/ML Enthusiasts',
    'desc': 'Discuss the latest in machine learning and AI research…',
  },
  {
    'label': 'Finance Hub',
    'desc': 'Connect with finance professionals and students…',
  },
  {
    'label': 'Design Minds',
    'desc': 'Share design inspiration, get feedback, and grow…',
  },
];
const challenges = [
  {
    'title': 'IT / Software / Coding',
    'desc':
        'Designed for students, freshers, and professionals who want to test, improve, and showcase their coding and software development skills.',
  },
  {
    'title': 'Data Science Challenge',
    'desc':
        'Test your skills in Python, ML models, and data visualization. Open to all experience levels.',
  },
  {
    'title': 'UI/UX Design Sprint',
    'desc':
        'Create a high-fidelity prototype for a given brief within 48 hours. Best designs win prizes.',
  },
];
const mentors = [
  {
    'name': 'Gaurav Pradip Patil',
    'rating': 5,
    'area': 'Company Law',
    'exp': '4-5 Years',
    'skill': 'startup law',
    'mentees': 10,
  },
  {
    'name': 'Anita Desai',
    'rating': 4,
    'area': 'Finance',
    'exp': '6+ Years',
    'skill': 'investment',
    'mentees': 7,
  },
  {
    'name': 'Rohan Kulkarni',
    'rating': 5,
    'area': 'Product Management',
    'exp': '8 Years',
    'skill': 'product strategy',
    'mentees': 15,
  },
  {
    'name': 'Priyanka Shah',
    'rating': 4,
    'area': 'Digital Marketing',
    'exp': '5 Years',
    'skill': 'growth hacking',
    'mentees': 9,
  },
];
const quizzes = [
  {
    'label': 'General Knowledge',
    'questions': 20,
    'time': '10 min',
    'color': 0xFF1E293B,
  },
  {
    'label': 'Aptitude Test',
    'questions': 30,
    'time': '15 min',
    'color': 0xFF1D4ED8,
  },
  {
    'label': 'Coding Basics',
    'questions': 25,
    'time': '20 min',
    'color': 0xFF7C3AED,
  },
  {
    'label': 'Finance Fundamentals',
    'questions': 15,
    'time': '8 min',
    'color': 0xFF065F46,
  },
];

// ═══════════════════════════════════════════════════════════════════
// ── Shimmer ────────────────────────────────────────────────────────
// ═══════════════════════════════════════════════════════════════════
class ShimmerBox extends StatefulWidget {
  final double width, height, radius;
  const ShimmerBox({
    super.key,
    required this.width,
    required this.height,
    this.radius = 10,
  });
  @override
  State<ShimmerBox> createState() => _ShimmerBoxState();
}

class _ShimmerBoxState extends State<ShimmerBox>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;
  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
    _anim = Tween<double>(
      begin: -1.5,
      end: 1.5,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _anim,
    builder: (_, __) => Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.radius),
        gradient: LinearGradient(
          begin: Alignment(_anim.value - 1, 0),
          end: Alignment(_anim.value + 1, 0),
          colors: const [kShimmerBase, kShimmerHigh, kShimmerBase],
        ),
      ),
    ),
  );
}

// ─── Skeletons ────────────────────────────────────────────────────
class SkeletonFieldCard extends StatelessWidget {
  const SkeletonFieldCard({super.key});
  @override
  Widget build(BuildContext context) => Container(
    width: 110,
    height: 120,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6),
      ],
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ShimmerBox(width: 56, height: 56, radius: 12),
        const SizedBox(height: 10),
        ShimmerBox(width: 70, height: 12),
      ],
    ),
  );
}

class SkeletonHCard extends StatelessWidget {
  final double height;
  const SkeletonHCard({super.key, this.height = 90});
  @override
  Widget build(BuildContext context) => Container(
    width: 265,
    height: height,
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
      ],
    ),
    child: Row(
      children: [
        ShimmerBox(width: 52, height: 52, radius: 10),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ShimmerBox(width: 120, height: 12),
              const SizedBox(height: 8),
              ShimmerBox(width: 90, height: 10),
              const SizedBox(height: 8),
              ShimmerBox(width: 70, height: 10),
            ],
          ),
        ),
      ],
    ),
  );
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
    if (widget.fullWidth) {
      // Full-width tile for ViewAllScreen
      return GestureDetector(
        onTapDown: (_) => _ctrl.reverse(),
        onTapUp: (_) => _ctrl.forward(),
        onTapCancel: () => _ctrl.forward(),
        child: ScaleTransition(
          scale: _ctrl,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: widget.bg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.black.withOpacity(0.05)),
            ),
            child: Row(
              children: [
                Text(widget.emoji, style: const TextStyle(fontSize: 36)),
                const SizedBox(width: 16),
                Text(
                  widget.label,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF333333),
                  ),
                ),
                const Spacer(),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 14,
                  color: Colors.black.withOpacity(0.3),
                ),
              ],
            ),
          ),
        ),
      );
    }
    // Original compact card
    return GestureDetector(
      onTapDown: (_) => _ctrl.reverse(),
      onTapUp: (_) => _ctrl.forward(),
      onTapCancel: () => _ctrl.forward(),
      child: ScaleTransition(
        scale: _ctrl,
        child: Container(
          width: 110,
          height: 120,
          decoration: BoxDecoration(
            color: widget.bg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.black.withOpacity(0.05)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(widget.emoji, style: const TextStyle(fontSize: 34)),
              const SizedBox(height: 8),
              Text(
                widget.label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF333333),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Candidate Card ───────────────────────────────────────────────
class CandidateCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool fullWidth;
  const CandidateCard({super.key, required this.data, this.fullWidth = false});
  @override
  Widget build(BuildContext context) => Container(
    width: fullWidth ? double.infinity : 265,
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
    child: Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: kBlue,
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: Text(
            data['name'][0],
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 20,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                data['degree'],
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                  color: Color(0xFF111111),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                data['name'],
                style: const TextStyle(fontSize: 12, color: Color(0xFF666666)),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  const Text('💡', style: TextStyle(fontSize: 12)),
                  const SizedBox(width: 4),
                  Text(
                    data['field'],
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF888888),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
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

// ─── Job Card ─────────────────────────────────────────────────────
class JobCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool fullWidth;
  const JobCard({super.key, required this.data, this.fullWidth = false});
  @override
  Widget build(BuildContext context) => Container(
    width: fullWidth ? double.infinity : 275,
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
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFFE0E7FF),
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: const Text('📋', style: TextStyle(fontSize: 22)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data['title'],
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                      color: Color(0xFF111111),
                    ),
                  ),
                  Text(
                    data['desc'],
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF888888),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFFF0F4FF),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                data['pay'],
                style: const TextStyle(
                  color: kBlue,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('📍', style: TextStyle(fontSize: 11)),
                const SizedBox(width: 3),
                Text(
                  data['loc'],
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF555555),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            data['type'],
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Color(0xFF444444),
            ),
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
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: Colors.white.withOpacity(0.7),
            ),
          ],
        ),
      );
    }
    return Container(
      width: 265,
      height: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color.withOpacity(0.9), color.withOpacity(0.6)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 12,
            right: 16,
            child: Text(
              data['emoji'],
              style: TextStyle(
                fontSize: 48,
                color: Colors.white.withOpacity(0.25),
              ),
            ),
          ),
          Positioned(
            bottom: 14,
            left: 14,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  (data['label'] as String).toUpperCase(),
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${data['emoji']} ${data['label']}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Community Card ───────────────────────────────────────────────
class CommunityCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool fullWidth;
  const CommunityCard({super.key, required this.data, this.fullWidth = false});
  @override
  Widget build(BuildContext context) => Container(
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
    child: Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: kBlue,
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: const Text('🏙️', style: TextStyle(fontSize: 24)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data['label'],
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                  color: Color(0xFF111111),
                ),
              ),
              const SizedBox(height: 3),
              Text(
                data['desc'],
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF888888),
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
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

// ─── Challenge Card ───────────────────────────────────────────────
class ChallengeCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool fullWidth;
  const ChallengeCard({super.key, required this.data, this.fullWidth = false});
  @override
  Widget build(BuildContext context) => Container(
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
    child: Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: const Text('💻', style: TextStyle(fontSize: 24)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data['title'],
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                  color: Color(0xFF111111),
                ),
              ),
              const SizedBox(height: 3),
              Text(
                data['desc'],
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF888888),
                  height: 1.4,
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
              const Text('💼', style: TextStyle(fontSize: 11)),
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
          const SizedBox(height: 10),
          Row(
            children: [
              const Text('👤', style: TextStyle(fontSize: 11)),
              const SizedBox(width: 4),
              Text(
                '${data['mentees']} Mentees',
                style: const TextStyle(fontSize: 11, color: Color(0xFF555555)),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: kBlue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  textStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text('View Profile'),
              ),
            ],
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
          const Text('📝', style: TextStyle(fontSize: 28)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data['label'],
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    _pill('${data['questions']} Q'),
                    const SizedBox(width: 6),
                    _pill('⏱ ${data['time']}'),
                  ],
                ),
              ],
            ),
          ),
          Icon(
            Icons.play_circle_outline_rounded,
            color: Colors.white.withOpacity(0.85),
            size: 30,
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
          Container(
            width: 4,
            height: 20,
            decoration: BoxDecoration(
              color: kBlue,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 16,
              color: Color(0xFF111111),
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
            aViewAllScreen<T>(title: title, items: items, itemBuilder: builder),
      ),
    );
  }

  Widget _hRow({required List<Widget> children}) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children:
            children.expand((w) => [w, const SizedBox(width: 12)]).toList()
              ..removeLast(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: kBg,
      child: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Column(
              children: [
                // ── Header ──────────────────────────────────────
                Container(
                  color: kBlue,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.menu, color: Colors.white, size: 26),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Home',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Stack(
                        children: [
                          const Text('🔥', style: TextStyle(fontSize: 22)),
                          Positioned(
                            top: 0,
                            right: 0,
                            child: Container(
                              width: 14,
                              height: 14,
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: const Text(
                                '1',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 8,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 14),
                      const Text('🪙', style: TextStyle(fontSize: 22)),
                      const SizedBox(width: 14),
                      const Icon(
                        Icons.notifications_none,
                        color: Colors.white,
                        size: 26,
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.only(bottom: 100),
                    children: [
                      // Search Bar
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.07),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.search,
                                color: Color(0xFFAAAAAA),
                                size: 22,
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'Search',
                                  style: TextStyle(
                                    color: Color(0xFFBBBBBB),
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                              Icon(
                                Icons.mic,
                                color: Color(0xFFAAAAAA),
                                size: 22,
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // ── Choose Your Field ──────────────────────
                      SectionHeader(
                        title: 'Choose Your Field',
                        onViewAll: () => _goToViewAll<Map<String, dynamic>>(
                          title: 'All Fields',
                          items: List<Map<String, dynamic>>.from(fields),
                          builder: (f) => FieldCard(
                            label: f['label'] as String,
                            emoji: f['emoji'] as String,
                            bg: Color(f['bg'] as int),
                            fullWidth: true,
                          ),
                        ),
                      ),
                      _hRow(
                        children: _loading
                            ? List.generate(6, (_) => const SkeletonFieldCard())
                            : fields
                                  .map(
                                    (f) => FadeInWidget(
                                      delayMs: fields.indexOf(f) * 60,
                                      child: FieldCard(
                                        label: f['label'] as String,
                                        emoji: f['emoji'] as String,
                                        bg: Color(f['bg'] as int),
                                      ),
                                    ),
                                  )
                                  .toList(),
                      ),

                      const SizedBox(height: 18),

                      // ── Available Candidate ────────────────────
                      SectionHeader(
                        title: 'Available Candidate',
                        onViewAll: () => _goToViewAll<Map<String, dynamic>>(
                          title: 'Available Candidates',
                          items: List<Map<String, dynamic>>.from(candidates),
                          builder: (c) =>
                              CandidateCard(data: c, fullWidth: true),
                        ),
                      ),
                      _hRow(
                        children: _loading
                            ? List.generate(2, (_) => const SkeletonHCard())
                            : candidates
                                  .map(
                                    (c) => FadeInWidget(
                                      child: CandidateCard(data: c),
                                    ),
                                  )
                                  .toList(),
                      ),

                      const SizedBox(height: 18),

                      // ── Job Post ───────────────────────────────
                      SectionHeader(
                        title: 'Job Post',
                        onViewAll: () => _goToViewAll<Map<String, dynamic>>(
                          title: 'All Job Posts',
                          items: List<Map<String, dynamic>>.from(jobs),
                          builder: (j) => JobCard(data: j, fullWidth: true),
                        ),
                      ),
                      _hRow(
                        children: _loading
                            ? List.generate(
                                2,
                                (_) => const SkeletonHCard(height: 130),
                              )
                            : jobs
                                  .map(
                                    (j) =>
                                        FadeInWidget(child: JobCard(data: j)),
                                  )
                                  .toList(),
                      ),

                      const SizedBox(height: 18),

                      // ── Competitions ───────────────────────────
                      SectionHeader(
                        title: 'Competitions',
                        onViewAll: () => _goToViewAll<Map<String, dynamic>>(
                          title: 'All Competitions',
                          items: List<Map<String, dynamic>>.from(competitions),
                          builder: (c) =>
                              CompetitionCard(data: c, fullWidth: true),
                        ),
                      ),
                      _hRow(
                        children: _loading
                            ? List.generate(2, (_) => const SkeletonBanner())
                            : competitions
                                  .map(
                                    (c) => FadeInWidget(
                                      child: CompetitionCard(data: c),
                                    ),
                                  )
                                  .toList(),
                      ),

                      const SizedBox(height: 18),

                      // ── Community ──────────────────────────────
                      SectionHeader(
                        title: 'Community',
                        onViewAll: () => _goToViewAll<Map<String, dynamic>>(
                          title: 'All Communities',
                          items: List<Map<String, dynamic>>.from(communities),
                          builder: (c) =>
                              CommunityCard(data: c, fullWidth: true),
                        ),
                      ),
                      _hRow(
                        children: _loading
                            ? List.generate(2, (_) => const SkeletonHCard())
                            : communities
                                  .map(
                                    (c) => FadeInWidget(
                                      child: CommunityCard(data: c),
                                    ),
                                  )
                                  .toList(),
                      ),

                      const SizedBox(height: 18),

                      // ── Challenge ──────────────────────────────
                      SectionHeader(
                        title: 'Challenge',
                        onViewAll: () => _goToViewAll<Map<String, dynamic>>(
                          title: 'All Challenges',
                          items: List<Map<String, dynamic>>.from(challenges),
                          builder: (c) =>
                              ChallengeCard(data: c, fullWidth: true),
                        ),
                      ),
                      _hRow(
                        children: _loading
                            ? [const SkeletonHCard(height: 100)]
                            : [
                                FadeInWidget(
                                  child: ChallengeCard(data: challenges[0]),
                                ),
                              ],
                      ),

                      const SizedBox(height: 18),

                      // ── Available Mentor ───────────────────────
                      SectionHeader(
                        title: 'Available Mentor',
                        onViewAll: () => _goToViewAll<Map<String, dynamic>>(
                          title: 'All Mentors',
                          items: List<Map<String, dynamic>>.from(mentors),
                          builder: (m) => MentorCard(data: m, fullWidth: true),
                        ),
                      ),
                      _hRow(
                        children: _loading
                            ? List.generate(
                                2,
                                (_) => const SkeletonHCard(height: 150),
                              )
                            : mentors
                                  .map(
                                    (m) => FadeInWidget(
                                      child: MentorCard(data: m),
                                    ),
                                  )
                                  .toList(),
                      ),

                      const SizedBox(height: 18),

                      // ── Quiz ───────────────────────────────────
                      SectionHeader(
                        title: 'Quiz',
                        onViewAll: () => _goToViewAll<Map<String, dynamic>>(
                          title: 'All Quizzes',
                          items: List<Map<String, dynamic>>.from(quizzes),
                          builder: (q) => QuizCard(data: q),
                        ),
                      ),
                      _hRow(
                        children: _loading
                            ? [const SkeletonBanner()]
                            : [const FadeInWidget(child: QuizBanner())],
                      ),

                      const SizedBox(height: 18),
                    ],
                  ),
                ),
              ],
            ),

            // ── Floating Action Buttons ──────────────────────
            Positioned(
              right: 16,
              bottom: 100,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  BouncingFab(
                    background: kBlue,
                    delay: 0,
                    onTap: () {},
                    child: const Text('👥', style: TextStyle(fontSize: 22)),
                  ),
                  const SizedBox(height: 10),
                  BouncingFab(
                    background: Colors.white,
                    borderColor: const Color(0xFFE2E8F0),
                    delay: 0.4,
                    onTap: () {},
                    child: const Text('🤖', style: TextStyle(fontSize: 22)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
} ////////////////dashboard
