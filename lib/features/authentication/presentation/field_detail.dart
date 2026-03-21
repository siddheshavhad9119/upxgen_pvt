import 'package:flutter/material.dart';
 
void main() {
  runApp(const MyApp());
}
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UpX App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const OpportunitiesScreen(),
    );
  }
}
 
// ─────────────────────────────────────────
// DATA MODELS
// ─────────────────────────────────────────
 
enum JobType { fresher, intern, experienced }
 
class JobListing {
  final String title;
  final String company;
  final String location;
  final String date;
  final JobType jobType;
  final String? salary;
  final List<String> tags;
  final bool isBookmarked;
 
  const JobListing({
    required this.title,
    required this.company,
    required this.location,
    required this.date,
    required this.jobType,
    this.salary,
    required this.tags,
    this.isBookmarked = false,
  });
}
 
// ─────────────────────────────────────────
// MOCK DATA
// ─────────────────────────────────────────
 
final List<JobListing> opportunitiesData = [
  const JobListing(
    title: 'Assistant',
    company: 'Honesty India Corporation Nashik',
    location: 'Nashik',
    date: '27 January 2026',
    jobType: JobType.fresher,
    salary: '₹8,000 – 12,000 / month',
    tags: ['Part Time', 'Onsite'],
  ),
  const JobListing(
    title: 'CAD Operator',
    company: 'Navkar Technologies',
    location: 'Nashik',
    date: '27 January 2026',
    jobType: JobType.intern,
    tags: ['Paid', 'Onsite'],
  ),
  const JobListing(
    title: 'Data Entry Executive',
    company: 'InfoSoft Solutions',
    location: 'Pune',
    date: '28 January 2026',
    jobType: JobType.fresher,
    salary: '₹10,000 – 15,000 / month',
    tags: ['Full Time', 'Remote'],
  ),
  const JobListing(
    title: 'Web Developer Intern',
    company: 'TechNova Pvt Ltd',
    location: 'Mumbai',
    date: '30 January 2026',
    jobType: JobType.intern,
    tags: ['Paid', 'Hybrid'],
  ),
  const JobListing(
    title: 'Sales Executive',
    company: 'GrowMore Enterprises',
    location: 'Nagpur',
    date: '1 February 2026',
    jobType: JobType.experienced,
    salary: '₹20,000 – 30,000 / month',
    tags: ['Full Time', 'Onsite'],
  ),
];
 
final List<Map<String, String>> challengesData = [
  {
    'title': 'UI/UX Design Sprint',
    'organizer': 'DesignHub India',
    'deadline': '15 Feb 2026',
    'prize': '₹50,000',
    'level': 'Beginner',
  },
  {
    'title': 'Hackathon 2026',
    'organizer': 'TechFest Maharashtra',
    'deadline': '20 Feb 2026',
    'prize': '₹1,00,000',
    'level': 'Intermediate',
  },
  {
    'title': 'Coding Championship',
    'organizer': 'CodeIndia Foundation',
    'deadline': '25 Feb 2026',
    'prize': '₹75,000',
    'level': 'Advanced',
  },
];
 
final List<Map<String, String>> mentorsData = [
  {
    'name': 'Rahul Sharma',
    'expertise': 'Flutter & Mobile Dev',
    'experience': '8 Years',
    'rating': '4.9',
    'sessions': '120+',
  },
  {
    'name': 'Priya Desai',
    'expertise': 'Data Science & ML',
    'experience': '6 Years',
    'rating': '4.8',
    'sessions': '95+',
  },
  {
    'name': 'Amit Verma',
    'expertise': 'Product Management',
    'experience': '10 Years',
    'rating': '4.7',
    'sessions': '200+',
  },
];
 
