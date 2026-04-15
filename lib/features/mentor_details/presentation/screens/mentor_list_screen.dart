// lib/features/common/mentor/presentation/screens/mentor_list_screen.dart
//
// Image 7 — Mentor List:
//  • Blue rounded AppBar + back arrow + "Mentor List" + filter icon (top-right)
//  • Each card: square image, bold name, ★ rating, field/specialization,
//    briefcase icon + experience | bulb icon + skills, person icon + mentees,
//    "View Profile" blue filled button
//  • Filter icon → bottom sheet (Image 2):
//    Filter title + "Apply" blue text
//    Qualification dropdown, State dropdown, City dropdown

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';

// ─────────────────────────────────────────────
// MODEL
// ─────────────────────────────────────────────

class _Mentor {
  final String  name, field, experience, skills;
  final String? imageUrl;
  final double  rating;
  final int     mentees;

  const _Mentor({
    required this.name,
    required this.field,
    required this.experience,
    required this.skills,
    this.imageUrl,
    required this.rating,
    required this.mentees,
  });
}

// ─────────────────────────────────────────────
// MENTOR LIST SCREEN
// ─────────────────────────────────────────────

class MentorListScreen extends StatefulWidget {
  const MentorListScreen({super.key});

  @override
  State<MentorListScreen> createState() => _MentorListScreenState();
}

class _MentorListScreenState extends State<MentorListScreen> {

  final List<_Mentor> _mentors = const [
    _Mentor(
      name:       'Pradipkumar Rane',
      field:      'Closures',
      experience: '23 year.',
      skills:     'Design and Development of BIW components',
      imageUrl:   'https://images.unsplash.com/photo-1560250097-0b93528c311a?w=200&q=80',
      rating:     5,
      mentees:    27,
    ),
    _Mentor(
      name:       'Rahul Gautam Gaikwad',
      field:      'Technology',
      experience: '24 years',
      skills:     'Electronics design, mechanical design, firmware, software, AI ML, A...',
      imageUrl:   'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&q=80',
      rating:     5,
      mentees:    33,
    ),
    _Mentor(
      name:       'GUARV PRADIP PATIL',
      field:      'Company Law',
      experience: '4-5 Years',
      skills:     'Skilled in startup incorporation, corporate law advisory, ROC filing...',
      imageUrl:   null,
      rating:     5,
      mentees:    28,
    ),
    _Mentor(
      name:       'Ninad Dilip Metkar',
      field:      'Engineering',
      experience: '10 years',
      skills:     'Mechanical design, CAD, product development...',
      imageUrl:   null,
      rating:     5,
      mentees:    15,
    ),
  ];

  // Filter state
  String? _selectedQual, _selectedState, _selectedCity;

  void _showFilter() {
    String? qual  = _selectedQual;
    String? state = _selectedState;
    String? city  = _selectedCity;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => Padding(
          padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // drag handle
                Center(
                  child: Container(
                    width: 40, height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2)),
                  ),
                ),
                // Filter + Apply row
                Row(
                  children: [
                    const Text('Filter',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedQual  = qual;
                          _selectedState = state;
                          _selectedCity  = city;
                        });
                        Navigator.pop(ctx);
                      },
                      child: Text('Apply',
                          style: TextStyle(
                              color: context.colorScheme.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 16)),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Qualification
                const Text('Qualification',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 10),
                _dropdown(
                  value: qual,
                  hint: 'Select Qualification',
                  items: ['B.E.', 'M.Tech', 'MBA', 'PhD',
                    'B.Com', 'Company Secretary'],
                  onChanged: (v) => setSheet(() => qual = v),
                ),
                const SizedBox(height: 16),

                // State
                const Text('State',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 10),
                _dropdown(
                  value: state,
                  hint: 'Select State',
                  items: ['Maharashtra', 'Gujarat', 'Delhi',
                    'Karnataka', 'Tamil Nadu'],
                  onChanged: (v) => setSheet(() => state = v),
                ),
                const SizedBox(height: 16),

