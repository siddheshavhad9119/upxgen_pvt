// lib/features/mentor_details/presentation/screens/mentor_list_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/encryption/AES_util.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/features/mentor_details/data/models/mentor_models.dart';
import 'package:upxgen/features/mentor_details/presentation/controller/mentor_controller.dart';

class MentorListScreen extends ConsumerStatefulWidget {
  const MentorListScreen({super.key});

  @override
  ConsumerState<MentorListScreen> createState() => _MentorListScreenState();
}

class _MentorListScreenState extends ConsumerState<MentorListScreen> {
  String? _selectedQual, _selectedState, _selectedCity;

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
    WidgetsBinding.instance.addPostFrameCallback((_) => _fetchList());
  }

  void _fetchList() {
    final prefs = AppPrefs.instance;
    ref
        .read(mentorListControllerProvider.notifier)
        .fetchMentorList(
          key: prefs.encryptionKey,
          iv: prefs.encryptionIv,
          userId: _encryptedUserId,
          mainCategoryId: '0',
          stateId: prefs.stateId,
          districtId: prefs.distId,
        );
  }

  void _showFilter() {
    String? qual = _selectedQual;
    String? state = _selectedState;
    String? city = _selectedCity;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Row(
                  children: [
                    const Text(
                      'Filter',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedQual = qual;
                          _selectedState = state;
                          _selectedCity = city;
                        });
                        Navigator.pop(ctx);
                        _fetchList();
                      },
                      child: Text(
                        'Apply',
                        style: TextStyle(
                          color: context.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Text(
                  'Qualification',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 10),
                _dropdown(
                  value: qual,
                  hint: 'Select Qualification',
                  items: [
                    'B.E.',
                    'M.Tech',
                    'MBA',
                    'PhD',
                    'B.Com',
                    'Company Secretary',
                  ],
                  onChanged: (v) => setSheet(() => qual = v),
                ),
                const SizedBox(height: 16),
                const Text(
                  'State',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 10),
                _dropdown(
                  value: state,
                  hint: 'Select State',
                  items: [
                    'Maharashtra',
                    'Gujarat',
                    'Delhi',
                    'Karnataka',
                    'Tamil Nadu',
                  ],
                  onChanged: (v) => setSheet(() => state = v),
                ),
                const SizedBox(height: 16),
                const Text(
                  'City',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 10),
                _dropdown(
                  value: city,
                  hint: 'Select City',
                  items: ['Pune', 'Mumbai', 'Nashik', 'Bengaluru', 'Chennai'],
                  onChanged: (v) => setSheet(() => city = v),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _dropdown({
    required String? value,
    required String hint,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          hint: Text(hint, style: TextStyle(color: Colors.grey[600])),
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final mentorAsync = ref.watch(mentorListControllerProvider);

    return Scaffold(
      backgroundColor: scheme.background,
      body: Column(
        children: [
          // ── AppBar ────────────────────────────────────────────────────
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
                  'Mentor List',
                  style: context.textTheme.titleLarge?.copyWith(
                    color: scheme.onPrimary,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: _showFilter,
                  child: Icon(Icons.tune, color: scheme.onPrimary, size: 26),
                ),
              ],
            ),
          ),

          // ── List ──────────────────────────────────────────────────────
          Expanded(
            child: mentorAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
              data: (mentors) {
                if (mentors.isEmpty) {
                  return Center(
                    child: Image.asset(
                      AppAssets.noDataFound,
                      width: 280,
                      fit: BoxFit.contain,
                    ),
                  );
                }
                return RefreshIndicator(
                  onRefresh: () async => _fetchList(),
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    itemCount: mentors.length,
                    itemBuilder: (_, i) => _mentorCard(context, mentors[i]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _mentorCard(BuildContext context, MentorDatas m) {
    final scheme = context.colorScheme;

    // decrypt all display fields
    final name = _dec(m.name);
    final rating = _dec(m.averageRating);
    final category = m.mentorMainCategory.isNotEmpty
        ? _dec(m.mentorMainCategory.first.name)
        : '—';
    final experience = _dec(m.mentorExperience);
    final skills = _dec(m.mentorSkill);
    final menteesCount = _dec(m.totalMenteesCount);
    final imageUrl = _dec(m.profileImage);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Top: image + name + rating + field ──────────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: imageUrl.isNotEmpty && imageUrl.startsWith('http')
                    ? Image.network(
                        imageUrl,
                        width: 70,
                        height: 70,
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
                      style: context.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                        const SizedBox(width: 4),
                        Text(
                          rating,
                          style: context.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      category,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // ── Experience | Skills ──────────────────────────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                AppAssets.baselineWork24,
                width: 16,
                height: 16,
                color: Colors.grey[600],
                errorBuilder: (_, __, ___) =>
                    Icon(Icons.work_outline, size: 16, color: Colors.grey[600]),
              ),
              const SizedBox(width: 6),
              Text(experience, style: context.textTheme.bodySmall),
              const SizedBox(width: 12),
              Container(width: 1, height: 16, color: Colors.grey[300]),
              const SizedBox(width: 12),
              Image.asset(
                AppAssets.skill,
                width: 16,
                height: 16,
                color: Colors.grey[600],
                errorBuilder: (_, __, ___) => Icon(
                  Icons.lightbulb_outline,
                  size: 16,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  skills,
                  style: context.textTheme.bodySmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // ── Mentees + View Profile ───────────────────────────────────
          Row(
            children: [
              Image.asset(
                AppAssets.baselinePerson24,
                width: 16,
                height: 16,
                color: Colors.grey[600],
                errorBuilder: (_, __, ___) => Icon(
                  Icons.person_outline,
                  size: 16,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(width: 6),
              Text('$menteesCount Mentees', style: context.textTheme.bodySmall),
              const Spacer(),
              ElevatedButton(
                onPressed: () => context.push(
                  '${AppRoutes.mentorDetail}?id=${Uri.encodeComponent(m.id ?? '')}',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: scheme.primary,
                  foregroundColor: scheme.onPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                ),
                child: const Text(
                  'View Profile',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _imgFallback() => Container(
    width: 70,
    height: 70,
    decoration: BoxDecoration(
      color: Colors.grey[200],
      borderRadius: BorderRadius.circular(8),
    ),
    child: Icon(Icons.person, color: Colors.grey[400], size: 36),
  );
}