final List<Map<String, String>> communitiesData = [
  {
    'name': 'Flutter India',
    'members': '12,500',
    'category': 'Technology',
    'description': 'A growing community of Flutter developers across India.',
  },
  {
    'name': 'Women in Tech Maharashtra',
    'members': '8,200',
    'category': 'Diversity',
    'description': 'Empowering women to thrive in technology careers.',
  },
  {
    'name': 'Startup Founders Network',
    'members': '5,600',
    'category': 'Entrepreneurship',
    'description': 'Connect, collaborate, and grow with fellow founders.',
  },
];
 
final List<Map<String, String>> volunteerData = [
  {
    'title': 'Tree Plantation Drive',
    'org': 'Green Earth NGO',
    'location': 'Nagpur',
    'date': '22 Feb 2026',
    'slots': '50 slots',
  },
  {
    'title': 'Digital Literacy Camp',
    'org': 'EduReach India',
    'location': 'Nashik',
    'date': '28 Feb 2026',
    'slots': '30 slots',
  },
  {
    'title': 'Blood Donation Camp',
    'org': 'Red Cross Maharashtra',
    'location': 'Mumbai',
    'date': '5 Mar 2026',
    'slots': '100 slots',
  },
];
 
final List<Map<String, String>> competitionData = [
  {
    'title': 'National Science Olympiad',
    'organizer': 'Science India',
    'deadline': '10 Mar 2026',
    'prize': '₹2,00,000',
    'category': 'Science',
  },
  {
    'title': 'Business Plan Competition',
    'organizer': 'IIM Nagpur',
    'deadline': '18 Mar 2026',
    'prize': '₹1,50,000',
    'category': 'Business',
  },
  {
    'title': 'Photography Contest',
    'organizer': 'ArtVision India',
    'deadline': '25 Mar 2026',
    'prize': '₹25,000',
    'category': 'Arts',
  },
];
 
final List<Map<String, String>> projectsData = [
  {
    'title': 'Smart City App',
    'domain': 'IoT & Mobile Dev',
    'duration': '3 Months',
    'team': '4 Members',
    'status': 'Open',
  },
  {
    'title': 'AI-Powered Chatbot',
    'domain': 'Machine Learning',
    'duration': '2 Months',
    'team': '3 Members',
    'status': 'Open',
  },
  {
    'title': 'E-Commerce Platform',
    'domain': 'Web Development',
    'duration': '4 Months',
    'team': '5 Members',
    'status': 'In Progress',
  },
];
 
// ─────────────────────────────────────────
// MAIN SCREEN
// ─────────────────────────────────────────
 
class OpportunitiesScreen extends StatefulWidget {
  const OpportunitiesScreen({super.key});
 
  @override
  State<OpportunitiesScreen> createState() => _OpportunitiesScreenState();
}
 