                // City
                const Text('City',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 10),
                _dropdown(
                  value: city,
                  hint: '',
                  items: ['Pune', 'Mumbai', 'Nashik',
                    'Bengaluru', 'Chennai'],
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
    required String?              value,
    required String               hint,
    required List<String>         items,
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
          hint: Text(hint,
              style: TextStyle(color: Colors.grey[600])),
          items: items
              .map((e) =>
              DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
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
          // ── AppBar ─────────────────────────────────────────────────────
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
                Text('Mentor List',
                    style: context.textTheme.titleLarge
                        ?.copyWith(color: scheme.onPrimary)),
                const Spacer(),
                // Filter icon
                GestureDetector(
                  onTap: _showFilter,
                  child: Icon(Icons.tune,
                      color: scheme.onPrimary, size: 26),
                ),
              ],
            ),
          ),

          // ── List ───────────────────────────────────────────────────────
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 14),
              itemCount: _mentors.length,
              itemBuilder: (_, i) =>
                  _mentorCard(context, _mentors[i]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _mentorCard(BuildContext context, _Mentor m) {
    final scheme = context.colorScheme;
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
              offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Top: image + name + rating + field ───────────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: m.imageUrl != null
                    ? Image.network(m.imageUrl!,
                    width: 70, height: 70, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _imgFallback())
                    : _imgFallback(),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(m.name,
                        style: context.textTheme.labelLarge
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    // Star rating
                    Row(
                      children: [
                        const Icon(Icons.star,
                            color: Colors.amber, size: 18),
                        const SizedBox(width: 4),
                        Text('${m.rating.toInt()}',
                            style: context.textTheme.labelMedium
                                ?.copyWith(
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(m.field,
                        style: context.textTheme.bodySmall
                            ?.copyWith(color: Colors.grey[500])),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // ── Experience | Skills ───────────────────────────────────────
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Briefcase + experience
              Image.asset(AppAssets.baselineWork24,
                  width: 16, height: 16,
                  color: Colors.grey[600],
                  errorBuilder: (_, __, ___) =>
                      Icon(Icons.work_outline,
                          size: 16, color: Colors.grey[600])),
              const SizedBox(width: 6),
              Text(m.experience,
                  style: context.textTheme.bodySmall),
              const SizedBox(width: 12),
              Container(width: 1, height: 16, color: Colors.grey[300]),
              const SizedBox(width: 12),
              // Bulb + skills
              Image.asset(AppAssets.skill,
                  width: 16, height: 16,
                  color: Colors.grey[600],
                  errorBuilder: (_, __, ___) =>
                      Icon(Icons.lightbulb_outline,
                          size: 16, color: Colors.grey[600])),
              const SizedBox(width: 6),
              Expanded(
                child: Text(m.skills,
                    style: context.textTheme.bodySmall,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // ── Mentees + View Profile button ─────────────────────────────
          Row(
            children: [
              Image.asset(AppAssets.baselinePerson24,
                  width: 16, height: 16,
                  color: Colors.grey[600],
                  errorBuilder: (_, __, ___) =>
                      Icon(Icons.person_outline,
                          size: 16, color: Colors.grey[600])),
              const SizedBox(width: 6),
              Text('${m.mentees} Mentees',
                  style: context.textTheme.bodySmall),
              const Spacer(),
              ElevatedButton(
                onPressed: () => context.push(
                  '${AppRoutes.mentorDetail}?name=${Uri.encodeComponent(m.name)}',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: scheme.primary,
                  foregroundColor: scheme.onPrimary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 10),
                ),
                child: const Text('View Profile',
                    style: TextStyle(fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _imgFallback() => Container(
    width: 70, height: 70,
    decoration: BoxDecoration(
      color: Colors.grey[200],
      borderRadius: BorderRadius.circular(8),
    ),
    child: Icon(Icons.person, color: Colors.grey[400], size: 36),
  );
}