import 'package:flutter/material.dart';

void main() {
  runApp(const UpxGenApp());
}

class UpxGenApp extends StatelessWidget {
  const UpxGenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UpxGen',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const InternHomeScreen(),
    );
  }
}

// ─────────────────────────────────────────────
// DATA MODELS
// ─────────────────────────────────────────────

class FieldCategory {
  final String title;
  final String emoji;
  final Color bgColor;
  const FieldCategory(this.title, this.emoji, this.bgColor);
}

class Opportunity {
  final String company;
  final String role;
  final String description;
  final String type;
  final String mode;
  final String date;
  final Color tagColor;
  const Opportunity({
    required this.company,
    required this.role,
    required this.description,
    required this.type,
    required this.mode,
    required this.date,
    required this.tagColor,
  });
}

class Competition {
  final String title;
  final String imagePlaceholder;
  final Color bgColor;
  const Competition(this.title, this.imagePlaceholder, this.bgColor);
}

class Community {
  final String name;
  final String description;
  final int members;
  final Color avatarColor;
  const Community(this.name, this.description, this.members, this.avatarColor);
}

class VideoShort {
  final String title;
  final String subtitle;
  const VideoShort(this.title, this.subtitle);
}

class Challenge {
  final String title;
  final String description;
  final Color iconBg;
  const Challenge(this.title, this.description, this.iconBg);
}

class Mentor {
  final String name;
  final double rating;
  final String field;
  final int experience;
  final String education;
  final int mentees;
  const Mentor({
    required this.name,
    required this.rating,
    required this.field,
    required this.experience,
    required this.education,
    required this.mentees,
  });
}

class Quiz {
  final String title;
  final Color bgColor;
  const Quiz(this.title, this.bgColor);
}

// ─────────────────────────────────────────────
// HOME SCREEN
// ─────────────────────────────────────────────

class InternHomeScreen extends StatefulWidget {
  const InternHomeScreen({super.key});

  @override
  State<InternHomeScreen> createState() => _InternHomeScreen();
}

class _InternHomeScreen extends State<InternHomeScreen> {
  // ── SAMPLE DATA ──────────────────────────────

  final List<FieldCategory> _fields = const [
    FieldCategory('Engineering', '⚙️', Color(0xFFFFF3E0)),
    FieldCategory('AI/ML', '🧠', Color(0xFFEDE7F6)),
    FieldCategory('Management', '💼', Color(0xFFFFF8E1)),
    FieldCategory('Computer / IT', '💻', Color(0xFFE8EAF6)),
    FieldCategory('Science', '⚛️', Color(0xFFE8F5E9)),
    FieldCategory('Finance', '💰', Color(0xFFFFF9C4)),
    FieldCategory('Arts', ' ⚛️ ', Color(0xFFFFF3E0)),
  ];

  final List<Opportunity> _opportunities = const [
    Opportunity(
      company: 'Sidhman',
      role: 'React Native Developer',
      description:
          'We are looking for a skilled React Native Developer to build...',
      type: 'Intern',
      mode: 'Onsite',
      date: '31-01-2026',
      tagColor: Color(0xFF1565C0),
    ),
    Opportunity(
      company: 'UpX',
      role: 'Flutter Developer',
      description:
          'We need a creative Flutter developer for cross-platform apps...',
      type: 'Fresher',
      mode: 'Part Time',
      date: '28-02-2026',
      tagColor: Color(0xFF2E7D32),
    ),
    Opportunity(
      company: 'TechCorp',
      role: 'Backend Engineer',
      description:
          'Join our backend team to build scalable APIs and microservices...',
      type: 'Full Time',
      mode: 'Remote',
      date: '15-03-2026',
      tagColor: Color(0xFFE65100),
    ),
  ];

  final List<Competition> _competitions = const [
    Competition('HackaThon', '🏆', Color(0xFFE3F2FD)),
    Competition('CAD WAR', '🖥️', Color(0xFFF3E5F5)),
    Competition('Design Battle', '🎨', Color(0xFFE8F5E9)),
  ];

  final List<Community> _communities = const [
    Community(
      'Engineering Community',
      'A space for all engineers: share concepts, clear doubts...',
      4,
      Color(0xFF1565C0),
    ),
    Community(
      'CS Community',
      'Connect with CS students and professionals worldwide...',
      3,
      Color(0xFF6A1B9A),
    ),
    Community(
      'AI/ML Hub',
      'Explore, learn, and grow in artificial intelligence...',
      12,
      Color(0xFF00695C),
    ),
  ];