class _OpportunitiesScreenState extends State<OpportunitiesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
 
  final List<String> _tabs = [
    'OPPORTUNITIES',
    'CHALLENGES',
    'MENTOR',
    'COMMUNITIES',
    'VOLUNTEER',
    'COMPETITION',
    'PROJECT',
  ];
 
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
  }
 
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: Column(
        children: [
          // ── App Bar ──────────────────────────
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1565C0), Color(0xFF1976D2)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: const Icon(Icons.arrow_back,
                          color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Back To Home',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {},
                      child: const Icon(Icons.tune,
                          color: Colors.white, size: 24),
                    ),
                  ],
                ),
              ),
            ),
          ),
 
          // ── Tab Bar (horizontally scrollable) ──
          Container(
            color: Colors.white,
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              indicatorColor: const Color(0xFF1565C0),
              indicatorWeight: 2.5,
              labelColor: const Color(0xFF1565C0),
              unselectedLabelColor: const Color(0xFF9E9E9E),
              labelStyle: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 12,
                letterSpacing: 0.8,
              ),
              unselectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 12,
                letterSpacing: 0.5,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 4),
              tabs: _tabs.map((tab) => Tab(text: tab)).toList(),
            ),
          ),
 
          // ── Tab Content ──────────────────────
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildOpportunitiesTab(),
                _buildChallengesTab(),
                _buildMentorTab(),
                _buildCommunitiesTab(),
                _buildVolunteerTab(),
                _buildCompetitionTab(),
                _buildProjectsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }
 
  // ─────────────────────────────────────────
  // TAB 1 — OPPORTUNITIES
  // ─────────────────────────────────────────
 
  Widget _buildOpportunitiesTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: opportunitiesData.length,
      itemBuilder: (context, index) {
        return _JobCard(job: opportunitiesData[index]);
      },
    );
  }
 
  // ─────────────────────────────────────────
  // TAB 2 — CHALLENGES
  // ─────────────────────────────────────────
 
  Widget _buildChallengesTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: challengesData.length,
      itemBuilder: (context, index) {
        final c = challengesData[index];
        return _BaseCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _UpxLogo(),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(c['title']!,
                            style: const TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 2),
                        Text(c['organizer']!,
                            style: const TextStyle(
                                fontSize: 13, color: Color(0xFF666666))),
                      ],
                    ),
                  ),
                  _BookmarkIcon(),
                ],
              ),
              const SizedBox(height: 10),
              Row(children: [
                const Icon(Icons.calendar_today,
                    size: 14, color: Color(0xFF888888)),
                const SizedBox(width: 4),
                Text('Deadline: ${c['deadline']!}',
                    style: const TextStyle(
                        fontSize: 13, color: Color(0xFF888888))),
                const Spacer(),
                _TagChip(label: c['level']!, color: const Color(0xFF7B1FA2)),
              ]),
              const SizedBox(height: 10),
              Row(children: [
                _TagChip(label: 'Prize: ${c['prize']!}',
                    color: const Color(0xFF2E7D32)),
              ]),
            ],
          ),
        );
      },
    );
  }
 
  // ─────────────────────────────────────────
  // TAB 3 — MENTOR
  // ─────────────────────────────────────────
 
  Widget _buildMentorTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: mentorsData.length,
      itemBuilder: (context, index) {
        final m = mentorsData[index];
        return _BaseCard(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: const Color(0xFF1565C0),
                child: Text(
                  m['name']![0],
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(m['name']!,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 3),
                    Text(m['expertise']!,
                        style: const TextStyle(
                            fontSize: 13, color: Color(0xFF555555))),
                    const SizedBox(height: 8),
                    Row(children: [
                      const Icon(Icons.star, color: Colors.amber, size: 16),
                      const SizedBox(width: 4),
                      Text(m['rating']!,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 13)),
                      const SizedBox(width: 16),
                      const Icon(Icons.work_outline,
                          color: Color(0xFF888888), size: 15),
                      const SizedBox(width: 4),
                      Text(m['experience']!,
                          style: const TextStyle(
                              fontSize: 13, color: Color(0xFF888888))),
                      const SizedBox(width: 16),
                      const Icon(Icons.video_call_outlined,
                          color: Color(0xFF888888), size: 15),
                      const SizedBox(width: 4),
                      Text('${m['sessions']} sessions',
                          style: const TextStyle(
                              fontSize: 13, color: Color(0xFF888888))),
                    ]),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1565C0),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                        ),
                        child: const Text('Book a Session',
                            style: TextStyle(fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
 
  // ─────────────────────────────────────────
  // TAB 4 — COMMUNITIES
  // ─────────────────────────────────────────
 
  Widget _buildCommunitiesTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: communitiesData.length,
      itemBuilder: (context, index) {
        final c = communitiesData[index];
        return _BaseCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F2FD),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.groups,
                      color: Color(0xFF1565C0), size: 28),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c['name']!,
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text(c['category']!,
                          style: const TextStyle(
                              fontSize: 12, color: Color(0xFF888888))),
                    ],
                  ),
                ),
                _TagChip(
                    label: '${c['members']} members',
                    color: const Color(0xFF0288D1)),
              ]),
              const SizedBox(height: 10),
              Text(c['description']!,
                  style: const TextStyle(
                      fontSize: 13, color: Color(0xFF555555), height: 1.4)),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF1565C0)),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('Join Community',
                      style: TextStyle(
                          color: Color(0xFF1565C0),
                          fontWeight: FontWeight.w600)),
                ),
              )
            ],
          ),
        );
      },
    );
  }
 
  // ─────────────────────────────────────────
  // TAB 5 — VOLUNTEER
  // ─────────────────────────────────────────
 
  Widget _buildVolunteerTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: volunteerData.length,
      itemBuilder: (context, index) {
        final v = volunteerData[index];
        return _BaseCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.volunteer_activism,
                      color: Color(0xFF2E7D32), size: 26),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(v['title']!,
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text(v['org']!,
                          style: const TextStyle(
                              fontSize: 13, color: Color(0xFF666666))),
                    ],
                  ),
                ),
                _BookmarkIcon(),
              ]),
              const SizedBox(height: 10),
              Row(children: [
                const Icon(Icons.location_on_outlined,
                    size: 14, color: Color(0xFF888888)),
                const SizedBox(width: 4),
                Text(v['location']!,
                    style: const TextStyle(
                        fontSize: 13, color: Color(0xFF888888))),
                const SizedBox(width: 16),
                const Icon(Icons.calendar_today,
                    size: 14, color: Color(0xFF888888)),
                const SizedBox(width: 4),
                Text(v['date']!,
                    style: const TextStyle(
                        fontSize: 13, color: Color(0xFF888888))),
              ]),
              const SizedBox(height: 10),
              Row(children: [
                _TagChip(label: v['slots']!, color: const Color(0xFF2E7D32)),
                const SizedBox(width: 8),
                _TagChip(label: 'Onsite', color: const Color(0xFF666666)),
              ]),
            ],
          ),
        );
      },
    );
  }
 
  // ─────────────────────────────────────────
  // TAB 6 — COMPETITION
  // ─────────────────────────────────────────
 
  Widget _buildCompetitionTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: competitionData.length,
      itemBuilder: (context, index) {
        final c = competitionData[index];
        return _BaseCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF8E1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.emoji_events,
                      color: Color(0xFFF57F17), size: 28),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(c['title']!,
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text(c['organizer']!,
                          style: const TextStyle(
                              fontSize: 13, color: Color(0xFF666666))),
                    ],
                  ),
                ),
                _BookmarkIcon(),
              ]),
              const SizedBox(height: 10),
              Row(children: [
                const Icon(Icons.calendar_today,
                    size: 14, color: Color(0xFF888888)),
                const SizedBox(width: 4),
                Text('Deadline: ${c['deadline']!}',
                    style: const TextStyle(
                        fontSize: 13, color: Color(0xFF888888))),
              ]),
              const SizedBox(height: 10),
              Row(children: [
                _TagChip(
                    label: 'Prize: ${c['prize']!}',
                    color: const Color(0xFFF57F17)),
                const SizedBox(width: 8),
                _TagChip(
                    label: c['category']!,
                    color: const Color(0xFF1565C0)),
              ]),
            ],
          ),
        );
      },
    );
  }
 
  // ─────────────────────────────────────────
  // TAB 7 — PROJECT
  // ─────────────────────────────────────────
 
  Widget _buildProjectsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: projectsData.length,
      itemBuilder: (context, index) {
        final p = projectsData[index];
        final isOpen = p['status'] == 'Open';
        return _BaseCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEDE7F6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.folder_open,
                      color: Color(0xFF4527A0), size: 26),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(p['title']!,
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text(p['domain']!,
                          style: const TextStyle(
                              fontSize: 13, color: Color(0xFF666666))),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isOpen
                          ? [const Color(0xFF43A047), const Color(0xFF66BB6A)]
                          : [
                              const Color(0xFFFF7043),
                              const Color(0xFFFF8A65)
                            ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    p['status']!,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ]),
              const SizedBox(height: 10),
              Row(children: [
                const Icon(Icons.timer_outlined,
                    size: 14, color: Color(0xFF888888)),
                const SizedBox(width: 4),
                Text(p['duration']!,
                    style: const TextStyle(
                        fontSize: 13, color: Color(0xFF888888))),
                const SizedBox(width: 16),
                const Icon(Icons.group_outlined,
                    size: 14, color: Color(0xFF888888)),
                const SizedBox(width: 4),
                Text(p['team']!,
                    style: const TextStyle(
                        fontSize: 13, color: Color(0xFF888888))),
              ]),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4527A0),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                  ),
                  child: const Text('Apply Now',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
 
// ─────────────────────────────────────────
// REUSABLE WIDGETS
// ─────────────────────────────────────────
 
/// Base card with shadow
class _BaseCard extends StatelessWidget {
  final Widget child;
  const _BaseCard({required this.child});
 
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }
}
 
