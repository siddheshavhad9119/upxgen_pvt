/*
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';

// ═══════════════════════════════════════════════
// SCREEN 1 — JOB DETAIL PAGE
// ═══════════════════════════════════════════════

class JobDetailPage extends StatefulWidget {
  const JobDetailPage({super.key});

  @override
  State<JobDetailPage> createState() => _JobDetailPageState();
}

class _JobDetailPageState extends State<JobDetailPage> {
  int _selectedTab = 0;

  void _showApplyDialog() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => ApplyDialog(
        qualifications: const [
          'BCA in Information Technology IT',
          'MCA in Computer Science',
        ],
        onApplySuccess: () {
         // context.push(AppRoutes.congratulations);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ── Blue rounded AppBar ─────────────────────────────────────────
          Container(
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: const BorderRadius.only(
                bottomLeft:  Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              boxShadow: const [
                BoxShadow(color: Colors.black26,
                    blurRadius: 8, offset: Offset(0, 3)),
              ],
            ),
            padding: EdgeInsets.only(
              top:    MediaQuery.of(context).padding.top + 12,
              bottom: 16, left: 8, right: 16,
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => context.pop(),
                  icon: Icon(Icons.arrow_back,
                      color: scheme.onPrimary, size: 24),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 8),
                Text('Job Details',
                    style: context.textTheme.titleLarge
                        ?.copyWith(color: scheme.onPrimary)),
              ],
            ),
          ),

          // ── Scrollable body ─────────────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Company Header
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 64, height: 64,
                        decoration: BoxDecoration(
                          color: Colors.red.shade700,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey.shade300),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 6,
                                offset: const Offset(0, 2)),
                          ],
                        ),
                        alignment: Alignment.center,
                        child: const Text('UVK',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Mobile App Developer - Flutter',
                                style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            const Text('UVK technologies Pvt Ltd',
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87)),
                            const SizedBox(height: 4),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(AppAssets.baselineLocationOn24,
                                    width: 15, height: 15,
                                    color: Colors.grey),
                                const SizedBox(width: 4),
                                const Expanded(
                                  child: Text(
                                    '2nd floor, Adgaonkar plaza, Trambakeshwar Rd, near ABB circle, Nashik, Maharashtra 422005',
                                    style: TextStyle(
                                        fontSize: 12, color: Colors.grey),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Salary & Type
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 7),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade400),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text('₹8,000 –',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87)),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 7),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [
                            scheme.primary,
                            const Color(0xFF64B5F6),
                          ]),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: const Text('Intern',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13)),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  _dateRow('Posted On 31-01-2026'),
                  const SizedBox(height: 6),
                  _dateRow('Expired On 11-12-2026'),
                  const SizedBox(height: 14),

                  // Work Mode Tags
                  Row(
                    children: [
                      _modeChip('Hybrid'),
                      const SizedBox(width: 8),
                      _modeChip('Onsite'),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Qualification Chips — FIX: wrapped in Wrap to prevent overflow
                  Wrap(
                    spacing: 8, runSpacing: 8,
                    children: [
                      _qualificationChip(
                        'Computer Science and Engineering',
                        count: '1',
                        color: const Color(0xFFB5E61D),
                        textColor: Colors.black87,
                      ),
                      _qualificationChip(
                        'BCA in Information Technology IT',
                        count: '1',
                        color: const Color(0xFFBBDEFB),
                        textColor: Colors.black87,
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 9),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: const Text('+1 More',
                            style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Colors.black54)),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Tab Bar
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFBBDEFB),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      children: [
                        Expanded(child: _tabBtn('Job Description', 0)),
                        Expanded(child: _tabBtn('Company', 1)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Tab Content
                  if (_selectedTab == 0) ...[
                    _sectionTitle('About Job'),
                    const SizedBox(height: 8),
                    const Text(
                      'Join us to build the UPXGEN mobile experience. You will be responsible for:\n'
                          'Developing cross-platform mobile apps for Android and iOS.\n'
                          'Implementing smooth UI animations and state management.\n'
                          'Integrating third-party APIs and Firebase services.\n'
                          'Working on deep-linking and app store deployment',
                      style: TextStyle(
                          fontSize: 14, color: Colors.black54, height: 1.6),
                    ),
                    const SizedBox(height: 20),
                    _sectionTitle('Key Responsibility'),
                    const SizedBox(height: 8),
                    const Text(
                      'Knowledge of Dart (for Flutter) or JavaScript (for React Native).\n'
                          'Basic understanding of mobile app lifecycles.\n'
                          'A portfolio or personal project in the app store/GitHub is a plus.',
                      style: TextStyle(
                          fontSize: 14, color: Colors.black54, height: 1.6),
                    ),
                  ] else ...[
                    _sectionTitle('About Company'),
                    const SizedBox(height: 8),
                    const Text(
                      'UVK Technologies Pvt Ltd is a fast-growing tech company based in Nashik, Maharashtra. '
                          'We build innovative digital solutions for businesses across India and globally. '
                          'Our team is passionate about technology, learning, and delivering quality products.',
                      style: TextStyle(
                          fontSize: 14, color: Colors.black54, height: 1.6),
                    ),
                  ],

                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),

      // Apply button
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        child: SizedBox(
          height: 54,
          child: ElevatedButton(
            onPressed: _showApplyDialog,
            style: ElevatedButton.styleFrom(
              backgroundColor: context.colorScheme.primary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 3,
            ),
            child: const Text('Apply',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 0.5)),
          ),
        ),
      ),
    );
  }

  Widget _tabBtn(String label, int idx) {
    final selected = _selectedTab == idx;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = idx),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFF0D2B55)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        alignment: Alignment.center,
        child: Text(label,
            style: TextStyle(
                color: selected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.bold,
                fontSize: 14)),
      ),
    );
  }

  Widget _dateRow(String text) => Row(
    children: [
      Image.asset(AppAssets.history,
          width: 18, height: 18,
          color: Colors.black54,
          errorBuilder: (_, __, ___) =>
          const Icon(Icons.calendar_month_outlined,
              size: 18, color: Colors.black54)),
      const SizedBox(width: 8),
      Text(text,
          style: const TextStyle(
              fontSize: 14, color: Colors.black87)),
    ],
  );

  Widget _modeChip(String label) => Container(
    padding: const EdgeInsets.symmetric(
        horizontal: 18, vertical: 8),
    decoration: BoxDecoration(
      color: const Color(0xFFBBDEFB),
      borderRadius: BorderRadius.circular(24),
    ),
    child: Text(label,
        style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.black87)),
  );

  // ── FIX: use Flexible on label text to prevent overflow ────────────────
  Widget _qualificationChip(String label,
      {required String count,
        required Color color,
        required Color textColor}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(                          // ← FIX: prevents overflow
            child: Text(label,
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: textColor)),
          ),
          const SizedBox(width: 8),
          Image.asset(AppAssets.baselinePerson24,
              width: 16, height: 16,
              color: textColor),
          const SizedBox(width: 2),
          Text(count,
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: textColor)),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) => Text(title,
      style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.bold,
          color: Colors.black));
}

// ═══════════════════════════════════════════════
// SCREEN 2 — APPLY DIALOG
// ═══════════════════════════════════════════════

class ApplyDialog extends StatefulWidget {
  final List<String> qualifications;
  final VoidCallback onApplySuccess;

  const ApplyDialog({
    super.key,
    required this.qualifications,
    required this.onApplySuccess,
  });

  @override
  State<ApplyDialog> createState() => _ApplyDialogState();
}

class _ApplyDialogState extends State<ApplyDialog> {
  late Map<String, bool> _selected;

  @override
  void initState() {
    super.initState();
    _selected = {for (var q in widget.qualifications) q: false};
  }

  void _onApply() {
    final anySelected = _selected.values.any((v) => v);
    if (!anySelected) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one qualification.'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    Navigator.of(context).pop();
    widget.onApplySuccess();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Dialog(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16)),
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(
          horizontal: 32, vertical: 24),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Close
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Image.asset(
                  AppAssets.reject,
                  width: 22, height: 22,
                  color: Colors.black54,
                  errorBuilder: (_, __, ___) =>
                  const Icon(Icons.close, size: 22, color: Colors.black54),
                ),
              ),
            ),
            const SizedBox(height: 8),

            // Checkboxes
            ...widget.qualifications.map((q) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  SizedBox(
                    width: 28, height: 28,
                    child: Checkbox(
                      value: _selected[q] ?? false,
                      onChanged: (val) => setState(
                              () => _selected[q] = val ?? false),
                      activeColor: scheme.primary,
                      side: BorderSide(
                          color: scheme.primary, width: 1.5),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(q,
                        style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87)),
                  ),
                ],
              ),
            )),

            const SizedBox(height: 20),

            // Apply button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _onApply,
                style: ElevatedButton.styleFrom(
                  backgroundColor: scheme.primary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  elevation: 2,
                ),
                child: const Text('Apply',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 0.5)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════
// SCREEN 3 — CONGRATULATIONS PAGE
// ═══════════════════════════════════════════════

class CongratulationsPage extends StatefulWidget {
  const CongratulationsPage({super.key});

  @override
  State<CongratulationsPage> createState() => _CongratulationsPageState();
}

class _CongratulationsPageState extends State<CongratulationsPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double>   _scaleAnim;
  late Animation<double>   _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _scaleAnim =
        CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    _fadeAnim =
        CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Animated check icon
                    ScaleTransition(
                      scale: _scaleAnim,
                      child: Container(
                        width: 90, height: 90,
                        decoration: const BoxDecoration(
                          color: Color(0xFF5C6BC0),
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(20),
                        child: Image.asset(
                          AppAssets.finalCheck,
                          color: Colors.white,
                          errorBuilder: (_, __, ___) =>
                          const Icon(Icons.check,
                              color: Colors.white, size: 52),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),

                    FadeTransition(
                      opacity: _fadeAnim,
                      child: const Text(
                        'Congratulations!! Your applications has been submitted.',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                            height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Back to Home
          Padding(
            padding:
            const EdgeInsets.fromLTRB(16, 8, 16, 32),
            child: SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: () => context.go(AppRoutes.intern),
                style: ElevatedButton.styleFrom(
                  backgroundColor: scheme.primary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 3,
                ),
                child: const Text('BACK TO HOME',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}*/


