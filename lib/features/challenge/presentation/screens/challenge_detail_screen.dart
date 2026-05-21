// lib/features/common/challenges/presentation/screens/challenge_detail_screen.dart
//
// Image 1 — Challenge Details:
//  • Blue rounded AppBar + back arrow + "Challenge Details"
//  • Scrollable body:
//    - Avatar image (square) + name + company + red "0 ★" rating pill
//    - "Problem Statement" card (blue title + divider + text)
//    - "Problem Description" card
//    - "Timeline" card (calendar icon + Start Date + End Date rows)
//    - "Rewards" card (reward icon + certificate text)
//    - "Document" section title + divider
//  • Fixed bottom: "Apply" button (full width blue)

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/theme/app_theme.dart';

class ChallengeDetailScreen extends StatelessWidget {
  final String challengeTitle;
  const ChallengeDetailScreen({
    super.key,
    this.challengeTitle = 'ROHIT',
  });

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ── AppBar ───────────────────────────────────────────────────────
          _appBar(context, 'Challenge Details'),

          // ── Scrollable content ───────────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Header: image + name + company + rating ──────────────
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          AppAssets.fallback,
                          width: 72, height: 72,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 72, height: 72,
                            color: Colors.grey[200],
                            child: Icon(Icons.emoji_events,
                                color: Colors.grey[400], size: 36),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(challengeTitle,
                              style: context.textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text('UVK Link',
                              style: context.textTheme.bodySmall),
                          const SizedBox(height: 8),
                          // Red rating pill
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text('0',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13)),
                                const SizedBox(width: 4),
                                const Icon(Icons.star,
                                    color: Colors.white, size: 14),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ── Problem Statement card ───────────────────────────────
                  _infoCard(
                    context,
                    title: 'Problem Statement',
                    child: Text('rohit sharma',
                        style: context.textTheme.bodyMedium),
                  ),

                  const SizedBox(height: 14),

                  // ── Problem Description card ─────────────────────────────
                  _infoCard(
                    context,
                    title: 'Problem Description',
                    child: Text('rohit sharma',
                        style: context.textTheme.bodyMedium),
                  ),

                  const SizedBox(height: 14),

                  // ── Timeline card ────────────────────────────────────────
                  _infoCard(
                    context,
                    title: 'Timeline',
                    child: Column(
                      children: [
                        _dateRow(context,
                            label: 'Start Date : 22-02-2027'),
                        Divider(color: Colors.grey[200], height: 16),
                        _dateRow(context,
                            label: 'End Date : 09-03-2028'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // ── Rewards card ─────────────────────────────────────────
                  _infoCard(
                    context,
                    title: 'Rewards',
                    child: Row(
                      children: [
                        Image.asset(
                          AppAssets.earning,
                          width: 32, height: 32,
                          color: scheme.primary.withOpacity(0.7),
                          errorBuilder: (_, __, ___) =>
                              Icon(Icons.card_giftcard,
                                  color: scheme.primary, size: 28),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Certificate of Completion + Top Performers Certificate',
                            style: context.textTheme.bodySmall
                                ?.copyWith(color: Colors.grey[600]),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── Document section ─────────────────────────────────────
                  Text('Document',
                      style: context.textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  Divider(color: Colors.grey[300], height: 16),
                  SizedBox(height: 18),
                  Text('Applicant List :',
                      style: context.textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  Divider(color: Colors.grey[300], height: 16),
                ],
              ),
            ),
          ),
        ],
      ),

      // ── Fixed bottom Apply button ────────────────────────────────────────
      bottomNavigationBar: Container(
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
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: scheme.primary,
              foregroundColor: scheme.onPrimary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Apply',
                style: TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );
  }

  // ── Info card with blue title + divider ───────────────────────────────────
  Widget _infoCard(BuildContext context,
      {required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(
                  color: context.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 15)),
          Divider(color: Colors.grey[300], height: 16),
          child,
        ],
      ),
    );
  }

  // ── Date row with calendar icon ───────────────────────────────────────────
  Widget _dateRow(BuildContext context, {required String label}) {
    return Row(
      children: [
        Image.asset(
          AppAssets.history,
          width: 22, height: 22,
          color: context.colorScheme.primary,
          errorBuilder: (_, __, ___) => Icon(
            Icons.calendar_month,
            size: 22,
            color: context.colorScheme.primary,
          ),
        ),
        const SizedBox(width: 12),
        Text(label, style: context.textTheme.bodyMedium
            ?.copyWith(color: Colors.grey[600])),
      ],
    );
  }
}

// ── Shared blue rounded AppBar ────────────────────────────────────────────
Widget _appBar(BuildContext context, String title) {
  final scheme = context.colorScheme;
  return Container(
    decoration: BoxDecoration(
      color: scheme.primary,
      borderRadius: const BorderRadius.only(
        bottomLeft:  Radius.circular(24),
        bottomRight: Radius.circular(24),
      ),
      boxShadow: const [
        BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 3)),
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
          icon: Icon(Icons.arrow_back, color: scheme.onPrimary, size: 24),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
        const SizedBox(width: 8),
        Text(title,
            style: context.textTheme.titleLarge
                ?.copyWith(color: scheme.onPrimary)),
      ],
    ),
  );
}