/// UpX Logo placeholder
class _UpxLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Center(
        child: Text(
          'upX',
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.5,
          ),
        ),
      ),
    );
  }
}
 
/// Bookmark icon button
class _BookmarkIcon extends StatefulWidget {
  @override
  State<_BookmarkIcon> createState() => _BookmarkIconState();
}
 
class _BookmarkIconState extends State<_BookmarkIcon> {
  bool _saved = false;
 
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _saved = !_saved),
      child: Icon(
        _saved ? Icons.bookmark : Icons.bookmark_border,
        color: _saved ? const Color(0xFF1565C0) : const Color(0xFFBBBBBB),
        size: 22,
      ),
    );
  }
}
 
/// Colored pill tag chip
class _TagChip extends StatelessWidget {
  final String label;
  final Color color;
  const _TagChip({required this.label, required this.color});
 
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
 
/// Full job listing card
class _JobCard extends StatelessWidget {
  final JobListing job;
  const _JobCard({required this.job});
 
  Color get _badgeColor {
    switch (job.jobType) {
      case JobType.fresher:
        return const Color(0xFF43A047);
      case JobType.intern:
        return const Color(0xFF1565C0);
      case JobType.experienced:
        return const Color(0xFFE65100);
    }
  }
 
  String get _badgeLabel {
    switch (job.jobType) {
      case JobType.fresher:
        return 'Fresher';
      case JobType.intern:
        return 'Intern';
      case JobType.experienced:
        return 'Experienced';
    }
  }
 
