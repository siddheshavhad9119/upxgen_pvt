import 'package:flutter/material.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/widgets/AppShell/appshell.dart';

class WorkListPage extends StatefulWidget {
  const WorkListPage({super.key});

  @override
  State<WorkListPage> createState() => _WorkListPageState();
}

class _WorkListPageState extends State<WorkListPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTab = 0;

  final List<String> _tabs = ['JOB OFFERS', 'SAVED JOBS', 'APPLIED JOBS'];

  // ── Sample Data ──────────────────────────────────────────────────────────

  final List<Map<String, dynamic>> _jobOffers = [
    {
      'title': 'Backend Engineer',
      'company': 'InnovateTech Pvt Ltd',
      'description':
          'Develop and maintain RESTful APIs using Node.js and MongoDB.',
      'chips': ['Paid', 'Full Time'],
      'location': 'Pune',
      'date': '03-05-2026',
      'dateLabel': 'Posted On',
      'logoLetter': 'I',
      'logoColor': Color(0xFF1A5FCC),
      'bookmarked': false,
    },
    {
      'title': 'Mobile Developer',
      'company': 'AppWorks Studio',
      'description':
          'Building cross-platform apps with Flutter for iOS and Android.',
      'chips': ['Paid', 'Onsite', 'Full Time'],
      'location': 'Mumbai',
      'date': '01-05-2026',
      'dateLabel': 'Posted On',
      'logoLetter': 'A',
      'logoColor': Color(0xFF00897B),
      'bookmarked': true,
    },
  ];

  final List<Map<String, dynamic>> _savedJobs = [
    {
      'title': 'Housekeeping Supervisor',
      'company': 'UpX Platform',
      'description': 'Supervising cleaning services labours & get the job done',
      'chips': ['Paid', 'Part Time'],
      'location': 'Nashik city',
      'date': '25-02-2026',
      'dateLabel': 'Saved On',
      'logoLetter': 'U',
      'logoColor': Color(0xFF1A8FE3),
      'bookmarked': true,
    },
    {
      'title': 'Assistant',
      'company': 'UpX Platform',
      'description':
          'To show demo of mixer size home oil maker machine, explain process an...',
      'chips': ['Paid', 'Onsite', 'Part Time'],
      'location': 'Nashik',
      'date': '25-02-2026',
      'dateLabel': 'Saved On',
      'logoLetter': 'U',
      'logoColor': Color(0xFF1A8FE3),
      'bookmarked': true,
    },
    {
      'title': 'Data Scientist',
      'company': 'UVK Technologies',
      'description':
          'Cleaning and preprocessing structured and unstructured data...',
      'chips': ['Paid', 'Full Time'],
      'location': 'Nashik',
      'date': '20-02-2026',
      'dateLabel': 'Saved On',
      'logoLetter': 'UV',
      'logoColor': Color(0xFFCC2200),
      'bookmarked': true,
    },
  ];

  final List<Map<String, dynamic>> _appliedJobs = [
    {
      'title': 'DevOps Intern',
      'company': 'UVK Technologies Pvt Ltd',
      'description':
          'Assisting in the management of Azure/AWS cloud environments.',
      'chips': ['Paid'],
      'location': 'Nashik',
      'date': '06-05-2026',
      'dateLabel': 'Applied On',
      'logoLetter': 'UV',
      'logoColor': Color(0xFFCC2200),
      'bookmarked': false,
    },
    {
      'title': 'Flutter Developer Intern',
      'company': 'TechSoft Solutions',
      'description':
          'Building cross-platform mobile applications using Flutter & Dart.',
      'chips': ['Paid', 'Onsite'],
      'location': 'Pune',
      'date': '01-05-2026',
      'dateLabel': 'Applied On',
      'logoLetter': 'T',
      'logoColor': Color(0xFF7B1FA2),
      'bookmarked': false,
    },
  ];

  List<Map<String, dynamic>> get _currentList {
    switch (_selectedTab) {
      case 0:
        return _jobOffers;
      case 1:
        return _savedJobs;
      case 2:
        return _appliedJobs;
      default:
        return [];
    }
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() => _selectedTab = _tabController.index);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    const primaryBlue = Color(0xFF1A5FCC);

    return Column(
      children: [
        _buildAppBar(primaryBlue),
        _buildTabBar(primaryBlue),
        Expanded(child: _buildBody(primaryBlue)),
      ],
    );
  }

  // ── AppBar ────────────────────────────────────────────────────────────────

  Widget _buildAppBar(Color primaryBlue) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1A5FCC),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(26),
          bottomRight: Radius.circular(26),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x331A5FCC),
            blurRadius: 14,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(6, 6, 16, 20),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(
                  Icons.menu_rounded,
                  color: Colors.white,
                  size: 26,
                ),
                onPressed: () => AppShell.openDrawer(),
              ),
              const SizedBox(width: 2),
              const Expanded(
                child: Text(
                  'Work List',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.2,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.work_outline_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Tab Bar (flat with blue underline, matching screenshot) ───────────────

  Widget _buildTabBar(Color primaryBlue) {
    return Container(
      color: Colors.white,
      child: Row(
        children: List.generate(_tabs.length, (index) {
          final isSelected = _selectedTab == index;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                _tabController.animateTo(index);
                setState(() => _selectedTab = index);
              },
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Text(
                      _tabs[index],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isSelected
                            ? const Color(0xFF1A1D26)
                            : const Color(0xFFADB5C2),
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        fontSize: 11.5,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  // Blue underline for selected
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 2.5,
                    decoration: BoxDecoration(
                      color: isSelected ? primaryBlue : Colors.transparent,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  // ── Body ──────────────────────────────────────────────────────────────────

  Widget _buildBody(Color primaryBlue) {
    final list = _currentList;

    if (list.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.work_off_outlined,
              size: 64,
              color: Colors.grey.shade300,
            ),
            const SizedBox(height: 14),
            Text(
              'No jobs found',
              style: TextStyle(
                color: Colors.grey.shade500,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Check back later for new listings',
              style: TextStyle(color: Colors.grey.shade400, fontSize: 13),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 28),
      itemCount: list.length,
      itemBuilder: (context, index) {
        return _JobCard(
          job: list[index],
          primaryBlue: primaryBlue,
          onBookmarkToggle: () {
            setState(() {
              list[index]['bookmarked'] = !(list[index]['bookmarked'] as bool);
            });
          },
        );
      },
    );
  }
}

// ── Job Card ─────────────────────────────────────────────────────────────────

class _JobCard extends StatelessWidget {
  final Map<String, dynamic> job;
  final Color primaryBlue;
  final VoidCallback onBookmarkToggle;

  const _JobCard({
    required this.job,
    required this.primaryBlue,
    required this.onBookmarkToggle,
  });

  @override
  Widget build(BuildContext context) {
    final chips = job['chips'] as List<String>;
    final isBookmarked = job['bookmarked'] as bool;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 16,
            spreadRadius: 0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () {},
          splashColor: primaryBlue.withOpacity(0.04),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Top row: logo + title + bookmark ──
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Logo
                    _LogoAvatar(
                      letter: job['logoLetter'] as String,
                      color: job['logoColor'] as Color,
                    ),
                    const SizedBox(width: 12),
                    // Title + description
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            job['title'],
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15.5,
                              color: Color(0xFF1A1D26),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            job['description'],
                            style: const TextStyle(
                              color: Color(0xFF8A94A6),
                              fontSize: 12.5,
                              height: 1.4,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Bookmark icon
                    GestureDetector(
                      onTap: onBookmarkToggle,
                      child: Icon(
                        isBookmarked
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border_rounded,
                        color: isBookmarked
                            ? primaryBlue
                            : const Color(0xFFCDD2DB),
                        size: 26,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // ── Chips row ──
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: chips.map((chip) {
                    // First chip (Paid) has outline style; rest are grey filled
                    final isPaid = chip == 'Paid';
                    return _ChipBadge(
                      label: chip,
                      outlined: isPaid,
                      primaryBlue: primaryBlue,
                    );
                  }).toList(),
                ),

                const SizedBox(height: 12),

                // ── Location row ──
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 15,
                      color: Colors.grey.shade500,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      job['location'],
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // ── Divider ──
                Divider(height: 1, color: Colors.grey.shade100),

                const SizedBox(height: 12),

                // ── Bottom row: date + View More ──
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_month_outlined,
                      size: 15,
                      color: Color(0xFF5A6375),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${job['dateLabel']} ${job['date']}',
                      style: const TextStyle(
                        color: Color(0xFF1A1D26),
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5,
                      ),
                    ),
                    const Spacer(),
                    // View More button
                    _ViewMoreButton(primaryBlue: primaryBlue),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Logo Avatar ───────────────────────────────────────────────────────────────

class _LogoAvatar extends StatelessWidget {
  final String letter;
  final Color color;

  const _LogoAvatar({required this.letter, required this.color});

  @override
  Widget build(BuildContext context) {
    // UpX-style: gradient blue rounded square
    final isUpx = letter == 'U';

    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        gradient: isUpx
            ? const LinearGradient(
                colors: [Color(0xFF42A5F5), Color(0xFF1565C0)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        color: isUpx ? null : color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.18),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Text(
          letter,
          style: TextStyle(
            color: isUpx ? Colors.white : color,
            fontSize: letter.length > 1 ? 13 : 20,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

// ── Chip Badge ────────────────────────────────────────────────────────────────

class _ChipBadge extends StatelessWidget {
  final String label;
  final bool outlined;
  final Color primaryBlue;

  const _ChipBadge({
    required this.label,
    required this.outlined,
    required this.primaryBlue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      decoration: BoxDecoration(
        color: outlined ? Colors.white : const Color(0xFFF0F2F8),
        border: outlined
            ? Border.all(color: const Color(0xFFCDD2DB), width: 1.2)
            : null,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: outlined ? const Color(0xFF3A3F4B) : const Color(0xFF5A6375),
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
      ),
    );
  }
}

// ── View More Button ──────────────────────────────────────────────────────────

class _ViewMoreButton extends StatelessWidget {
  final Color primaryBlue;

  const _ViewMoreButton({required this.primaryBlue});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: primaryBlue,
      borderRadius: BorderRadius.circular(30),
      child: InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: () {},
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 22, vertical: 10),
          child: Text(
            'View More',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 13,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ),
    );
  }
}
