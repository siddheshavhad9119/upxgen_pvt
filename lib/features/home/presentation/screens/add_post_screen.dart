import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/widgets/AppShell/appshell.dart';

// ═══════════════════════════════════════════════════════════════════════════════
// ADD POST SCREEN
// Shown when employer taps the centre [+] FAB in the bottom nav.
// Four option cards matching the Kotlin original (Image 3):
//   1. For Interns / Freshers
//   2. For Volunteers
//   3. Add Challenge
//   4. Add Projects
// ═══════════════════════════════════════════════════════════════════════════════

class AddPostScreen extends StatelessWidget {
  const AddPostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;

    return Column(
      children: [
        // ── App bar ─────────────────────────────────────────────────────────
        Container(
          decoration: BoxDecoration(
            color: scheme.primary,
            borderRadius: const BorderRadius.only(
              bottomLeft:  Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
            boxShadow: const [
              BoxShadow(
                  color: Colors.black26, blurRadius: 8, offset: Offset(0, 3)),
            ],
          ),
          padding: EdgeInsets.only(
            top:    MediaQuery.of(context).padding.top + 12,
            bottom: 16,
            left:   16,
            right:  16,
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: AppShell.openDrawer,
                child: Icon(Icons.menu, color: scheme.onPrimary, size: 26),
              ),
              const SizedBox(width: 16),
              Text(
                'Add Post',
                style: context.textTheme.titleLarge
                    ?.copyWith(color: scheme.onPrimary),
              ),
            ],
          ),
        ),

        // ── Cards ────────────────────────────────────────────────────────────
        Expanded(
          child: ColoredBox(
            color: scheme.background,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
              child: Column(
                children: [
                  // 1. For Interns / Freshers — warm cream bg, figure RIGHT
                  _OptionCard(
                    label:       'For Interns / Freshers',
                    bgColor:     const Color(0xFFFFF8EE),
                    asset:       'assets/intern_3d.png',
                    emoji:       '🎓',
                    imageOnLeft: false,
                    onTap: () => context.push(AppRoutes.addPostIntern),
                  ),
                  const SizedBox(height: 16),

                  // 2. For Volunteers — mint green bg, figure LEFT
                  _OptionCard(
                    label:       'For Volunteers',
                    bgColor:     const Color(0xFFE8F8F2),
                    asset:       'assets/volunteer_3d.png',
                    emoji:       '🤝',
                    imageOnLeft: true,
                    onTap: () => context.push(AppRoutes.addPostVolunteer),
                  ),
                  const SizedBox(height: 16),

                  // 3. Add Challenge — light blue bg, figure RIGHT
                  _OptionCard(
                    label:       'Add Challenge',
                    bgColor:     const Color(0xFFEAF1FF),
                    asset:       'assets/challenge_3d.png',
                    emoji:       '🏆',
                    imageOnLeft: false,
                    onTap: () => context.push(AppRoutes.addChallenge),
                  ),
                  const SizedBox(height: 16),

                  // 4. Add Projects — light grey bg, figure LEFT
                  _OptionCard(
                    label:       'Add Projects',
                    bgColor:     const Color(0xFFF2F2F2),
                    asset:       'assets/projects_3d.png',
                    emoji:       '🧩',
                    imageOnLeft: true,
                    onTap: () => context.push(AppRoutes.addProject),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Single option card ────────────────────────────────────────────────────────

class _OptionCard extends StatelessWidget {
  final String   label;
  final Color    bgColor;
  final String   asset;
  final String   emoji;        // fallback if asset missing
  final bool     imageOnLeft;
  final VoidCallback onTap;

  const _OptionCard({
    required this.label,
    required this.bgColor,
    required this.asset,
    required this.emoji,
    required this.imageOnLeft,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final image = Image.asset(
      asset,
      width:  110,
      height: 110,
      fit:    BoxFit.contain,
      errorBuilder: (_, __, ___) =>
          Text(emoji, style: const TextStyle(fontSize: 60)),
    );

    final labelWidget = Text(
      label,
      style: const TextStyle(
        fontSize:   18,
        fontWeight: FontWeight.w700,
        color:      Colors.black87,
      ),
    );

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width:  double.infinity,
        height: 130,
        decoration: BoxDecoration(
          color:        bgColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color:      Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset:     const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: imageOnLeft
              ? [
            // Image LEFT, label RIGHT
            Padding(
              padding: const EdgeInsets.only(left: 12),
              child: image,
            ),
            const SizedBox(width: 16),
            Expanded(child: labelWidget),
          ]
              : [
            // Label LEFT, image RIGHT
            const SizedBox(width: 20),
            Expanded(child: labelWidget),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: image,
            ),
          ],
        ),
      ),
    );
  }
}