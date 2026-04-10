// lib/features/worklist/presentation/screens/internworklist.dart
//
// WorkListPage — plain Column, no Scaffold, no bottom nav.
// AppShell (via ShellRoute) owns the Scaffold + bottom nav + drawer.
// Hamburger calls AppShell.openDrawer().

import 'package:flutter/material.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/widgets/AppShell/appshell.dart';

class WorkListPage extends StatefulWidget {
  const WorkListPage({super.key});

  @override
  State<WorkListPage> createState() => _WorkListPageState();
}

class _WorkListPageState extends State<WorkListPage> {
  int _selectedTab = 0;

  final List<String> _tabs = ['JOB OFFERS', 'SAVED JOBS', 'APPLIED JOBS'];

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;

    return Column(
      children: [

        // ── AppBar ────────────────────────────────────────────────────────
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
              // Hamburger → AppShell drawer
              GestureDetector(
                onTap: AppShell.openDrawer,
                child: Icon(Icons.menu, color: scheme.onPrimary, size: 26),
              ),
              const SizedBox(width: 16),
              Text(
                'Work List',
                style: context.textTheme.titleLarge
                    ?.copyWith(color: scheme.onPrimary),
              ),
              const Spacer(),
              // Work/briefcase asset icon top-right
              Image.asset(
                AppAssets.baselineWork24,       // assets/baseline_work_24.png
                width: 26, height: 26,
                color: scheme.onPrimary,
              ),
            ],
          ),
        ),

        // ── Tab bar ───────────────────────────────────────────────────────
        Container(
          color: scheme.surface,
          child: Row(
            children: List.generate(_tabs.length, (i) {
              final selected = _selectedTab == i;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selectedTab = i),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: selected
                              ? scheme.primary
                              : Colors.transparent,
                          width: 2.5,
                        ),
                      ),
                    ),
                    child: Text(
                      _tabs[i],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                        color: selected
                            ? scheme.primary
                            : scheme.onBackground.withOpacity(0.45),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),

        // ── Tab content ───────────────────────────────────────────────────
        Expanded(
          child: ColoredBox(
            color: scheme.background,
            child: Center(
              child: Image.asset(
                AppAssets.noDataFound,          // assets/no_data_found.png
                width: 280,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ],
    );
  }
}