// lib/features/common/mentor/presentation/screens/mentor_detail_screen.dart
//
// Images 1, 5, 6 — Mentor Details:
//  • Blue rounded AppBar + back arrow + "Mentor Details"
//  • Header: square image + bold name + ★ rating + mentees + experience
//  • "About" section + truncated text + blue "Know more" → bottom sheet
//  • Toggle pill: [Specialization] [Rating]
//    - Specialization tab (Image 6): "Specialization :" + value,
//      "Qualification :" + chip(s)
//    - Rating tab (Image 1): rating cards (avatar + name + ★★★★★)
//      if empty → noDataFound (Image 5)
//  • Scrollable content below toggle
//  • Fixed bottom: "Send Request" blue button
//
// Know more bottom sheet (Images 3 & 4) — DraggableScrollableSheet:
//  "Details" title + drag handle
//  About (full text), Email, Company Name, Experience,
//  Education, Skills (chips), Specialization

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/theme/app_theme.dart';

// ─────────────────────────────────────────────
// DUMMY DATA
// ─────────────────────────────────────────────

class _Rating {
  final String name;
  final double stars;
  final String? avatarUrl;
  const _Rating(this.name, this.stars, {this.avatarUrl});
}

class _MentorData {
  final String   name, field, experience, about;
  final String   email, company, education, specialization;
  final List<String> skills, qualifications;
  final String?  imageUrl;
  final double   rating;
  final int      mentees;
  final List<_Rating> ratings;

  const _MentorData({
    required this.name,
    required this.field,
    required this.experience,
    required this.about,
    required this.email,
    required this.company,
    required this.education,
    required this.specialization,
    required this.skills,
    required this.qualifications,
    this.imageUrl,
    required this.rating,
    required this.mentees,
    this.ratings = const [],
  });
}

// ─────────────────────────────────────────────
// MENTOR DETAIL SCREEN
// ─────────────────────────────────────────────

class MentorDetailScreen extends StatefulWidget {
  final String mentorName;
  const MentorDetailScreen({super.key, required this.mentorName});

  @override
  State<MentorDetailScreen> createState() => _MentorDetailScreenState();
}

class _MentorDetailScreenState extends State<MentorDetailScreen> {

  // 0 = Specialization, 1 = Rating
  int _tab = 0;

  // Dummy mentor data — in real app comes from API via mentorName param
  late final _MentorData _mentor = _getMentor(widget.mentorName);

