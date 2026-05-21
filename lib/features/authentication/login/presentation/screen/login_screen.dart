// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:upxgen/core/routing/app_router.dart';
// import 'package:upxgen/core/theme/app_theme.dart';
//
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();
//
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _mobileController = TextEditingController();
//
//   bool _isLoading = false;
//   bool _agreedToTerms = false;
//
//   void _getOTP() async {
//     if (!_formKey.currentState!.validate()) return;
//
//     if (!_agreedToTerms) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text(
//             "Please agree to Terms & Conditions and Privacy Policy",
//           ),
//         ),
//       );
//       return;
//     }
//
//     setState(() => _isLoading = true);
//
//     // Simulate API call
//     await Future.delayed(const Duration(seconds: 2));
//
//     String name = _nameController.text.trim();
//     String mobile = _mobileController.text.trim();
//
//     // You can add your OTP logic here
//     if (!mounted) return;
//
//     ScaffoldMessenger.of(
//       context,
//     ).showSnackBar(SnackBar(content: Text("OTP sent to $mobile")));
//
//     setState(() => _isLoading = false);
//   }
//
//   void _skip() {
//     //Navigate to home or next screen
//     context.go(AppRoutes.employer);
//   }
//
//   @override
//   void dispose() {
//     _nameController.dispose();
//     _mobileController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               context.colorScheme.primary.withOpacity(0.7),
//               context.colorScheme.primary,
//             ],
//           ),
//         ),
//         child: SafeArea(
//           child: Column(
//             children: [
//               // Top pattern area
//               Expanded(
//                 flex: 3,
//                 child: Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.all(20),
//                   child: CustomPaint(painter: BusinessIconsPainter()),
//                 ),
//               ),
//               // Bottom white card
//               Expanded(
//                 flex: 7,
//                 child: Container(
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: context.colorScheme.surface,
//                     borderRadius: const BorderRadius.only(
//                       topLeft: Radius.circular(30),
//                       topRight: Radius.circular(30),
//                     ),
//                   ),
//                   child: SingleChildScrollView(
//                     padding: const EdgeInsets.fromLTRB(30, 35, 30, 20),
//                     child: Form(
//                       key: _formKey,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'Welcome Back',
//                             style: context.textTheme.headlineLarge?.copyWith(
//                               fontWeight: FontWeight.bold,
//                               color: context.colorScheme.onSurface,
//                             ),
//                           ),
//                           const SizedBox(height: 6),
//                           Text(
//                             'Please Login To Your Account',
//                             style: context.textTheme.bodyMedium?.copyWith(
//                               color: context.colorScheme.onSurface.withOpacity(
//                                 0.6,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 25),
//
//                           /// Full Name Field
//                           TextFormField(
//                             controller: _nameController,
//                             decoration: InputDecoration(
//                               hintText: 'Full Name *',
//                               hintStyle: TextStyle(
//                                 color: Colors.grey.shade600,
//                                 fontSize: 16,
//                               ),
//                               filled: true,
//                               fillColor: Colors.grey.shade50,
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: BorderSide(
//                                   color: Colors.grey.shade400,
//                                   width: 1.5,
//                                 ),
//                               ),
//                               enabledBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: BorderSide(
//                                   color: Colors.grey.shade400,
//                                   width: 1.5,
//                                 ),
//                               ),
//                               focusedBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: BorderSide(
//                                   color: context.colorScheme.primary,
//                                   width: 2,
//                                 ),
//                               ),
//                               errorBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: const BorderSide(
//                                   color: Colors.red,
//                                   width: 1.5,
//                                 ),
//                               ),
//                               focusedErrorBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: const BorderSide(
//                                   color: Colors.red,
//                                   width: 2,
//                                 ),
//                               ),
//                               contentPadding: const EdgeInsets.symmetric(
//                                 horizontal: 20,
//                                 vertical: 18,
//                               ),
//                             ),
//                             style: const TextStyle(
//                               fontSize: 16,
//                               color: Colors.black87,
//                             ),
//                             validator: (value) {
//                               if (value == null || value.isEmpty) {
//                                 return "Full name is required";
//                               }
//                               if (value.length < 3) {
//                                 return "Name must be at least 3 characters";
//                               }
//                               return null;
//                             },
//                           ),
//
//                           const SizedBox(height: 18),
//
//                           /// Mobile Number Field
//                           TextFormField(
//                             controller: _mobileController,
//                             keyboardType: TextInputType.phone,
//                             decoration: InputDecoration(
//                               hintText: 'Mobile Number *',
//                               hintStyle: TextStyle(
//                                 color: Colors.grey.shade600,
//                                 fontSize: 16,
//                               ),
//                               filled: true,
//                               fillColor: Colors.grey.shade50,
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: BorderSide(
//                                   color: Colors.grey.shade400,
//                                   width: 1.5,
//                                 ),
//                               ),
//                               enabledBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: BorderSide(
//                                   color: Colors.grey.shade400,
//                                   width: 1.5,
//                                 ),
//                               ),
//                               focusedBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: BorderSide(
//                                   color: context.colorScheme.primary,
//                                   width: 2,
//                                 ),
//                               ),
//                               errorBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: const BorderSide(
//                                   color: Colors.red,
//                                   width: 1.5,
//                                 ),
//                               ),
//                               focusedErrorBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: const BorderSide(
//                                   color: Colors.red,
//                                   width: 2,
//                                 ),
//                               ),
//                               contentPadding: const EdgeInsets.symmetric(
//                                 horizontal: 20,
//                                 vertical: 18,
//                               ),
//                             ),
//                             style: const TextStyle(
//                               fontSize: 16,
//                               color: Colors.black87,
//                             ),
//                             validator: (value) {
//                               if (value == null || value.isEmpty) {
//                                 return "Mobile number is required";
//                               }
//                               if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
//                                 return "Enter a valid 10-digit mobile number";
//                               }
//                               return null;
//                             },
//                           ),
//
//                           const SizedBox(height: 18),
//
//                           /// Terms and Conditions Checkbox
//                           Row(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               SizedBox(
//                                 width: 24,
//                                 height: 24,
//                                 child: Checkbox(
//                                   value: _agreedToTerms,
//                                   onChanged: (value) {
//                                     setState(() {
//                                       _agreedToTerms = value ?? false;
//                                     });
//                                   },
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(4),
//                                   ),
//                                   activeColor: context.colorScheme.primary,
//                                 ),
//                               ),
//                               const SizedBox(width: 12),
//                               Expanded(
//                                 child: RichText(
//                                   text: TextSpan(
//                                     style: context.textTheme.bodySmall
//                                         ?.copyWith(
//                                           color: context.colorScheme.primary,
//                                           height: 1.4,
//                                         ),
//                                     children: const [
//                                       TextSpan(text: 'I Agree To '),
//                                       TextSpan(
//                                         text: 'Terms & Conditions',
//                                         style: TextStyle(
//                                           fontWeight: FontWeight.w600,
//                                         ),
//                                       ),
//                                       TextSpan(text: ' And\n'),
//                                       TextSpan(
//                                         text: 'Privacy Policy',
//                                         style: TextStyle(
//                                           fontWeight: FontWeight.w600,
//                                         ),
//                                       ),
//                                       TextSpan(text: '.'),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//
//                           const SizedBox(height: 25),
//
//                           /// Get OTP Button
//                           SizedBox(
//                             width: double.infinity,
//                             height: 56,
//                             child: ElevatedButton(
//                               onPressed: _isLoading ? null : _getOTP,
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: const Color(0xFF1976D2),
//                                 foregroundColor: Colors.white,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                                 elevation: 0,
//                                 disabledBackgroundColor: const Color(
//                                   0xFF1976D2,
//                                 ).withOpacity(0.6),
//                               ),
//                               child: _isLoading
//                                   ? const SizedBox(
//                                       width: 24,
//                                       height: 24,
//                                       child: CircularProgressIndicator(
//                                         color: Colors.white,
//                                         strokeWidth: 2.5,
//                                       ),
//                                     )
//                                   : Text(
//                                       'Get OTP',
//                                       style: context.textTheme.titleMedium
//                                           ?.copyWith(
//                                             color:
//                                                 context.colorScheme.onPrimary,
//                                             fontWeight: FontWeight.w600,
//                                           ),
//                                     ),
//                             ),
//                           ),
//
//                           const SizedBox(height: 40),
//
//                           /// Skip Button
//                           Center(
//                             child: TextButton(
//                               onPressed: _skip,
//                               style: TextButton.styleFrom(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 32,
//                                   vertical: 12,
//                                 ),
//                               ),
//                               child: Text(
//                                 'Skip',
//                                 style: context.textTheme.bodyLarge?.copyWith(
//                                   color: context.colorScheme.primary,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// /// Custom painter for the business icons pattern
// class BusinessIconsPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = const Color(0xFF1976D2).withOpacity(0.4)
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 2;
//
//     final fillPaint = Paint()
//       ..color = const Color(0xFF1976D2).withOpacity(0.3)
//       ..style = PaintingStyle.fill;
//
//     // Draw business-related icons pattern
//     final iconTypes = [
//       _IconType.briefcase,
//       _IconType.document,
//       _IconType.chart,
//       _IconType.lightbulb,
//       _IconType.gear,
//       _IconType.people,
//       _IconType.money,
//       _IconType.clock,
//     ];
//
//     for (int i = 0; i < 60; i++) {
//       final x = (i * 73.5) % size.width;
//       final y = ((i * 41.3) % size.height);
//       final iconType = iconTypes[i % iconTypes.length];
//
//       canvas.save();
//       canvas.translate(x, y);
//
//       _drawIcon(canvas, iconType, paint, fillPaint);
//
//       canvas.restore();
//     }
//   }
//
//   void _drawIcon(
//     Canvas canvas,
//     _IconType type,
//     Paint strokePaint,
//     Paint fillPaint,
//   ) {
//     switch (type) {
//       case _IconType.briefcase:
//         // Briefcase
//         canvas.drawRRect(
//           RRect.fromRectAndRadius(
//             const Rect.fromLTWH(-10, -6, 20, 12),
//             const Radius.circular(2),
//           ),
//           strokePaint,
//         );
//         canvas.drawRect(const Rect.fromLTWH(-4, -8, 8, 4), strokePaint);
//         break;
//
//       case _IconType.document:
//         // Document
//         canvas.drawRRect(
//           RRect.fromRectAndRadius(
//             const Rect.fromLTWH(-8, -10, 16, 20),
//             const Radius.circular(2),
//           ),
//           strokePaint,
//         );
//         canvas.drawLine(const Offset(-5, -5), const Offset(5, -5), strokePaint);
//         canvas.drawLine(const Offset(-5, 0), const Offset(5, 0), strokePaint);
//         canvas.drawLine(const Offset(-5, 5), const Offset(5, 5), strokePaint);
//         break;
//
//       case _IconType.chart:
//         // Bar chart
//         canvas.drawRect(const Rect.fromLTWH(-8, -2, 4, 10), fillPaint);
//         canvas.drawRect(const Rect.fromLTWH(-2, -6, 4, 14), fillPaint);
//         canvas.drawRect(const Rect.fromLTWH(4, -4, 4, 12), fillPaint);
//         break;
//
//       case _IconType.lightbulb:
//         // Lightbulb
//         canvas.drawCircle(const Offset(0, -4), 6, strokePaint);
//         canvas.drawRect(const Rect.fromLTWH(-3, 2, 6, 4), strokePaint);
//         break;
//
//       case _IconType.gear:
//         // Gear
//         canvas.drawCircle(const Offset(0, 0), 8, strokePaint);
//         canvas.drawCircle(const Offset(0, 0), 4, strokePaint);
//         for (int i = 0; i < 8; i++) {
//           canvas.save();
//           canvas.rotate(i * 3.14159 / 4);
//           canvas.drawRect(const Rect.fromLTWH(-1, -10, 2, 4), fillPaint);
//           canvas.restore();
//         }
//         break;
//
//       case _IconType.people:
//         // People
//         canvas.drawCircle(const Offset(-4, -6), 3, strokePaint);
//         canvas.drawCircle(const Offset(4, -6), 3, strokePaint);
//         canvas.drawPath(
//           Path()
//             ..moveTo(-7, 2)
//             ..lineTo(-7, 8)
//             ..lineTo(-1, 8)
//             ..lineTo(-1, 2),
//           strokePaint,
//         );
//         canvas.drawPath(
//           Path()
//             ..moveTo(1, 2)
//             ..lineTo(1, 8)
//             ..lineTo(7, 8)
//             ..lineTo(7, 2),
//           strokePaint,
//         );
//         break;
//
//       case _IconType.money:
//         // Dollar sign
//         canvas.drawCircle(const Offset(0, 0), 8, strokePaint);
//         canvas.drawLine(const Offset(0, -8), const Offset(0, 8), strokePaint);
//         canvas.drawPath(
//           Path()
//             ..moveTo(4, -4)
//             ..lineTo(-4, -4)
//             ..lineTo(-4, 0)
//             ..lineTo(4, 0)
//             ..lineTo(4, 4)
//             ..lineTo(-4, 4),
//           strokePaint,
//         );
//         break;
//
//       case _IconType.clock:
//         // Clock
//         canvas.drawCircle(const Offset(0, 0), 8, strokePaint);
//         canvas.drawLine(const Offset(0, 0), const Offset(0, -5), strokePaint);
//         canvas.drawLine(const Offset(0, 0), const Offset(4, 0), strokePaint);
//         break;
//     }
//   }
//
//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }
//
// enum _IconType {
//   briefcase,
//   document,
//   chart,
//   lightbulb,
//   gear,
//   people,
//   money,
//   clock,
// }


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:upxgen/core/routing/app_router.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import '../controller/login_controller.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/utils/role_utils.dart';


class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();

  bool _agreedToTerms = false;

  /// Triggered by "Get OTP" button.
  /// Calls [LoginController.mobileOtp] and navigates to OTP screen on success.
  Future<void> _getOTP() async {
    if (!_formKey.currentState!.validate()) return;

    if (!_agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please agree to Terms & Conditions and Privacy Policy',
          ),
        ),
      );
      return;
    }

    final mobileNo = _mobileController.text.trim();
    final userName = _nameController.text.trim();

    // Step 1 + 2 handled automatically inside the controller:
    //   GET  AppController/generate_key      → fetches AES key + iv
    //   POST AuthController/new_direct_login → sends OTP request
    await ref.read(loginControllerProvider.notifier).requestOtp(
      mobileNo: mobileNo,
      userName: userName,
    );

    if (!mounted) return;

    final loginState = ref.read(loginControllerProvider);

    loginState.when(
      data: (response) {
        if (response == null) return;

        if (response.status == '1' || response.code == '200') {
          // Navigate to OTP verification screen, passing mobile number
          context.go(
            '${AppRoutes.otp}?mobileNumber=$mobileNo',
            extra: response, // OtpResponse available on OTP screen via extra
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(response.message)),
          );
        }
      },
      loading: () {},
      error: (e, _) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      },
    );
  }

  // void _skip() {
  //   context.go(AppRoutes.employer);
  // }

  // AFTER:
  void _skip() {
    // Guest user — no roleId yet, use appRole string from SelectRoleScreen
    final role = RoleUtils.resolve(
      isLoggedIn: false,                       // not logged in
      roleId:     '',                          // no roleId for guest
      appRole:    AppPrefs.instance.appRole,   // set in SelectRoleScreen
    );
    context.go(RoleUtils.homeRouteFor(role));
  }

  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Watch login state for loading indicator
    final loginState = ref.watch(loginControllerProvider);
    final isLoading = loginState.isLoading;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              context.colorScheme.primary.withOpacity(0.7),
              context.colorScheme.primary,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top pattern area
              Expanded(
                flex: 3,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  child: CustomPaint(painter: BusinessIconsPainter()),
                ),
              ),
              // Bottom white card
              Expanded(
                flex: 7,
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: context.colorScheme.surface,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(30, 35, 30, 20),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Welcome Back',
                            style: context.textTheme.headlineLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: context.colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Please Login To Your Account',
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colorScheme.onSurface
                                  .withOpacity(0.6),
                            ),
                          ),
                          const SizedBox(height: 25),

                          /// Full Name Field
                          TextFormField(
                            controller: _nameController,
                            decoration: InputDecoration(
                              hintText: 'Full Name *',
                              hintStyle: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 16,
                              ),
                              filled: true,
                              fillColor: Colors.grey.shade50,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade400,
                                  width: 1.5,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade400,
                                  width: 1.5,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: context.colorScheme.primary,
                                  width: 2,
                                ),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Colors.red,
                                  width: 1.5,
                                ),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Colors.red,
                                  width: 2,
                                ),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 18,
                              ),
                            ),
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Full name is required';
                              }
                              if (value.length < 3) {
                                return 'Name must be at least 3 characters';
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 18),

                          /// Mobile Number Field
                          TextFormField(
                            controller: _mobileController,
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                              hintText: 'Mobile Number *',
                              hintStyle: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 16,
                              ),
                              filled: true,
                              fillColor: Colors.grey.shade50,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade400,
                                  width: 1.5,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Colors.grey.shade400,
                                  width: 1.5,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: context.colorScheme.primary,
                                  width: 2,
                                ),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Colors.red,
                                  width: 1.5,
                                ),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Colors.red,
                                  width: 2,
                                ),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 18,
                              ),
                            ),
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Mobile number is required';
                              }
                              if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                                return 'Enter a valid 10-digit mobile number';
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 18),

                          /// Terms and Conditions Checkbox
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 24,
                                height: 24,
                                child: Checkbox(
                                  value: _agreedToTerms,
                                  onChanged: (value) {
                                    setState(() {
                                      _agreedToTerms = value ?? false;
                                    });
                                  },
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  activeColor: context.colorScheme.primary,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: RichText(
                                  text: TextSpan(
                                    style: context.textTheme.bodySmall
                                        ?.copyWith(
                                      color: context.colorScheme.primary,
                                      height: 1.4,
                                    ),
                                    children: const [
                                      TextSpan(text: 'I Agree To '),
                                      TextSpan(
                                        text: 'Terms & Conditions',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      TextSpan(text: ' And\n'),
                                      TextSpan(
                                        text: 'Privacy Policy',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      TextSpan(text: '.'),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 25),

                          /// Get OTP Button
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: ElevatedButton(
                              onPressed: isLoading ? null : _getOTP,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF1976D2),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 0,
                                disabledBackgroundColor:
                                const Color(0xFF1976D2).withOpacity(0.6),
                              ),
                              child: isLoading
                                  ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2.5,
                                ),
                              )
                                  : Text(
                                'Get OTP',
                                style: context.textTheme.titleMedium
                                    ?.copyWith(
                                  color:
                                  context.colorScheme.onPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 40),

                          /// Skip Button
                          Center(
                            child: TextButton(
                              onPressed: _skip,
                              style: TextButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 32,
                                  vertical: 12,
                                ),
                              ),
                              child: Text(
                                'Skip',
                                style: context.textTheme.bodyLarge?.copyWith(
                                  color: context.colorScheme.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Custom painter for the business icons pattern
class BusinessIconsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1976D2).withOpacity(0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final fillPaint = Paint()
      ..color = const Color(0xFF1976D2).withOpacity(0.3)
      ..style = PaintingStyle.fill;

    final iconTypes = [
      _IconType.briefcase,
      _IconType.document,
      _IconType.chart,
      _IconType.lightbulb,
      _IconType.gear,
      _IconType.people,
      _IconType.money,
      _IconType.clock,
    ];

    for (int i = 0; i < 60; i++) {
      final x = (i * 73.5) % size.width;
      final y = ((i * 41.3) % size.height);
      final iconType = iconTypes[i % iconTypes.length];

      canvas.save();
      canvas.translate(x, y);
      _drawIcon(canvas, iconType, paint, fillPaint);
      canvas.restore();
    }
  }

  void _drawIcon(
      Canvas canvas,
      _IconType type,
      Paint strokePaint,
      Paint fillPaint,
      ) {
    switch (type) {
      case _IconType.briefcase:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(-10, -6, 20, 12),
            const Radius.circular(2),
          ),
          strokePaint,
        );
        canvas.drawRect(const Rect.fromLTWH(-4, -8, 8, 4), strokePaint);
        break;
      case _IconType.document:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(-8, -10, 16, 20),
            const Radius.circular(2),
          ),
          strokePaint,
        );
        canvas.drawLine(const Offset(-5, -5), const Offset(5, -5), strokePaint);
        canvas.drawLine(const Offset(-5, 0), const Offset(5, 0), strokePaint);
        canvas.drawLine(const Offset(-5, 5), const Offset(5, 5), strokePaint);
        break;
      case _IconType.chart:
        canvas.drawRect(const Rect.fromLTWH(-8, -2, 4, 10), fillPaint);
        canvas.drawRect(const Rect.fromLTWH(-2, -6, 4, 14), fillPaint);
        canvas.drawRect(const Rect.fromLTWH(4, -4, 4, 12), fillPaint);
        break;
      case _IconType.lightbulb:
        canvas.drawCircle(const Offset(0, -4), 6, strokePaint);
        canvas.drawRect(const Rect.fromLTWH(-3, 2, 6, 4), strokePaint);
        break;
      case _IconType.gear:
        canvas.drawCircle(const Offset(0, 0), 8, strokePaint);
        canvas.drawCircle(const Offset(0, 0), 4, strokePaint);
        for (int i = 0; i < 8; i++) {
          canvas.save();
          canvas.rotate(i * 3.14159 / 4);
          canvas.drawRect(const Rect.fromLTWH(-1, -10, 2, 4), fillPaint);
          canvas.restore();
        }
        break;
      case _IconType.people:
        canvas.drawCircle(const Offset(-4, -6), 3, strokePaint);
        canvas.drawCircle(const Offset(4, -6), 3, strokePaint);
        canvas.drawPath(
          Path()
            ..moveTo(-7, 2)
            ..lineTo(-7, 8)
            ..lineTo(-1, 8)
            ..lineTo(-1, 2),
          strokePaint,
        );
        canvas.drawPath(
          Path()
            ..moveTo(1, 2)
            ..lineTo(1, 8)
            ..lineTo(7, 8)
            ..lineTo(7, 2),
          strokePaint,
        );
        break;
      case _IconType.money:
        canvas.drawCircle(const Offset(0, 0), 8, strokePaint);
        canvas.drawLine(const Offset(0, -8), const Offset(0, 8), strokePaint);
        canvas.drawPath(
          Path()
            ..moveTo(4, -4)
            ..lineTo(-4, -4)
            ..lineTo(-4, 0)
            ..lineTo(4, 0)
            ..lineTo(4, 4)
            ..lineTo(-4, 4),
          strokePaint,
        );
        break;
      case _IconType.clock:
        canvas.drawCircle(const Offset(0, 0), 8, strokePaint);
        canvas.drawLine(const Offset(0, 0), const Offset(0, -5), strokePaint);
        canvas.drawLine(const Offset(0, 0), const Offset(4, 0), strokePaint);
        break;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

enum _IconType {
  briefcase,
  document,
  chart,
  lightbulb,
  gear,
  people,
  money,
  clock,
}