// lib/features/authentication/presentation/home_screen.dart/jobdetail.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// MODEL
// ═══════════════════════════════════════════════════════════════════════════════

class JobBranch {
  final String name;
  final int count;
  const JobBranch(this.name, this.count);
}

class JobItem {
  final String id;
  final String title;
  final String company;
  final String fullAddress;
  final String salaryRange;
  final String jobType;      // 'Intern' | 'Fresher' | 'Experienced'
  final String workMode;     // 'Onsite' | 'Remote' | 'Hybrid'
  final String postedOn;     // 'dd-MM-yyyy'
  final String expiredOn;    // 'dd-MM-yyyy'
  final List<JobBranch> branches;
  final String aboutJob;
  final String keyResponsibility;
  final String aboutCompany;
  final List<String> qualifications;
  final bool useAssetLogo;
  final String assetLogoPath;
  final String logoUrl;

  const JobItem({
    required this.id,
    required this.title,
    required this.company,
    required this.fullAddress,
    required this.salaryRange,
    required this.jobType,
    required this.workMode,
    required this.postedOn,
    required this.expiredOn,
    required this.branches,
    required this.aboutJob,
    required this.keyResponsibility,
    required this.aboutCompany,
    required this.qualifications,
    this.useAssetLogo = false,
    this.assetLogoPath = '',
    this.logoUrl = '',
  });
}

