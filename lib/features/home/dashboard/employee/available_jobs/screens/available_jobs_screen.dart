// lib/features/common/opportunities/presentation/screens/available_jobs_screen.dart

import 'package:flutter/material.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/features/authentication/presentation/home_screen.dart/jobdetail.dart';


// ═══════════════════════════════════════════════════════════════════════════════
// SAMPLE DATA
// ═══════════════════════════════════════════════════════════════════════════════

final List<JobItem> _sampleJobs = [
  const JobItem(
    id: '1',
    title: 'Sales Executive',
    company: 'Callisol Tech Pvt Ltd',
    fullAddress: 'Nashik, Maharashtra',
    salaryRange: '₹10000 - ₹15000',
    jobType: 'Fresher',
    workMode: 'Onsite',
    postedOn: '01-02-2026',
    expiredOn: '31-12-2026',
    branches: [
      JobBranch('Commerce', 2),
      JobBranch('Business Administration', 1),
    ],
    aboutJob:
    'Responsible for identifying and pursuing new sales opportunities.\n'
        '○  Build and maintain strong customer relationships.\n'
        'Meet and exceed monthly sales targets.',
    keyResponsibility:
    'Excellent communication and negotiation skills.\n'
        'Ability to work independently and in a team.\n'
        'Basic knowledge of CRM tools.',
    aboutCompany:
    'Callisol Tech Pvt Ltd is a growing technology company focused on '
        'innovative sales and marketing solutions for businesses across India.',
    qualifications: [
      'B.Com in Commerce',
      'BBA in Business Administration',
    ],
  ),
  const JobItem(
    id: '2',
    title: 'React Native Developer',
    company: 'UVK technologies Pvt Ltd',
    fullAddress:
    '2nd floor, Adgaonkar plaza,\nTrambakeshwar Rd, near ABB circle,\nNashik, Maharashtra 422005',
    salaryRange: '₹8,000 – ₹12,000 / month',
    jobType: 'Intern',
    workMode: 'Onsite',
    postedOn: '31-01-2026',
    expiredOn: '31-12-2026',
    branches: [
      JobBranch('Computer Science and Engineering', 1),
      JobBranch('Information Technology', 1),
      JobBranch('Electronics', 1),
    ],
    aboutJob:
    'Developing and maintaining cross-platform applications for iOS and Android.\n'
        '○  Leveraging native APIs for deep integrations with both platforms.\n'
        'Diagnosing and fixing bugs and performance bottlenecks.\n'
        'Transitioning existing web features into mobile-friendly components',
    keyResponsibility:
    'Strong knowledge of JavaScript and React logic.\n'
        'Understanding of mobile-specific UI components and navigation.\n'
        'Familiarity with Redux or other state management libraries',
    aboutCompany:
    'UVK Tech Pvt Ltd is a technology-driven company delivering innovative '
        'software solutions in web, mobile, and enterprise application development. '
        'We focus on quality, performance, and client satisfaction.',
    qualifications: [
      'BCA in Information Technology IT',
      'MCA in Computer Science',
    ],
    useAssetLogo: true,
    assetLogoPath: 'assets/images/uvk_logo.png',
  ),
  const JobItem(
    id: '3',
    title: 'DevOps Intern',
    company: 'UVK technologies Pvt Ltd',
    fullAddress:
    '2nd floor, Adgaonkar plaza,\nTrambakeshwar Rd, near ABB circle,\nNashik, Maharashtra 422005',
    salaryRange: '₹10000',
    jobType: 'Intern',
    workMode: 'Onsite',
    postedOn: '31-01-2026',
    expiredOn: '31-12-2026',
    branches: [
      JobBranch('Computer Science and Engineering', 1),
      JobBranch('Information Technology', 1),
    ],
    aboutJob:
    'Assist in managing CI/CD pipelines and deployment processes.\n'
        'Support infrastructure monitoring and alerting.\n'
        'Contribute to containerization using Docker/Kubernetes.',
    keyResponsibility:
    'Basic knowledge of Linux and shell scripting.\n'
        'Understanding of cloud platforms (AWS / GCP / Azure).\n'
        'Familiarity with DevOps tools like Jenkins or GitLab CI.',
    aboutCompany:
    'UVK Tech Pvt Ltd is a technology-driven company delivering innovative '
        'software solutions in web, mobile, and enterprise application development.',
    qualifications: [
      'B.Tech in Computer Science',
      'B.Tech in Information Technology',
    ],
    useAssetLogo: true,
    assetLogoPath: 'assets/images/uvk_logo.png',
  ),
  const JobItem(
    id: '4',
    title: 'Data Scientist',
    company: 'UVK technologies Pvt Ltd',
    fullAddress: 'Nashik city, Maharashtra',
    salaryRange: '₹10000',
    jobType: 'Intern',
    workMode: 'Hybrid',
    postedOn: '31-01-2026',
    expiredOn: '31-12-2026',
    branches: [
      JobBranch('Computer Science and Engineering', 1),
      JobBranch('Data Science', 1),
      JobBranch('Mathematics', 1),
    ],
    aboutJob:
    'Analyze large datasets to uncover trends and insights.\n'
        'Build and deploy machine learning models.\n'
        'Collaborate with engineering and product teams.',
    keyResponsibility:
    'Proficiency in Python and data libraries (Pandas, NumPy, Scikit-learn).\n'
        'Experience with data visualization tools.\n'
        'Strong statistical and analytical skills.',
    aboutCompany:
    'UVK Tech Pvt Ltd is a technology-driven company delivering innovative '
        'software solutions in web, mobile, and enterprise application development.',
    qualifications: [
      'B.Sc in Data Science',
      'M.Sc in Mathematics / Statistics',
    ],
    useAssetLogo: true,
    assetLogoPath: 'assets/images/uvk_logo.png',
  ),
];