  static _MentorData _getMentor(String name) {
    if (name.contains('GUARV') || name.contains('Guarv') ||
        name.contains('PATIL')) {
      return const _MentorData(
        name:           'GUARV PRADIP PATIL',
        field:          'Company Law',
        experience:     '4-5 Years',
        about:          'Gaurav Patil & Associates is a firm of Practicing Company Secretaries providing advisory and compliance services under the Companies Act, 2013. We assist startups and businesses in registration and incorporation of Private Limited, LLP, and Public Limited Companies, along with end-to-end statutory and secretarial compliance.',
        email:          'cs.patilgaurav@gmail.com',
        company:        'Gaurav Patil and Associates',
        education:      'Company Secretary',
        specialization: 'Company Law',
        skills:         ['Skilled in startup incorporation',
          'corporate law advisory', 'ROC filings',
          'statutory compliance', 'and sec'],
        qualifications: ['Law'],
        rating:         5,
        mentees:        28,
        ratings:        [],
      );
    }
    return _MentorData(
      name:           name.isNotEmpty ? name : 'Yuvraj Vadaje',
      field:          'Mechanical Engineering',
      experience:     '23 years',
      about:          'Yuvraj comes with a strong academic foundation in the field Mechanical Engineering & 23 years of rich industry experience in the field of design & development of automotive components.',
      email:          'yuvraj@uvklink.com',
      company:        'UVK Link',
      education:      'B.E. Mechanical',
      specialization: 'Mechanical Engineering',
      skills:         ['Design and Development', 'BIW components',
        'CAD', 'Automotive'],
      qualifications: ['B.E. Mechanical'],
      rating:         5,
      mentees:        44,
      ratings:        [
        _Rating('Om suryawanshi', 5,
            avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=100&q=80'),
      ],
    );
  }

  // ── Know More bottom sheet (Images 3 & 4) ────────────────────────────────
  void _showKnowMore() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.75,
        minChildSize: 0.4,
        maxChildSize: 0.95,
        builder: (_, ctrl) => Column(
          children: [
            // drag handle
            Container(
              width: 40, height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2)),
            ),
            // "Details" title + underline
            Text('Details',
                style: context.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            Container(
              width: 40, height: 2,
              margin: const EdgeInsets.only(top: 6, bottom: 4),
              color: Colors.black87,
            ),
            // Scrollable content
            Expanded(
              child: ListView(
                controller: ctrl,
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                children: [
                  _detailSection('About', _mentor.about,
                      valueStyle: context.textTheme.bodyMedium
                          ?.copyWith(color: Colors.grey[600])),
                  _detailSection('Email', _mentor.email),
                  _detailSection('Company Name', _mentor.company),
                  _detailSection('Experience', _mentor.experience),
                  _detailSection('Education', _mentor.education),

                  // Skills
                  const SizedBox(height: 14),
                  const Text('Skills',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 15)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8, runSpacing: 8,
                    children: _mentor.skills.map((s) =>
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(s,
                              style: const TextStyle(fontSize: 13)),
                        )).toList(),
                  ),

                  _detailSection('Specialization',
                      _mentor.specialization),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailSection(String title, String value,
      {TextStyle? valueStyle}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 6),
          Text(value,
              style: valueStyle ??
                  TextStyle(fontSize: 14, color: Colors.grey[600])),
        ],
      ),
    );
  }

  // ── BUILD ─────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final isInternOrEmployer = AppPrefs.instance.appRole.toLowerCase() != 'mentor';

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ── AppBar ───────────────────────────────────────────────────────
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
                Text('Mentor Details',
                    style: context.textTheme.titleLarge
                        ?.copyWith(color: scheme.onPrimary)),
              ],
            ),
          ),

          // ── Fixed header section ─────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name + image + stats
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Square avatar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: _mentor.imageUrl != null
                          ? Image.network(_mentor.imageUrl!,
                          width: 72, height: 72, fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _imgFallback())
                          : _imgFallback(),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_mentor.name,
                              style: context.textTheme.titleSmall
                                  ?.copyWith(
                                  fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          // ★ rating + mentees
                          Row(
                            children: [
                              const Icon(Icons.star,
                                  color: Color(0xFF1565C0), size: 18),
                              const SizedBox(width: 4),
                              Text('${_mentor.rating.toInt()}',
                                  style: context.textTheme.labelMedium),
                              const SizedBox(width: 16),
                              Image.asset(AppAssets.baselinePerson24,
                                  width: 16, height: 16,
                                  color: Colors.grey[600],
                                  errorBuilder: (_, __, ___) =>
                                      Icon(Icons.person_outline,
                                          size: 16,
                                          color: Colors.grey[600])),
                              const SizedBox(width: 4),
                              Text('${_mentor.mentees} Mentees',
                                  style: context.textTheme.bodySmall),
                            ],
                          ),
                          const SizedBox(height: 6),
                          // Briefcase + experience
                          Row(
                            children: [
                              Image.asset(AppAssets.baselineWork24,
                                  width: 16, height: 16,
                                  color: Colors.grey[600],
                                  errorBuilder: (_, __, ___) =>
                                      Icon(Icons.work_outline,
                                          size: 16,
                                          color: Colors.grey[600])),
                              const SizedBox(width: 6),
                              Text(_mentor.experience,
                                  style: context.textTheme.bodySmall),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // About
                const Text('About',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 8),
                Text(
                  _mentor.about,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontSize: 14, color: Colors.grey[600],
                      height: 1.5),
                ),
                const SizedBox(height: 6),
                // Know more
                GestureDetector(
                  onTap: _showKnowMore,
                  child: Text('Know more',
                      style: TextStyle(
                          color: scheme.primary,
                          fontWeight: FontWeight.w600,
                          fontSize: 14)),
                ),

                const SizedBox(height: 16),

                // Toggle pill: Specialization | Rating
                Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFFBBCCFF),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _tab = 0),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color: _tab == 0
                                  ? scheme.primary
                                  : Colors.transparent,
                              borderRadius:
                              BorderRadius.circular(28),
                            ),
                            alignment: Alignment.center,
                            child: Text('Specialization',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: _tab == 0
                                        ? Colors.white
                                        : Colors.black87)),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _tab = 1),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color: _tab == 1
                                  ? scheme.primary
                                  : Colors.transparent,
                              borderRadius:
                              BorderRadius.circular(28),
                            ),
                            alignment: Alignment.center,
                            child: Text('Rating',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: _tab == 1
                                        ? Colors.white
                                        : Colors.black87)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),

          // ── Scrollable tab content below toggle ──────────────────────────
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
              child: _tab == 0
                  ? _buildSpecializationTab()
                  : _buildRatingTab(),
            ),
          ),
        ],
      ),

      // ── Fixed bottom Send Request button ────────────────────────────────
      bottomNavigationBar: isInternOrEmployer
          ? Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 8,
                offset: const Offset(0, -3)),
          ],
        ),
        child: SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Request sent successfully!'),
                  backgroundColor: Color(0xFF1565C0),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: context.colorScheme.primary,
              foregroundColor: context.colorScheme.onPrimary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            child: const Text('Send Request',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold)),
          ),
        ),
      )
          : null,
    );
  }

  // ── Specialization tab (Image 6) ──────────────────────────────────────────
  Widget _buildSpecializationTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Specialization :',
            style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: 15)),
        const SizedBox(height: 8),
        Text(_mentor.specialization,
            style: TextStyle(fontSize: 14, color: Colors.grey[600])),
        const SizedBox(height: 20),
        const Text('Qualification :',
            style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: 15)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8, runSpacing: 8,
          children: _mentor.qualifications.map((q) =>
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(q,
                    style: const TextStyle(fontSize: 13)),
              )).toList(),
        ),
      ],
    );
  }

  // ── Rating tab (Image 1 & 5) ──────────────────────────────────────────────
  Widget _buildRatingTab() {
    if (_mentor.ratings.isEmpty) {
      return Center(
        child: Image.asset(
          AppAssets.noDataFound,
          width: 280,
          fit: BoxFit.contain,
        ),
      );
    }
    return Column(
      children: _mentor.ratings.map((r) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.07),
                blurRadius: 6,
                offset: const Offset(0, 2)),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: Colors.grey[200],
              backgroundImage: r.avatarUrl != null
                  ? NetworkImage(r.avatarUrl!) : null,
              child: r.avatarUrl == null
                  ? Icon(Icons.person, color: Colors.grey[400])
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(r.name,
                  style: context.textTheme.labelMedium
                      ?.copyWith(fontWeight: FontWeight.bold)),
            ),
            // 5 stars
            Row(
              children: List.generate(
                r.stars.toInt(),
                    (_) => const Icon(Icons.star,
                    color: Color(0xFF1565C0), size: 18),
              ),
            ),
          ],
        ),
      )).toList(),
    );
  }

  Widget _imgFallback() => Container(
    width: 72, height: 72,
    decoration: BoxDecoration(
      color: Colors.grey[200],
      borderRadius: BorderRadius.circular(8),
    ),
    child: Icon(Icons.person, color: Colors.grey[400], size: 36),
  );
}