// ═══════════════════════════════════════════════════════════════════════════════
// JOB DETAIL PAGE
// ═══════════════════════════════════════════════════════════════════════════════

class JobDetailPage extends StatefulWidget {
  final JobItem? job;
  final bool isSaved;
  final VoidCallback? onSaveToggle;

  const JobDetailPage({
    super.key,
    this.job,
    this.isSaved = false,
    this.onSaveToggle,
  });

  @override
  State<JobDetailPage> createState() => _JobDetailPageState();
}

class _JobDetailPageState extends State<JobDetailPage> {
  int _selectedTab = 0;
  late bool _isSaved;

  // ── Demo data (used when opened standalone via GoRouter) ───────────────────
  static final _demo = JobItem(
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
    branches: const [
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
    qualifications: const [
      'BCA in Information Technology IT',
      'MCA in Computer Science',
    ],
    useAssetLogo: true,
    assetLogoPath: 'assets/images/uvk_logo.png',
  );

  JobItem get _job => widget.job ?? _demo;

  @override
  void initState() {
    super.initState();
    _isSaved = widget.isSaved;
  }

  void _showApplyDialog() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => ApplyDialog(
        qualifications: _job.qualifications,
        onApplySuccess: () {
          // context.push(AppRoutes.congratulations);
        },
      ),
    );
  }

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

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final job = _job;

    final visibleBranches = job.branches.take(2).toList();
    final extraCount = job.branches.length - 2;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ── Blue rounded AppBar ───────────────────────────────────────────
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
              right: 16,
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    if (Navigator.of(context).canPop()) {
                      Navigator.of(context).pop();
                    } else {
                      context.pop();
                    }
                  },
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
                Text('Job Details',
                    style: context.textTheme.titleLarge
                        ?.copyWith(color: scheme.onPrimary)),
              ],
            ),
          ),

          // ── Scrollable body ───────────────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Company Header ────────────────────────────────────────
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _CompanyLogo(job: job, size: 64),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(job.title,
                                style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text(job.company,
                                style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87)),
                            const SizedBox(height: 6),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(
                                  AppAssets.baselineLocationOn24,
                                  width: 14,
                                  height: 14,
                                  color: Colors.grey,
                                  errorBuilder: (_, __, ___) => const Icon(
                                      Icons.location_on_outlined,
                                      size: 14,
                                      color: Colors.grey),
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    job.fullAddress,
                                    style: const TextStyle(
                                        fontSize: 12, color: Colors.grey),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // ── Salary + Job Type ─────────────────────────────────────
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade400),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(job.salaryRange,
                              style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black87)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 22, vertical: 8),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [
                            scheme.primary,
                            const Color(0xFF64B5F6),
                          ]),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Text(job.jobType,
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13)),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  // ── Posted / Expired dates ────────────────────────────────
                  _dateRow('Posted On ${job.postedOn}'),
                  const SizedBox(height: 6),
                  _dateRow('Expired On ${job.expiredOn}'),

                  const SizedBox(height: 14),

                  // ── Work Mode Chips ───────────────────────────────────────
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (job.workMode == 'Hybrid') _modeChip('Hybrid'),
                      _modeChip('Onsite'),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // ── Branch Chips ──────────────────────────────────────────
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ...visibleBranches.map((b) => _qualificationChip(
                        b.name,
                        count: '${b.count}',
                        scheme: scheme,
                      )),
                      if (extraCount > 0)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 9),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Text('+$extraCount More',
                              style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black54)),
                        ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // ── Tab Toggle ────────────────────────────────────────────
                  Container(
                    height: 46,
                    decoration: BoxDecoration(
                      color: scheme.primary.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                            child: _tabBtn('Job Description', 0, scheme)),
                        Expanded(child: _tabBtn('Company', 1, scheme)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── Tab Content ───────────────────────────────────────────
                  if (_selectedTab == 0) ...[
                    _sectionTitle('About Job'),
                    const SizedBox(height: 8),
                    Text(job.aboutJob,
                        style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                            height: 1.65)),
                    const SizedBox(height: 20),
                    _sectionTitle('Key Responsibility'),
                    const SizedBox(height: 8),
                    Text(job.keyResponsibility,
                        style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                            height: 1.65)),
                  ] else ...[
                    _sectionTitle('About ${job.company}'),
                    const SizedBox(height: 8),
                    Text(job.aboutCompany,
                        style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                            height: 1.65)),
                  ],

                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),

      // ── Apply Button ──────────────────────────────────────────────────────
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: SizedBox(
            height: 54,
            child: ElevatedButton(
              onPressed: _showApplyDialog,
              style: ElevatedButton.styleFrom(
                backgroundColor: scheme.primary,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                elevation: 3,
              ),
              child: const Text('Apply',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 0.5)),
            ),
          ),
        ),
      ),
    );
  }

  // ── Tab button ──────────────────────────────────────────────────────────────
  Widget _tabBtn(String label, int idx, ColorScheme scheme) {
    final selected = _selectedTab == idx;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = idx),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        margin: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: selected ? scheme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        alignment: Alignment.center,
        child: Text(label,
            style: TextStyle(
                color: selected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.bold,
                fontSize: 14)),
      ),
    );
  }

  // ── Date row (uses AppAssets.history) ───────────────────────────────────────
  Widget _dateRow(String text) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 0),
    child: Row(
      children: [
        Image.asset(
          AppAssets.history,
          width: 18,
          height: 18,
          color: Colors.black54,
          errorBuilder: (_, __, ___) => const Icon(
              Icons.calendar_month_outlined,
              size: 18,
              color: Colors.black54),
        ),
        const SizedBox(width: 8),
        Text(text,
            style: const TextStyle(
                fontSize: 14, color: Colors.black87)),
      ],
    ),
  );

  // ── Work mode chip ──────────────────────────────────────────────────────────
  Widget _modeChip(String label) => Container(
    padding:
    const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
    decoration: BoxDecoration(
      color: const Color(0xFFBBDEFB),
      borderRadius: BorderRadius.circular(24),
    ),
    child: Text(label,
        style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.black87)),
  );

  // ── Branch / qualification chip ─────────────────────────────────────────────
  Widget _qualificationChip(String label,
      {required String count, required ColorScheme scheme}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: scheme.primary.withOpacity(0.13),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(label,
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: scheme.primary)),
          ),
          const SizedBox(width: 8),
          Image.asset(
            AppAssets.baselinePerson24,
            width: 15,
            height: 15,
            color: scheme.primary,
            errorBuilder: (_, __, ___) =>
                Icon(Icons.person, size: 15, color: scheme.primary),
          ),
          const SizedBox(width: 2),
          Text(count,
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: scheme.primary)),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) => Text(title,
      style: const TextStyle(
          fontSize: 17, fontWeight: FontWeight.bold, color: Colors.black));
}