  final List<VideoShort> _shorts = const [
    VideoShort('Machine Vision', 'Leveraging Industry 4.0 Applications'),
    VideoShort('Assembly Language', 'Leveraging Industry 4.0 (IOT & ML)'),
    VideoShort('Deep Learning 101', 'A beginner guide to neural networks'),
  ];

  final List<Challenge> _challenges = const [
    Challenge(
      'IT / Software / Coding',
      'This challenge is designed for students, freshers, and professionals who want to test, improve, and showcase their coding and software development skills...',
      Color(0xFF1565C0),
    ),
    Challenge(
      'Electrical Engineering',
      'Test your knowledge in circuits, power systems, and electronics...',
      Color(0xFFF57F17),
    ),
    Challenge(
      'Data Science',
      'Prove your analytical skills with real-world data problems...',
      Color(0xFF2E7D32),
    ),
  ];

  final List<Mentor> _mentors = const [
    Mentor(
      name: 'Dnyaneshwar Ashok',
      rating: 5.0,
      field: 'Agriculture',
      experience: 19,
      education: 'B.A.',
      mentees: 45,
    ),
    Mentor(
      name: 'Rahul Sharma',
      rating: 4.5,
      field: 'Engineering',
      experience: 22,
      education: 'M.Tech',
      mentees: 18,
    ),
    Mentor(
      name: 'Priya Verma',
      rating: 4.8,
      field: 'AI/ML',
      experience: 10,
      education: 'PhD',
      mentees: 32,
    ),
  ];

  final List<Quiz> _quizzes = const [
    Quiz('My Fifth Quiz', Color(0xFF37474F)),
    Quiz('My Fourth Quiz', Color(0xFF4A148C)),
    Quiz('Flutter Basics', Color(0xFF1B5E20)),
  ];

  get _selectedIndex => null;

  // ── BUILD ────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildAppBar(),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  _buildSectionHeader('Choose Your Field', null),
                  const SizedBox(height: 12),
                  _buildFieldsGrid(),
                  const SizedBox(height: 24),
                  _buildSectionHeader('Available Opportunities', 'View All'),
                  const SizedBox(height: 12),
                  _buildOpportunitiesList(),
                  const SizedBox(height: 24),
                  _buildSectionHeader('Competitions', 'View All'),
                  const SizedBox(height: 12),
                  _buildCompetitionsList(),
                  const SizedBox(height: 24),
                  _buildSectionHeader('Community', 'View All'),
                  const SizedBox(height: 12),
                  _buildCommunityList(),
                  const SizedBox(height: 24),
                  _buildSectionHeader('E Learn Era Shorts', 'View All'),
                  const SizedBox(height: 12),
                  _buildShortsList(),
                  const SizedBox(height: 24),
                  _buildSectionHeader('Challenge', 'View All'),
                  const SizedBox(height: 12),
                  _buildChallengesList(),
                  const SizedBox(height: 24),
                  _buildSectionHeader('Available Mentor', 'View All'),
                  const SizedBox(height: 12),
                  _buildMentorsList(),
                  const SizedBox(height: 24),
                  _buildSectionHeader('Quiz', 'View All'),
                  const SizedBox(height: 12),
                  _buildQuizList(),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ── APP BAR ──────────────────────────────────

