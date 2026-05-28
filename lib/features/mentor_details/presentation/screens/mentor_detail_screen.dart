// lib/features/mentor_details/presentation/screens/mentor_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/features/mentor_details/data/models/mentor_models.dart';
import 'package:upxgen/features/mentor_details/presentation/controller/mentor_controller.dart';

class MentorDetailScreen extends ConsumerStatefulWidget {
  final String mentorId;
  const MentorDetailScreen({super.key, required this.mentorId});

  @override
  ConsumerState<MentorDetailScreen> createState() => _MentorDetailScreenState();
}

class _MentorDetailScreenState extends ConsumerState<MentorDetailScreen> {
  int _tab = 0;

  // ── Decrypt response field for display ─────────────────────────────────
  String _dec(String? value) {
    if (value == null || value.isEmpty) return '—';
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

  // ── Encrypt userId before sending to API ───────────────────────────────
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

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _fetchAll());
  }

  void _fetchAll() {
    final prefs = AppPrefs.instance;
    ref
        .read(mentorDetailsControllerProvider.notifier)
        .fetchMentorDetails(
          key: prefs.encryptionKey,
          iv: prefs.encryptionIv,
          mentorId: widget.mentorId,
          userId: _encryptedUserId,
        );
    ref
        .read(mentorRatingListControllerProvider.notifier)
        .fetchRatingList(
          key: prefs.encryptionKey,
          iv: prefs.encryptionIv,
          mentorId: widget.mentorId,
        );
  }

  // ── Know More bottom sheet ──────────────────────────────────────────────
  void _showKnowMore(MentorDatas m) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.75,
        minChildSize: 0.4,
        maxChildSize: 0.95,
        builder: (_, ctrl) => Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Text(
              'Details',
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Container(
              width: 40,
              height: 2,
              margin: const EdgeInsets.only(top: 6, bottom: 4),
              color: Colors.black87,
            ),
            Expanded(
              child: ListView(
                controller: ctrl,
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                children: [
                  _detailSection(
                    'About',
                    _dec(m.aboutMe),
                    valueStyle: context.textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  _detailSection('Email', _dec(m.email)),
                  _detailSection('Company Name', _dec(m.mentorCompanyName)),
                  _detailSection('Experience', _dec(m.mentorExperience)),
                  _detailSection('Education', _dec(m.mentorEducation)),
                  if (_dec(m.mentorSkill) != '—') ...[
                    const SizedBox(height: 14),
                    const Text(
                      'Skills',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _dec(
                        m.mentorSkill,
                      ).split(',').map((s) => _chip(s.trim())).toList(),
                    ),
                  ],
                  _detailSection(
                    'Specialization',
                    _dec(m.mentorSpecialization),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailSection(String title, String value, {TextStyle? valueStyle}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style:
                valueStyle ?? TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  Widget _chip(String label) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    decoration: BoxDecoration(
      color: Colors.grey[200],
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(label, style: const TextStyle(fontSize: 13)),
  );

  // ── Send / Cancel / Remove button ──────────────────────────────────────
  Widget _buildBottomButton(MentorDatas m) {
    final isJoin = m.isJoin ?? '0';
    final prefs = AppPrefs.instance;
    final key = prefs.encryptionKey;
    final iv = prefs.encryptionIv;
    final userId = _encryptedUserId;

    String label;
    Color color;
    VoidCallback onTap;

    if (isJoin == '2') {
      label = 'Remove Mentorship';
      color = Colors.red;
      onTap = () async {
        await ref
            .read(removeMentorshipControllerProvider.notifier)
            .removeMentorship(
              key: key,
              iv: iv,
              mentorId: widget.mentorId,
              userId: userId,
            );
        if (!mounted) return;
        final state = ref.read(removeMentorshipControllerProvider);
        state.whenOrNull(
          data: (r) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(r?.message ?? 'Mentorship removed'),
                backgroundColor: Colors.red,
                behavior: SnackBarBehavior.floating,
              ),
            );
            _fetchAll();
          },
          error: (e, _) => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: $e'),
              behavior: SnackBarBehavior.floating,
            ),
          ),
        );
      };
    } else if (isJoin == '1') {
      label = 'Cancel Request';
      color = Colors.orange;
      onTap = () async {
        await ref
            .read(cancelMentorRequestControllerProvider.notifier)
            .cancelRequest(
              key: key,
              iv: iv,
              mentorId: widget.mentorId,
              userId: userId,
            );
        if (!mounted) return;
        final state = ref.read(cancelMentorRequestControllerProvider);
        state.whenOrNull(
          data: (r) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(r?.message ?? 'Request cancelled'),
                backgroundColor: Colors.orange,
                behavior: SnackBarBehavior.floating,
              ),
            );
            _fetchAll();
          },
          error: (e, _) => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: $e'),
              behavior: SnackBarBehavior.floating,
            ),
          ),
        );
      };
    } else {
      label = 'Send Request';
      color = context.colorScheme.primary;
      onTap = () async {
        await ref
            .read(sendMentorRequestControllerProvider.notifier)
            .sendRequest(
              key: key,
              iv: iv,
              mentorId: widget.mentorId,
              userId: userId,
            );
        if (!mounted) return;
        final state = ref.read(sendMentorRequestControllerProvider);
        state.whenOrNull(
          data: (r) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(r?.message ?? 'Request sent successfully!'),
                backgroundColor: context.colorScheme.primary,
                behavior: SnackBarBehavior.floating,
              ),
            );
            _fetchAll();
          },
          error: (e, _) => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: $e'),
              behavior: SnackBarBehavior.floating,
            ),
          ),
        );
      };
    }

    // Watch loading state
    final sendState = ref.watch(sendMentorRequestControllerProvider);
    final cancelState = ref.watch(cancelMentorRequestControllerProvider);
    final removeState = ref.watch(removeMentorshipControllerProvider);
    final isLoading =
        sendState.isLoading || cancelState.isLoading || removeState.isLoading;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: isLoading ? null : onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          child: isLoading
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              : Text(
                  label,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
      ),
    );
  }

  // ── BUILD ────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final detailAsync = ref.watch(mentorDetailsControllerProvider);
    final ratingAsync = ref.watch(mentorRatingListControllerProvider);
    final isInternOrEmployer =
        AppPrefs.instance.appRole.toLowerCase() != 'mentor';

    return Scaffold(
      backgroundColor: Colors.white,
      body: detailAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (mentor) {
          if (mentor == null) {
            return const Center(child: Text('No data found'));
          }

          // decrypt all display fields once
          final name = _dec(mentor.name);
          final rating = _dec(mentor.averageRating);
          final menteesCount = _dec(mentor.totalMenteesCount);
          final experience = _dec(mentor.mentorExperience);
          final about = _dec(mentor.aboutMe);
          final imageUrl = _dec(mentor.profileImage);

          return Column(
            children: [
              // ── AppBar ───────────────────────────────────────────────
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
                      offset: Offset(0, 3),
                    ),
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
                      onPressed: () => context.pop(),
                      icon: Icon(
                        Icons.arrow_back,
                        color: scheme.onPrimary,
                        size: 24,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Mentor Details',
                      style: context.textTheme.titleLarge?.copyWith(
                        color: scheme.onPrimary,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Fixed header ─────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child:
                              imageUrl.isNotEmpty && imageUrl.startsWith('http')
                              ? Image.network(
                                  imageUrl,
                                  width: 72,
                                  height: 72,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => _imgFallback(),
                                )
                              : _imgFallback(),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                style: context.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    color: Color(0xFF1565C0),
                                    size: 18,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    rating,
                                    style: context.textTheme.labelMedium,
                                  ),
                                  const SizedBox(width: 16),
                                  Icon(
                                    Icons.person_outline,
                                    size: 16,
                                    color: Colors.grey[600],
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '$menteesCount Mentees',
                                    style: context.textTheme.bodySmall,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  Icon(
                                    Icons.work_outline,
                                    size: 16,
                                    color: Colors.grey[600],
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    experience,
                                    style: context.textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'About',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      about,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    GestureDetector(
                      onTap: () => _showKnowMore(mentor),
                      child: Text(
                        'Know more',
                        style: TextStyle(
                          color: scheme.primary,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Toggle pill
                    Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFFBBCCFF),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: Row(
                        children: [
                          _tabPill('Specialization', 0, scheme),
                          _tabPill('Rating', 1, scheme),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),
                  ],
                ),
              ),

              // ── Scrollable tab content ───────────────────────────────
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                  child: _tab == 0
                      ? _buildSpecializationTab(mentor)
                      : _buildRatingTab(ratingAsync),
                ),
              ),
            ],
          );
        },
      ),

      bottomNavigationBar: isInternOrEmployer
          ? detailAsync.whenOrNull(
              data: (m) => m != null ? _buildBottomButton(m) : null,
            )
          : null,
    );
  }

  Widget _tabPill(String label, int index, ColorScheme scheme) {
    final active = _tab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _tab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: active ? scheme.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(28),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: active ? Colors.white : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  // ── Specialization tab ─────────────────────────────────────────────────
  Widget _buildSpecializationTab(MentorDatas m) {
    final specialization = _dec(m.mentorSpecialization);

    // Use mentorMainCategory list for qualification chips
    final quals = m.mentorMainCategory.isNotEmpty
        ? m.mentorMainCategory
              .map((c) => _dec(c.name))
              .where((s) => s != '—' && s.isNotEmpty)
              .toList()
        : <String>[];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Specialization :',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        const SizedBox(height: 8),
        Text(
          specialization,
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
        const SizedBox(height: 20),
        const Text(
          'Qualification :',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: quals.map((q) => _chip(q)).toList(),
        ),
      ],
    );
  }

  // ── Rating tab ─────────────────────────────────────────────────────────
  Widget _buildRatingTab(AsyncValue<List<RatingData>> ratingAsync) {
    return ratingAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (ratingList) {
        if (ratingList.isEmpty) {
          return Center(
            child: Image.asset(
              AppAssets.noDataFound,
              width: 280,
              fit: BoxFit.contain,
            ),
          );
        }

        final allRatings = ratingList.expand((r) => r.userRatings).toList();

        if (allRatings.isEmpty) {
          return Center(
            child: Image.asset(
              AppAssets.noDataFound,
              width: 280,
              fit: BoxFit.contain,
            ),
          );
        }

        return Column(
          children: allRatings.map((r) {
            final stars = (int.tryParse(r.rating ?? '0') ?? 0).clamp(0, 5);
            final raterName = _dec(r.name);
            final raterImage = _dec(r.profileImage);
            final raterComment = _dec(r.comment);

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.07),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: Colors.grey[200],
                        backgroundImage:
                            raterImage.isNotEmpty &&
                                raterImage.startsWith('http')
                            ? NetworkImage(raterImage)
                            : null,
                        child:
                            raterImage.isEmpty || !raterImage.startsWith('http')
                            ? Icon(Icons.person, color: Colors.grey[400])
                            : null,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          raterName,
                          style: context.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Row(
                        children: List.generate(
                          stars,
                          (_) => const Icon(
                            Icons.star,
                            color: Color(0xFF1565C0),
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (raterComment != '—' && raterComment.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      raterComment,
                      style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                    ),
                  ],
                ],
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _imgFallback() => Container(
    width: 72,
    height: 72,
    decoration: BoxDecoration(
      color: Colors.grey[200],
      borderRadius: BorderRadius.circular(8),
    ),
    child: Icon(Icons.person, color: Colors.grey[400], size: 36),
  );
}
