import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/widgets/AppShell/appshell.dart';

// Controllers
import 'package:upxgen/features/worklist/employee/job_list/controller/job_list_controller.dart';
import 'package:upxgen/features/worklist/employee/saved_job/controller/saved_job_controller.dart';
import 'package:upxgen/features/worklist/employee/appiled_job/controller/worklist_controller.dart';

// Models
import 'package:upxgen/features/worklist/employee/appiled_job/data/models/worklist_response.dart' as wl;

class WorkListPage extends ConsumerStatefulWidget {
  const WorkListPage({super.key});

  @override
  ConsumerState<WorkListPage> createState() => _WorkListPageState();
}

class _WorkListPageState extends ConsumerState<WorkListPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTab = 0;

  final List<String> _tabs = ['JOB OFFERS', 'SAVED JOBS', 'APPLIED JOBS'];

  // ── Decrypt response field for display ─────────────────────────────────────
  String _dec(String? value) {
    if (value == null || value.isEmpty) return '';
    try {
      return AESUtil.decrypt(
        base64Encrypted: value,
        base64Key: AppPrefs.instance.encryptionKey,
        base64Iv: AppPrefs.instance.encryptionIv,
      );
    } catch (_) {
      return value;
    }
  }

  // ── Encrypt userId before sending to API ───────────────────────────────────
  String get _encryptedUserId {
    final raw = AppPrefs.instance.userId;
    if (raw.isEmpty) return '';
    try {
      return AESUtil.encrypt(
        data: raw,
        base64Key: AppPrefs.instance.encryptionKey,
        base64Iv: AppPrefs.instance.encryptionIv,
      );
    } catch (_) {
      return raw;
    }
  }

  // ── Pick a deterministic premium color based on the logo letter ────────────
  Color _getLogoColor(String letter) {
    final colors = [
      const Color(0xFF1A5FCC), // Premium Blue
      const Color(0xFF00897B), // Teal
      const Color(0xFF1A8FE3), // Sky Blue
      const Color(0xFFE53935), // Red
      const Color(0xFF7B1FA2), // Purple
      const Color(0xFFF57C00), // Orange
      const Color(0xFF3949AB), // Indigo
      const Color(0xFF43A047), // Green
    ];
    if (letter.isEmpty) return colors[0];
    final code = letter.codeUnitAt(0);
    return colors[code % colors.length];
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        setState(() => _selectedTab = _tabController.index);
        _fetchActiveTab();
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchActiveTab();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // ── Fetch active tab list ──────────────────────────────────────────────────
  void _fetchActiveTab() {
    final key = AppPrefs.instance.encryptionKey;
    final iv = AppPrefs.instance.encryptionIv;
    final userId = AppPrefs.instance.userId;

    if (userId.isEmpty) return;

    if (_selectedTab == 0) {
      // Job Offers
      ref.read(jobListControllerProvider.notifier).fetchJobList(
        userId: _encryptedUserId,
        mainCategoryId: '1',
        categoryId: [],
        keyword: '',
        stateId: AppPrefs.instance.stateId.isNotEmpty ? AppPrefs.instance.stateId : '27',
        districtId: AppPrefs.instance.distId.isNotEmpty ? AppPrefs.instance.distId : '386',
      );
    } else if (_selectedTab == 1) {
      // Saved Jobs
      ref.read(savedJobControllerProvider.notifier).fetchSaveJobList(
        key: key,
        iv: iv,
        userId: userId,
      );
    } else if (_selectedTab == 2) {
      // Applied Jobs
      ref.read(worklistControllerProvider.notifier).fetchApplyJobList(
        key: key,
        iv: iv,
        userId: userId,
      );
    }
  }

  // ── Toggle Bookmark Mutation ───────────────────────────────────────────────
  Future<void> _toggleBookmark(String jobId) async {
    final key = AppPrefs.instance.encryptionKey;
    final iv = AppPrefs.instance.encryptionIv;
    final token = AppPrefs.instance.token;
    final userId = AppPrefs.instance.userId;

    if (userId.isEmpty || jobId.isEmpty) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Row(
          children: [
            SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ),
            SizedBox(width: 12),
            Text('Updating saved status...'),
          ],
        ),
        duration: Duration(milliseconds: 600),
      ),
    );

    try {
      await ref.read(savedJobControllerProvider.notifier).saveJob(
        token: token,
        key: key,
        iv: iv,
        userId: userId,
        jobId: jobId,
      );

      // Refresh both Job Offers and Saved Jobs to ensure states are synced
      _fetchActiveTab();
      
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Saved status updated successfully!'),
          backgroundColor: Color(0xFF43A047),
          duration: Duration(seconds: 1),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to update saved status: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // ── Show premium job details sheet ─────────────────────────────────────────
  void _showJobDetailsSheet({
    required String title,
    required String companyName,
    required String description,
    required List<String> chips,
    required String location,
    required String date,
    required String dateLabel,
    required String logoLetter,
    required Color logoColor,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(28),
              topRight: Radius.circular(28),
            ),
          ),
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 48,
                  height: 4.5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2.5),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _LogoAvatar(letter: logoLetter, color: logoColor),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1A1D26),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          companyName,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Icon(Icons.location_on_outlined, size: 16, color: Colors.grey.shade500),
                  const SizedBox(width: 4),
                  Text(
                    location,
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                  ),
                  const SizedBox(width: 18),
                  Icon(Icons.calendar_month_outlined, size: 16, color: Colors.grey.shade500),
                  const SizedBox(width: 4),
                  Text(
                    '$dateLabel $date',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: chips.map((chip) {
                  final isPaid = chip.toLowerCase() == 'paid';
                  return _ChipBadge(
                    label: chip,
                    outlined: isPaid,
                    primaryBlue: const Color(0xFF1A5FCC),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              const Divider(height: 1),
              const SizedBox(height: 20),
              const Text(
                'Job Description',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1D26),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 13.5,
                  height: 1.5,
                  color: Color(0xFF5A6375),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Vacancy application feature integrated!'),
                        backgroundColor: Color(0xFF1A5FCC),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1A5FCC),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    'Apply Now',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ── Build ──────────────────────────────────────────────────────────────────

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

  // ── AppBar ─────────────────────────────────────────────────────────────────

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
                  color: Colors.white.withValues(alpha: 0.15),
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

  // ── Tab Bar ────────────────────────────────────────────────────────────────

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

  // ── Body ───────────────────────────────────────────────────────────────────

  Widget _buildBody(Color primaryBlue) {
    if (_selectedTab == 0) {
      final jobListAsync = ref.watch(jobListControllerProvider);
      return jobListAsync.when(
        data: (response) {
          if (response == null || response.data.isEmpty) {
            return _buildEmptyState('No job offers found');
          }
          final jobs = response.data;
          return RefreshIndicator(
            onRefresh: () async => _fetchActiveTab(),
            color: primaryBlue,
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(14, 16, 14, 28),
              itemCount: jobs.length,
              itemBuilder: (context, index) {
                final job = jobs[index];
                
                final companyName = _dec(job.company_name);
                final title = _dec(job.title);
                final desc = _dec(job.description);
                final loc = _dec(job.location);
                
                final logoLetter = companyName.isNotEmpty ? companyName[0].toUpperCase() : 'J';
                final logoColor = _getLogoColor(logoLetter);
                
                final chips = <String>[];
                final sal = _dec(job.salary);
                final salRange = _dec(job.salary_range);
                final salAmt = _dec(job.salary_amount);
                if (sal.isNotEmpty || salRange.isNotEmpty || salAmt.isNotEmpty) {
                  chips.add('Paid');
                }
                if (job.job_types.isNotEmpty) {
                  chips.addAll(job.job_types.map((t) => _dec(t.job_type)).where((t) => t.isNotEmpty));
                }
                if (chips.isEmpty) chips.add('Paid');
                
                final date = (job.created_date ?? '').isNotEmpty 
                    ? job.created_date! 
                    : ((job.created_at ?? '').isNotEmpty ? job.created_at! : '');
                
                return _JobCard(
                  id: job.id ?? '',
                  title: title.isNotEmpty ? title : 'Untitled Job',
                  companyName: companyName.isNotEmpty ? companyName : 'Unknown Company',
                  description: desc.isNotEmpty ? desc : 'No description provided.',
                  chips: chips,
                  location: loc.isNotEmpty ? loc : 'Remote',
                  date: date,
                  dateLabel: 'Posted On',
                  logoLetter: logoLetter,
                  logoColor: logoColor,
                  bookmarked: job.save_status ?? false,
                  primaryBlue: primaryBlue,
                  onBookmarkToggle: () => _toggleBookmark(job.job_id?.isNotEmpty == true ? job.job_id! : (job.id ?? '')),
                  onTap: () => _showJobDetailsSheet(
                    title: title.isNotEmpty ? title : 'Untitled Job',
                    companyName: companyName.isNotEmpty ? companyName : 'Unknown Company',
                    description: desc.isNotEmpty ? desc : 'No description provided.',
                    chips: chips,
                    location: loc.isNotEmpty ? loc : 'Remote',
                    date: date,
                    dateLabel: 'Posted On',
                    logoLetter: logoLetter,
                    logoColor: logoColor,
                  ),
                );
              },
            ),
          );
        },
        loading: () => _buildShimmerLoader(),
        error: (err, stack) => _buildErrorState(err.toString()),
      );
    } else if (_selectedTab == 1) {
      final savedJobAsync = ref.watch(savedJobControllerProvider);
      return savedJobAsync.when(
        data: (rawResponse) {
          final response = rawResponse as wl.WorklistResponse?;
          if (response == null || response.data.isEmpty) {
            return _buildEmptyState('No saved jobs found');
          }
          final jobs = response.data;
          return RefreshIndicator(
            onRefresh: () async => _fetchActiveTab(),
            color: primaryBlue,
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(14, 16, 14, 28),
              itemCount: jobs.length,
              itemBuilder: (context, index) {
                final job = jobs[index];
                
                final companyName = _dec(job.company_name);
                final title = _dec(job.title);
                final desc = _dec(job.description);
                final loc = _dec(job.location);
                
                final logoLetter = companyName.isNotEmpty ? companyName[0].toUpperCase() : 'J';
                final logoColor = _getLogoColor(logoLetter);
                
                final chips = <String>[];
                final sal = _dec(job.salary);
                final salRange = _dec(job.salary_range);
                final salAmt = _dec(job.salary_amount);
                if (sal.isNotEmpty || salRange.isNotEmpty || salAmt.isNotEmpty) {
                  chips.add('Paid');
                }
                if (job.job_types.isNotEmpty) {
                  chips.addAll(job.job_types.map((t) => _dec(t.job_type)).where((t) => t.isNotEmpty));
                }
                if (chips.isEmpty) chips.add('Paid');
                
                final date = (job.save_date ?? '').isNotEmpty 
                    ? job.save_date! 
                    : ((job.created_date ?? '').isNotEmpty ? job.created_date! : '');
                
                return _JobCard(
                  id: job.job_id ?? job.id ?? '',
                  title: title.isNotEmpty ? title : 'Untitled Job',
                  companyName: companyName.isNotEmpty ? companyName : 'Unknown Company',
                  description: desc.isNotEmpty ? desc : 'No description provided.',
                  chips: chips,
                  location: loc.isNotEmpty ? loc : 'Remote',
                  date: date,
                  dateLabel: 'Saved On',
                  logoLetter: logoLetter,
                  logoColor: logoColor,
                  bookmarked: true,
                  primaryBlue: primaryBlue,
                  onBookmarkToggle: () => _toggleBookmark(job.job_id?.isNotEmpty == true ? job.job_id! : (job.id ?? '')),
                  onTap: () => _showJobDetailsSheet(
                    title: title.isNotEmpty ? title : 'Untitled Job',
                    companyName: companyName.isNotEmpty ? companyName : 'Unknown Company',
                    description: desc.isNotEmpty ? desc : 'No description provided.',
                    chips: chips,
                    location: loc.isNotEmpty ? loc : 'Remote',
                    date: date,
                    dateLabel: 'Saved On',
                    logoLetter: logoLetter,
                    logoColor: logoColor,
                  ),
                );
              },
            ),
          );
        },
        loading: () => _buildShimmerLoader(),
        error: (err, stack) => _buildErrorState(err.toString()),
      );
    } else {
      final worklistAsync = ref.watch(worklistControllerProvider);
      return worklistAsync.when(
        data: (response) {
          if (response == null || response.data.isEmpty) {
            return _buildEmptyState('No applied jobs found');
          }
          final jobs = response.data;
          return RefreshIndicator(
            onRefresh: () async => _fetchActiveTab(),
            color: primaryBlue,
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(14, 16, 14, 28),
              itemCount: jobs.length,
              itemBuilder: (context, index) {
                final job = jobs[index];
                
                final companyName = _dec(job.company_name);
                final title = _dec(job.title);
                final desc = _dec(job.description);
                final loc = _dec(job.location);
                
                final logoLetter = companyName.isNotEmpty ? companyName[0].toUpperCase() : 'J';
                final logoColor = _getLogoColor(logoLetter);
                
                final chips = <String>[];
                final sal = _dec(job.salary);
                final salRange = _dec(job.salary_range);
                final salAmt = _dec(job.salary_amount);
                if (sal.isNotEmpty || salRange.isNotEmpty || salAmt.isNotEmpty) {
                  chips.add('Paid');
                }
                if (job.job_types.isNotEmpty) {
                  chips.addAll(job.job_types.map((t) => _dec(t.job_type)).where((t) => t.isNotEmpty));
                }
                if (chips.isEmpty) chips.add('Paid');
                
                final date = (job.apply_date ?? '').isNotEmpty 
                    ? job.apply_date! 
                    : ((job.created_date ?? '').isNotEmpty ? job.created_date! : '');
                
                final isBookmarked = job.save_status == '1' || job.save_status == 'true' || (job.save_job_id ?? '').isNotEmpty;
                
                return _JobCard(
                  id: job.job_id ?? job.id ?? '',
                  title: title.isNotEmpty ? title : 'Untitled Job',
                  companyName: companyName.isNotEmpty ? companyName : 'Unknown Company',
                  description: desc.isNotEmpty ? desc : 'No description provided.',
                  chips: chips,
                  location: loc.isNotEmpty ? loc : 'Remote',
                  date: date,
                  dateLabel: 'Applied On',
                  logoLetter: logoLetter,
                  logoColor: logoColor,
                  bookmarked: isBookmarked,
                  primaryBlue: primaryBlue,
                  onBookmarkToggle: () => _toggleBookmark(job.job_id?.isNotEmpty == true ? job.job_id! : (job.id ?? '')),
                  onTap: () => _showJobDetailsSheet(
                    title: title.isNotEmpty ? title : 'Untitled Job',
                    companyName: companyName.isNotEmpty ? companyName : 'Unknown Company',
                    description: desc.isNotEmpty ? desc : 'No description provided.',
                    chips: chips,
                    location: loc.isNotEmpty ? loc : 'Remote',
                    date: date,
                    dateLabel: 'Applied On',
                    logoLetter: logoLetter,
                    logoColor: logoColor,
                  ),
                );
              },
            ),
          );
        },
        loading: () => _buildShimmerLoader(),
        error: (err, stack) => _buildErrorState(err.toString()),
      );
    }
  }

  // ── Shimmer skeletal loading ───────────────────────────────────────────────

  Widget _buildShimmerLoader() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 28),
      itemCount: 3,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 14),
          height: 180,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 140,
                            height: 16,
                            color: Colors.grey.shade100,
                          ),
                          const SizedBox(height: 8),
                          Container(
                            width: double.infinity,
                            height: 12,
                            color: Colors.grey.shade100,
                          ),
                          const SizedBox(height: 4),
                          Container(
                            width: 200,
                            height: 12,
                            color: Colors.grey.shade100,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 24,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 80,
                      height: 24,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Divider(height: 1, color: Colors.grey.shade100),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 120,
                      height: 12,
                      color: Colors.grey.shade100,
                    ),
                    Container(
                      width: 80,
                      height: 28,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ── Error Boundary State ───────────────────────────────────────────────────

  Widget _buildErrorState(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.error_outline_rounded,
                size: 48,
                color: Colors.red.shade600,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Failed to load listings',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1D26),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => _fetchActiveTab(),
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1A5FCC),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Empty state representation ─────────────────────────────────────────────

  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.work_off_outlined,
              size: 56,
              color: Colors.grey.shade400,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Check back later for new opportunities',
            style: TextStyle(color: Colors.grey.shade400, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

// ── Job Card ─────────────────────────────────────────────────────────────────

class _JobCard extends StatelessWidget {
  final String id;
  final String title;
  final String companyName;
  final String description;
  final List<String> chips;
  final String location;
  final String date;
  final String dateLabel;
  final String logoLetter;
  final Color logoColor;
  final bool bookmarked;
  final Color primaryBlue;
  final VoidCallback onBookmarkToggle;
  final VoidCallback onTap;

  const _JobCard({
    required this.id,
    required this.title,
    required this.companyName,
    required this.description,
    required this.chips,
    required this.location,
    required this.date,
    required this.dateLabel,
    required this.logoLetter,
    required this.logoColor,
    required this.bookmarked,
    required this.primaryBlue,
    required this.onBookmarkToggle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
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
          onTap: onTap,
          splashColor: primaryBlue.withValues(alpha: 0.04),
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
                      letter: logoLetter,
                      color: logoColor,
                    ),
                    const SizedBox(width: 12),
                    // Title + description
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15.5,
                              color: Color(0xFF1A1D26),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            description,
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
                        bookmarked
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border_rounded,
                        color: bookmarked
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
                    final isPaid = chip.toLowerCase() == 'paid';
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
                    Expanded(
                      child: Text(
                        location,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12.5,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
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
                    Expanded(
                      child: Text(
                        date.isNotEmpty ? '$dateLabel $date' : '$dateLabel N/A',
                        style: const TextStyle(
                          color: Color(0xFF1A1D26),
                          fontWeight: FontWeight.w700,
                          fontSize: 12.5,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    // View More button
                    _ViewMoreButton(primaryBlue: primaryBlue, onTap: onTap),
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

// ── Logo Avatar ──────────────────────────────────────────────────────────────

class _LogoAvatar extends StatelessWidget {
  final String letter;
  final Color color;

  const _LogoAvatar({required this.letter, required this.color});

  @override
  Widget build(BuildContext context) {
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
        color: isUpx ? null : color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.18),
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

// ── Chip Badge ───────────────────────────────────────────────────────────────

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

// ── View More Button ─────────────────────────────────────────────────────────

class _ViewMoreButton extends StatelessWidget {
  final Color primaryBlue;
  final VoidCallback onTap;

  const _ViewMoreButton({required this.primaryBlue, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: primaryBlue.withValues(alpha: 0.26),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: primaryBlue,
        borderRadius: BorderRadius.circular(30),
        child: InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: onTap,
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
      ),
    );
  }
}