  Widget _buildAppBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1565C0),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12,
        bottom: 16,
        left: 16,
        right: 16,
      ),
      child: Row(
        children: [
          const Icon(Icons.menu, color: Colors.white, size: 26),
          const SizedBox(width: 16),
          const Text(
            'Home',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          const Text('🔥', style: TextStyle(fontSize: 26)),
          const SizedBox(width: 16),
          const Icon(
            Icons.notifications_outlined,
            color: Colors.white,
            size: 26,
          ),
        ],
      ),
    );
  }

  // ── SECTION HEADER ───────────────────────────

  Widget _buildSectionHeader(String title, String? action) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 22,
            decoration: BoxDecoration(
              color: const Color(0xFF1565C0),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const Spacer(),
          if (action != null)
            Text(
              action,
              style: const TextStyle(
                color: Color(0xFF1565C0),
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
        ],
      ),
    );
  }

  // ── FIELDS GRID (2-row horizontal scroll) ────

  Widget _buildFieldsGrid() {
    final rows = [_fields.sublist(0, 3), _fields.sublist(3, 6)];
    return SizedBox(
      height: 300,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: rows.map((row) {
            return Row(
              children: row.map((field) {
                return Container(
                  width: 120,
                  height: 130,
                  margin: const EdgeInsets.only(right: 12, bottom: 10),
                  decoration: BoxDecoration(
                    color: field.bgColor,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(field.emoji, style: const TextStyle(fontSize: 40)),
                      const SizedBox(height: 8),
                      Text(
                        field.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            );
          }).toList(),
        ),
      ),
    );
  }

  // ── OPPORTUNITIES ────────────────────────────

  Widget _buildOpportunitiesList() {
    return SizedBox(
      height: 175,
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
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: o.tagColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          o.company[0],
                          style: TextStyle(
                            color: o.tagColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            o.role,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            o.description,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _chip(o.mode, Colors.grey.shade200, Colors.black54),
                    const SizedBox(width: 6),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _chip(o.type, o.tagColor.withOpacity(0.15), o.tagColor),
                    const Spacer(),
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 13,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      o.date,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.bookmark_border,
                      size: 16,
                      color: Colors.grey.shade600,
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ── COMPETITIONS ─────────────────────────────

  Widget _buildCompetitionsList() {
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
            width: 240,
            margin: const EdgeInsets.only(right: 14),
            decoration: BoxDecoration(
              color: c.bgColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Stack(
              children: [
                Center(
                  child: Text(
                    c.imagePlaceholder,
                    style: const TextStyle(fontSize: 60),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(16),
                        bottomRight: Radius.circular(16),
                      ),
                      color: Colors.black.withOpacity(0.35),
                    ),
                    child: Text(
                      c.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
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

  // ── COMMUNITY ────────────────────────────────

  Widget _buildCommunityList() {
    return SizedBox(
      height: 165,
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
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.07),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: c.avatarColor,
                      radius: 24,
                      child: Text(
                        c.name[0],
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            c.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            c.description,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Row(
                  children: [
                    const Icon(
                      Icons.person_outline,
                      size: 16,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${c.members} Members',
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    const Spacer(),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1565C0),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 8,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text(
                        'Follow',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ── E LEARN SHORTS ───────────────────────────

  Widget _buildShortsList() {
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
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Stack(
              children: [
                Center(
                  child: Icon(
                    Icons.play_circle_fill,
                    size: 50,
                    color: Colors.red.shade600,
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(16),
                        bottomRight: Radius.circular(16),
                      ),
                      color: Colors.black.withOpacity(0.5),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          s.subtitle,
                          style: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 10,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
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

  // ── CHALLENGES ───────────────────────────────

  Widget _buildChallengesList() {
    return SizedBox(
      height: 160,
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
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.07),
                  blurRadius: 8,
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
                    color: c.iconBg.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.code, color: c.iconBg, size: 30),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        c.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        c.description,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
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

  // ── MENTORS ──────────────────────────────────

  Widget _buildMentorsList() {
    return SizedBox(
      height: 190,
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
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.07),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.grey.shade300,
                      child: Text(
                        m.name[0],
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            m.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 16,
                              ),
                              Text(
                                ' ${m.rating}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            m.field,
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(
                      Icons.work_outline,
                      size: 14,
                      color: Colors.grey,
                    ),
                    Text(
                      '  ${m.experience} Years',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(width: 12),
                    const Icon(
                      Icons.lightbulb_outline,
                      size: 14,
                      color: Colors.grey,
                    ),
                    Text(
                      '  ${m.education}',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
                const Spacer(),
                Row(
                  children: [
                    const Icon(
                      Icons.person_outline,
                      size: 14,
                      color: Colors.grey,
                    ),
                    Text(
                      '  ${m.mentees} Mentees',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const Spacer(),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1565C0),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 7,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text(
                        'View Profile',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ── QUIZ ─────────────────────────────────────

  Widget _buildQuizList() {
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
              color: q.bgColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Stack(
              children: [
                Center(
                  child: Icon(
                    Icons.quiz,
                    size: 50,
                    color: Colors.white.withOpacity(0.2),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(16),
                        bottomRight: Radius.circular(16),
                      ),
                    ),
                    child: Text(
                      q.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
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

  // ── BOTTOM NAV ───────────────────────────────

  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1565C0),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _navItem(Icons.home_rounded, 'Home', 0),
              _navItem(Icons.add_box_outlined, 'Post', 1),
              _navItem(Icons.people_outline, 'Community', 2),
              _navItem(Icons.work_outline, 'Jobs', 3),
              _navItem(Icons.person_outline, 'Profile', 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    final selected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex == index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: selected ? Colors.white : Colors.white60, size: 26),
          if (selected) ...[
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ── HELPER ───────────────────────────────────

  Widget _chip(String label, Color bg, Color text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: text,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
