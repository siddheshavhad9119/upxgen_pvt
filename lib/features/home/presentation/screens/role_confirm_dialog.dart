// lib/features/home/presentation/widgets/role_confirm_dialog.dart
//
// First-login popup — mirrors Kotlin MainActivity showRoleDialog.
// Shown when generateProfileCheck is empty after first OTP login.
// User confirms/changes their role → saved to AppPrefs → navigate to correct shell.

import 'package:flutter/material.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/utils/role_utils.dart';

class RoleConfirmDialog extends StatefulWidget {
  final AppUserRole currentRole;
  final void Function(AppUserRole confirmedRole) onConfirmed;

  const RoleConfirmDialog({
    super.key,
    required this.currentRole,
    required this.onConfirmed,
  });

  @override
  State<RoleConfirmDialog> createState() => _RoleConfirmDialogState();
}

class _RoleConfirmDialogState extends State<RoleConfirmDialog> {
  late AppUserRole _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.currentRole;
  }

  static const _options = [
    (
    role: AppUserRole.intern,
    label: 'Intern / Fresher / Trainee',
    asset: AppAssets.icIntern,
    bg: Color(0xFFC2DCFF),
    ),
    (
    role: AppUserRole.employer,
    label: 'Employer',
    asset: AppAssets.icEmployer,
    bg: Color(0xFFDDE7F7),
    ),
    (
    role: AppUserRole.mentor,
    label: 'Mentor',
    asset: AppAssets.icMentor,
    bg: Color(0xFFD8FFE8),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Confirm Your Role',
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: scheme.onSurface)),
            const SizedBox(height: 6),
            Text(
              'Please confirm the role you want to continue with.',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 13,
                  color: scheme.onSurface.withOpacity(0.6)),
            ),
            const SizedBox(height: 20),
            ..._options.map((opt) {
              final isSelected = _selected == opt.role;
              return GestureDetector(
                onTap: () => setState(() => _selected = opt.role),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? scheme.primary.withOpacity(0.1)
                        : opt.bg.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected
                          ? scheme.primary
                          : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: Row(
                    children: [
                      Image.asset(opt.asset,
                          width: 40,
                          height: 40,
                          errorBuilder: (_, __, ___) =>
                              Icon(Icons.person, color: scheme.primary)),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(opt.label,
                            style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                color: isSelected
                                    ? scheme.primary
                                    : scheme.onSurface)),
                      ),
                      if (isSelected)
                        Icon(Icons.check_circle,
                            color: scheme.primary, size: 22),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  widget.onConfirmed(_selected);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: scheme.primary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  elevation: 0,
                ),
                child: const Text('Confirm & Continue',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