// ═══════════════════════════════════════════════════════════════════════════════
// AVAILABLE JOBS SCREEN
// ═══════════════════════════════════════════════════════════════════════════════

class AvailableJobsScreen extends StatefulWidget {
  const AvailableJobsScreen({super.key});

  @override
  State<AvailableJobsScreen> createState() => _AvailableJobsScreenState();
}

class _AvailableJobsScreenState extends State<AvailableJobsScreen> {
  // id '2' pre-saved for demo
  final Set<String> _savedIds = {'2'};

  void _toggleSave(String id) => setState(() =>
  _savedIds.contains(id) ? _savedIds.remove(id) : _savedIds.add(id));

  void _openFilter() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _FilterBottomSheet(),
    );
  }

  void _openDetail(JobItem job) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => JobDetailPage(
          job: job,
          isSaved: _savedIds.contains(job.id),
          onSaveToggle: () => _toggleSave(job.id),
        ),
      ),
    );
  }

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
                    color: Colors.black26, blurRadius: 8, offset: Offset(0, 3)),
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
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: Image.asset(
                    AppAssets.arrowBack,
                    width: 24,
                    height: 24,
                    color: scheme.onPrimary,
                    errorBuilder: (_, __, ___) =>
                        Icon(Icons.arrow_back, color: scheme.onPrimary, size: 24),
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text('Available Jobs',
                      style: context.textTheme.titleLarge
                          ?.copyWith(color: scheme.onPrimary)),
                ),
                // Filter icon — AppAssets.filter exists in assets.dart
                IconButton(
                  onPressed: _openFilter,
                  icon: Image.asset(
                    AppAssets.filter,
                    width: 22,
                    height: 22,
                    color: scheme.onPrimary,
                    errorBuilder: (_, __, ___) =>
                        Icon(Icons.tune, color: scheme.onPrimary, size: 22),
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 4),
              ],
            ),
          ),

          // ── Job list ────────────────────────────────────────────────────────
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              itemCount: _sampleJobs.length,
              itemBuilder: (_, i) {
                final job = _sampleJobs[i];
                final saved = _savedIds.contains(job.id);
                return _JobCard(
                  job: job,
                  isSaved: saved,
                  onSaveToggle: () => _toggleSave(job.id),
                  onTap: () => _openDetail(job),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// JOB CARD
// ═══════════════════════════════════════════════════════════════════════════════

class _JobCard extends StatelessWidget {
  final JobItem job;
  final bool isSaved;
  final VoidCallback onSaveToggle;
  final VoidCallback onTap;

  const _JobCard({
    required this.job,
    required this.isSaved,
    required this.onSaveToggle,
    required this.onTap,
  });

  Color _jobTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'fresher':
        return const Color(0xFF2ECC71);
      case 'intern':
        return const Color(0xFF2563EB);
      default:
        return Colors.grey;
    }
  }

  // 'dd-MM-yyyy' → '31 January'
  String _displayDate(String raw) {
    try {
      final p = raw.split('-');
      if (p.length < 2) return raw;
      const months = [
        '', 'January', 'February', 'March', 'April', 'May', 'June',
        'July', 'August', 'September', 'October', 'November', 'December',
      ];
      return '${int.tryParse(p[0]) ?? p[0]} ${months[int.tryParse(p[1]) ?? 0]}';
    } catch (_) {
      return raw;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.07),
                blurRadius: 8,
                offset: const Offset(0, 3)),
          ],
        ),
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ────────────────────────────────────────────────────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _CardLogo(job: job, size: 52),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(job.title,
                          style: context.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                              color: scheme.onSurface)),
                      const SizedBox(height: 2),
                      Text(job.company,
                          style: context.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurface.withOpacity(0.6))),
                    ],
                  ),
                ),
                // ── Bookmark: same asset, color changes to show filled/unfilled
                // saved   → scheme.primary (solid blue = "filled" appearance)
                // unsaved → Colors.grey.shade400 (faded = "outline" appearance)
                GestureDetector(
                  onTap: onSaveToggle,
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 6, top: 2),
                    child: Image.asset(
                      AppAssets.bookmark,
                      width: 22,
                      height: 22,
                      color: isSaved
                          ? scheme.primary
                          : Colors.grey.shade400,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // ── Location ──────────────────────────────────────────────────────
            Row(
              children: [
                Image.asset(
                  AppAssets.locationSmall,
                  width: 14,
                  height: 14,
                  color: scheme.onSurface.withOpacity(0.5),
                  errorBuilder: (_, __, ___) => Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: scheme.onSurface.withOpacity(0.5)),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    job.fullAddress.replaceAll('\n', ', '),
                    style: context.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurface.withOpacity(0.55)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),

            // ── Date + Job type ───────────────────────────────────────────────
            Row(
              children: [
                Image.asset(
                  AppAssets.history,
                  width: 14,
                  height: 14,
                  color: scheme.onSurface.withOpacity(0.5),
                  errorBuilder: (_, __, ___) => Icon(
                      Icons.calendar_month_outlined,
                      size: 14,
                      color: scheme.onSurface.withOpacity(0.5)),
                ),
                const SizedBox(width: 4),
                Text(
                  _displayDate(job.postedOn),
                  style: context.textTheme.bodySmall
                      ?.copyWith(color: scheme.onSurface.withOpacity(0.55)),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(
                    color: _jobTypeColor(job.jobType),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(job.jobType,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600)),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // ── Salary + work mode pills ──────────────────────────────────────
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _OutlinePill(label: job.salaryRange),
                if (job.workMode == 'Hybrid') _OutlinePill(label: 'Hybrid'),
                _OutlinePill(label: 'Onsite'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// CARD LOGO (asset / network / initials)
// ═══════════════════════════════════════════════════════════════════════════════

class _CardLogo extends StatelessWidget {
  final JobItem job;
  final double size;
  const _CardLogo({required this.job, required this.size});

  @override
  Widget build(BuildContext context) {
    Widget child;
    if (job.useAssetLogo && job.assetLogoPath.isNotEmpty) {
      child = Image.asset(job.assetLogoPath,
          width: size, height: size, fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => _initials());
    } else if (job.logoUrl.isNotEmpty) {
      child = Image.network(job.logoUrl,
          width: size, height: size, fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => _initials());
    } else {
      child = _initials();
    }

    return Container(
      width: size,
      height: size,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 4,
              offset: const Offset(0, 2)),
        ],
      ),
      child: child,
    );
  }

  Widget _initials() {
    const palette = [
      Color(0xFF1ABC9C), Color(0xFF3498DB),
      Color(0xFFE74C3C), Color(0xFF9B59B6),
    ];
    final bg = palette[job.company.length % palette.length];
    return Container(
      color: bg,
      alignment: Alignment.center,
      child: Text(
        job.company.isNotEmpty ? job.company[0].toUpperCase() : 'C',
        style: TextStyle(
            color: Colors.white,
            fontSize: size * 0.42,
            fontWeight: FontWeight.bold),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// FILTER BOTTOM SHEET
// ═══════════════════════════════════════════════════════════════════════════════

class _FilterBottomSheet extends StatefulWidget {
  const _FilterBottomSheet();
  @override
  State<_FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<_FilterBottomSheet> {
  String? _qualification;
  String? _specialization;
  String? _state;
  String? _city;

  static const _qualifications = ['B.Tech', 'BCA', 'MCA', 'MBA', 'B.Sc', 'M.Sc', 'B.Com', 'BBA'];
  static const _specializations = ['Computer Science', 'Information Technology', 'Electronics', 'Mechanical', 'Data Science', 'Commerce'];
  static const _states = ['Maharashtra', 'Delhi', 'Karnataka', 'Gujarat', 'Tamil Nadu'];
  static const _cities = ['Nashik', 'Mumbai', 'Pune', 'Aurangabad', 'Nagpur'];

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return DraggableScrollableSheet(
      initialChildSize: 0.65,
      minChildSize: 0.4,
      maxChildSize: 0.92,
      builder: (_, ctrl) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            // Drag handle
            Container(
              width: 44, height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4)),
            ),
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Filter',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Apply',
                        style: TextStyle(
                            color: scheme.primary,
                            fontWeight: FontWeight.w700,
                            fontSize: 15)),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, thickness: 1),
            // Scrollable fields
            Expanded(
              child: ListView(
                controller: ctrl,
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
                children: [
                  _FilterField(
                    label: 'Qualification',
                    hint: 'Select Qualification',
                    value: _qualification,
                    items: _qualifications,
                    onChanged: (v) => setState(() => _qualification = v),
                  ),
                  const SizedBox(height: 20),
                  _FilterField(
                    label: 'Specialization',
                    hint: 'Please Select Category',
                    value: _specialization,
                    items: _specializations,
                    onChanged: (v) => setState(() => _specialization = v),
                  ),
                  const SizedBox(height: 20),
                  _FilterField(
                    label: 'State',
                    hint: 'Select State',
                    value: _state,
                    items: _states,
                    onChanged: (v) => setState(() => _state = v),
                  ),
                  const SizedBox(height: 20),
                  _FilterField(
                    label: 'City',
                    hint: 'Select City',
                    value: _city,
                    items: _cities,
                    onChanged: (v) => setState(() => _city = v),
                  ),
                  const SizedBox(height: 28),
                  OutlinedButton(
                    onPressed: () => setState(() {
                      _qualification = _specialization = _state = _city = null;
                    }),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: scheme.primary),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text('Clear All',
                        style: TextStyle(
                            color: scheme.primary,
                            fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterField extends StatelessWidget {
  final String label, hint;
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _FilterField({
    required this.label,
    required this.hint,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              hint: Text(hint,
                  style: TextStyle(
                      color: Colors.grey.shade500, fontSize: 14)),
              value: value,
              items: items
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: onChanged,
              icon: const Icon(Icons.keyboard_arrow_down),
            ),
          ),
        ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// SHARED OUTLINE PILL
// ═══════════════════════════════════════════════════════════════════════════════

class _OutlinePill extends StatelessWidget {
  final String label;
  const _OutlinePill({required this.label});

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
          style: TextStyle(
              fontSize: 12, color: scheme.onSurface.withOpacity(0.7))),
    );
  }
}