// ═══════════════════════════════════════════════════════════════════════════════
// COMPANY LOGO
// ═══════════════════════════════════════════════════════════════════════════════

class _CompanyLogo extends StatelessWidget {
  final JobItem job;
  final double size;
  const _CompanyLogo({required this.job, required this.size});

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
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(0, 2)),
        ],
      ),
      child: child,
    );
  }

  Widget _initials() {
    const colors = [
      Color(0xFF1565C0), Color(0xFF2E7D32),
      Color(0xFFE65100), Color(0xFF6A1B9A),
    ];
    final bg = colors[job.company.length % colors.length];
    return Container(
      color: bg,
      alignment: Alignment.center,
      child: Text(
        job.company.isNotEmpty ? job.company[0].toUpperCase() : 'C',
        style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: size * 0.4),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// APPLY DIALOG
// ═══════════════════════════════════════════════════════════════════════════════

class ApplyDialog extends StatefulWidget {
  final List<String> qualifications;
  final VoidCallback onApplySuccess;

  const ApplyDialog({
    super.key,
    required this.qualifications,
    required this.onApplySuccess,
  });

  @override
  State<ApplyDialog> createState() => _ApplyDialogState();
}

class _ApplyDialogState extends State<ApplyDialog> {
  late Map<String, bool> _selected;

  @override
  void initState() {
    super.initState();
    _selected = {for (var q in widget.qualifications) q: false};
  }

  void _onApply() {
    final anySelected = _selected.values.any((v) => v);
    if (!anySelected) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one qualification.'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    Navigator.of(context).pop();
    widget.onApplySuccess();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: Colors.white,
      insetPadding:
      const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Close
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Image.asset(
                  AppAssets.reject,
                  width: 22,
                  height: 22,
                  color: Colors.black54,
                  errorBuilder: (_, __, ___) =>
                  const Icon(Icons.close, size: 22, color: Colors.black54),
                ),
              ),
            ),
            const SizedBox(height: 4),
            // Title
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: scheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text('Select Qualification',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: scheme.primary)),
            ),
            const SizedBox(height: 12),
            // Checkboxes
            ...widget.qualifications.map((q) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  SizedBox(
                    width: 28,
                    height: 28,
                    child: Checkbox(
                      value: _selected[q] ?? false,
                      onChanged: (val) =>
                          setState(() => _selected[q] = val ?? false),
                      activeColor: scheme.primary,
                      side: BorderSide(color: scheme.primary, width: 1.5),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(q,
                        style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87)),
                  ),
                ],
              ),
            )),
            const SizedBox(height: 20),
            // Apply button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _onApply,
                style: ElevatedButton.styleFrom(
                  backgroundColor: scheme.primary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  elevation: 2,
                ),
                child: const Text('Apply',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 0.5)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// CONGRATULATIONS PAGE
// ═══════════════════════════════════════════════════════════════════════════════

class CongratulationsPage extends StatefulWidget {
  const CongratulationsPage({super.key});

  @override
  State<CongratulationsPage> createState() => _CongratulationsPageState();
}

class _CongratulationsPageState extends State<CongratulationsPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _scaleAnim =
        CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    _fadeAnim =
        CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ScaleTransition(
                      scale: _scaleAnim,
                      child: Container(
                        width: 90,
                        height: 90,
                        decoration: const BoxDecoration(
                          color: Color(0xFF5C6BC0),
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(20),
                        child: Image.asset(
                          AppAssets.finalCheck,
                          color: Colors.white,
                          errorBuilder: (_, __, ___) => const Icon(
                              Icons.check, color: Colors.white, size: 52),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    FadeTransition(
                      opacity: _fadeAnim,
                      child: const Text(
                        'Congratulations!! Your application has been submitted.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                            height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            child: SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: () => context.go(AppRoutes.intern),
                style: ElevatedButton.styleFrom(
                  backgroundColor: scheme.primary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 3,
                ),
                child: const Text('BACK TO HOME',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}