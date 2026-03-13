import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';

class SelectRoleScreen extends StatefulWidget {
  const SelectRoleScreen({super.key});

  @override
  State<SelectRoleScreen> createState() => _SelectRoleScreenState();
}

class _SelectRoleScreenState extends State<SelectRoleScreen> {
  String? selectedRole;

  final List<_RoleModel> roles = [
    _RoleModel(
      "Intern/Fresher/Trainee",
      AppAssets.splashLogo,
      const Color(0xFFAFC4E8), // blue
    ),
    _RoleModel(
      "Employer",
      AppAssets.splashLogo,
      const Color(0xFFD6DBE6), // grey blue
    ),
    _RoleModel(
      "Mentor",
      AppAssets.splashLogo,
      const Color(0xFFCFE6D7), // green
    ),
    _RoleModel(
      "Volunteer",
      AppAssets.splashLogo,
      const Color(0xFFE8DDD3), // beige
    ),
    _RoleModel(
      "Project",
      AppAssets.splashLogo,
      const Color(0xFFDAD7E8), // lavender
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text("Select Your Role")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// FULL WIDTH TOP CARD
            /// ROW 1 (TRUE FULL WIDTH)
            Row(
              children: [
                Expanded(
                  child: _buildRoleCard(context, roles[0], fullWidth: true),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// ROW 2
            Row(
              children: [
                Expanded(child: _buildRoleCard(context, roles[1])),
                const SizedBox(width: 16),
                Expanded(child: _buildRoleCard(context, roles[2])),
              ],
            ),

            const SizedBox(height: 20),

            /// ROW 3
            Row(
              children: [
                Expanded(child: _buildRoleCard(context, roles[3])),
                const SizedBox(width: 16),
                Expanded(child: _buildRoleCard(context, roles[4])),
              ],
            ),

            const Spacer(),
          ],
        ),
      ),

      /// CONTINUE BUTTON
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        child: SizedBox(
          height: 58,
          child: selectedRole == null
              ? OutlinedButton(onPressed: null, child: const Text("Continue"))
              : ElevatedButton(
                  onPressed: () {
                    context.push(AppRoutes.login);
                  },
                  child: const Text("Continue"),
                ),
        ),
      ),
    );
  }

  Widget _buildRoleCard(
    BuildContext context,
    _RoleModel role, {
    bool fullWidth = false,
  }) {
    final isSelected = selectedRole == role.title;
    final isOtherSelected = selectedRole != null && selectedRole != role.title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedRole = role.title;
        });
      },
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 300),
        opacity: isOtherSelected ? 0.35 : 1,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: fullWidth ? 210 : 180,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: role.backgroundColor,
            borderRadius: BorderRadius.circular(28),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ]
                : [],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// TITLE AT TOP
              Text(
                role.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const Spacer(),

              /// IMAGE
              AnimatedScale(
                duration: const Duration(milliseconds: 300),
                scale: isSelected ? 1.15 : 1,
                child: Image.asset(role.image, height: fullWidth ? 110 : 90),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleModel {
  final String title;
  final String image;
  final Color backgroundColor;

  _RoleModel(this.title, this.image, this.backgroundColor);
}