  @override
  Widget build(BuildContext context) {
    return _BaseCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _UpxLogo(),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      job.title,
                      style: const TextStyle(
                          fontSize: 17, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      job.company,
                      style: const TextStyle(
                          fontSize: 13, color: Color(0xFF555555)),
                    ),
                  ],
                ),
              ),
              _BookmarkIcon(),
            ],
          ),
 
          const SizedBox(height: 10),
 
          // Location & date row
          Row(
            children: [
              const Icon(Icons.location_on_outlined,
                  size: 14, color: Color(0xFF888888)),
              const SizedBox(width: 4),
              Text(job.location,
                  style: const TextStyle(
                      fontSize: 13, color: Color(0xFF888888))),
            ],
          ),
 
          const SizedBox(height: 6),
 
          Row(
            children: [
              Text(job.date,
                  style: const TextStyle(
                      fontSize: 13, color: Color(0xFF888888))),
              const Spacer(),
              // Badge with gradient
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      _badgeColor,
                      _badgeColor.withOpacity(0.7),
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _badgeLabel,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
 
          const SizedBox(height: 12),
          const Divider(height: 1, color: Color(0xFFF0F0F0)),
          const SizedBox(height: 12),
 
          // Tags row
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (job.salary != null)
                _SalaryTag(salary: job.salary!),
              ...job.tags.map((tag) => _TagChip(
                    label: tag,
                    color: const Color(0xFF666666),
                  )),
            ],
          ),
        ],
      ),
    );
  }
}
 
/// Salary chip with money bag emoji
class _SalaryTag extends StatelessWidget {
  final String salary;
  const _SalaryTag({required this.salary});
 
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F8E9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFC5E1A5), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            salary,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF388E3C),
            ),
          ),
          const SizedBox(width: 4),
          const Text('💰', style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
