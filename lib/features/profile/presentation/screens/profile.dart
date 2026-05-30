// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:upxgen/core/constants/assets.dart';
// import 'package:upxgen/core/local/app_prefs.dart';
// import 'package:upxgen/core/theme/app_theme.dart';
// import 'package:upxgen/widgets/AppShell/appshell.dart';
//
// // ─────────────────────────────────────────────
// // DUMMY DATA
// // ─────────────────────────────────────────────
//
// class _Connection {
//   final String name, field;
//   final String? avatarUrl;
//   const _Connection(this.name, this.field, {this.avatarUrl});
// }
//
// // ─────────────────────────────────────────────
// // PROFILE SCREEN
// // ─────────────────────────────────────────────
//
// class ProfileScreen extends StatefulWidget {
//   const ProfileScreen({super.key});
//
//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }
//
// class _ProfileScreenState extends State<ProfileScreen>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//
//   // Profile data (in real app comes from Riverpod provider / API)
//   File? _avatarFile;
//   String _name = AppPrefs.instance.userName.isNotEmpty
//       ? AppPrefs.instance.userName
//       : 'Aditi';
//   String _field = AppPrefs.instance.designationName.isNotEmpty
//       ? AppPrefs.instance.designationName
//       : 'Software Engineering';
//   int _profilePct = 100;
//
//   // Personal info fields
//   String _email = AppPrefs.instance.mobileNo.isNotEmpty
//       ? 'aditi.g@uvktech.com'
//       : 'aditi.g@uvktech.com';
//   String _phone = AppPrefs.instance.mobileNo.isNotEmpty
//       ? AppPrefs.instance.mobileNo
//       : '7887332832';
//   String _gender = 'Female';
//   String _state = 'Maharashtra';
//   String _city = 'Nashik';
//   String _address = 'Mumbai - Nashik Expy';
//   String _pincode = '422009';
//   String _university = 'SPPU';
//   String _college = 'K.T.H.M. College Nashik';
//   String _year = 'Pass Out';
//   String _experience = '0-1 years';
//   String _company = 'Uvk Link Pvt Ltd.';
//   String _skill = 'Mobile App Developer';
//   String _qualification = 'Computer / IT';
//   List<String> _specs = ['Software Engineering', 'M.Sc Computer Science'];
//   String _resumeName = 'resume_697b68a0c04cc.pdf';
//
//   static const _connections = [
//     _Connection('DEVEN', 'MBA in Supply Chain Management SCM'),
//     _Connection('Archana Rajput', 'Uvk Link'),
//     _Connection('upXgen', 'UVK technologies Pvt Ltd'),
//     _Connection('Bhakti', 'Diploma in Computer Engineering'),
//     _Connection('Bhavesh Bhavsar', 'MBA in Information Technology IT (Mana...'),
//     _Connection('Gauri Bote', 'Diploma in Mechanical Engineer...'),
//     _Connection('Siddhesh Avhad', 'Diploma in Computer Engineering'),
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 4, vsync: this);
//     _tabController.addListener(() => setState(() {}));
//   }
//
//   @override
//   void dispose() {
//     _tabController.dispose();
//     super.dispose();
//   }
//
//   // ── Image picker ──────────────────────────────────────────────────────────
//   Future<void> _pickImage() async {
//     final picker = ImagePicker();
//     showModalBottomSheet(
//       context: context,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (_) => SafeArea(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             ListTile(
//               leading: Image.asset(AppAssets.camera, width: 24, height: 24),
//               title: const Text('Camera'),
//               onTap: () async {
//                 Navigator.pop(context);
//                 final f = await picker.pickImage(source: ImageSource.camera);
//                 if (f != null) setState(() => _avatarFile = File(f.path));
//               },
//             ),
//             ListTile(
//               leading: Image.asset(AppAssets.gallery, width: 24, height: 24),
//               title: const Text('Gallery'),
//               onTap: () async {
//                 Navigator.pop(context);
//                 final f = await picker.pickImage(source: ImageSource.gallery);
//                 if (f != null) setState(() => _avatarFile = File(f.path));
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // ─────────────────────────────────────────────
//   // BUILD
//   // ─────────────────────────────────────────────
//
//   @override
//   Widget build(BuildContext context) {
//     return ColoredBox(
//       color: const Color(0xFFF2F2F2),
//       child: Column(
//         children: [
//           // ── FIXED top section (never scrolls) ──────────────────────────
//           _buildAppBar(context),
//           _buildBannerAndAvatar(context),
//           _buildProfileInfo(context),
//           _buildTabBar(context),
//
//           // ── SCROLLABLE tab content below tabs ───────────────────────────
//           Expanded(
//             child: SingleChildScrollView(
//               physics: const BouncingScrollPhysics(),
//               child: Column(
//                 children: [
//                   _buildTabContent(context),
//                   const SizedBox(height: 20),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // ── APP BAR ────────────────────────────────────────────────────────────────
//   Widget _buildAppBar(BuildContext context) {
//     final scheme = context.colorScheme;
//     return Container(
//       color: scheme.primary,
//       child: SafeArea(
//         bottom: false,
//         child: Container(
//           height: 56,
//           padding: const EdgeInsets.symmetric(horizontal: 16),
//           child: Row(
//             children: [
//               GestureDetector(
//                 onTap: AppShell.openDrawer,
//                 child: Icon(Icons.menu, color: scheme.onPrimary, size: 26),
//               ),
//               const SizedBox(width: 20),
//               Text(
//                 'Profile',
//                 style: context.textTheme.titleLarge?.copyWith(
//                   color: scheme.onPrimary,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   // ── BANNER + AVATAR ────────────────────────────────────────────────────────
//   // Avatar is centred on the banner's bottom edge — half inside banner,
//   // half below it — exactly like the Kotlin screenshot.
//   Widget _buildBannerAndAvatar(BuildContext context) {
//     const double bannerH = 110;
//     const double avatarSize = 75; // diameter of the photo circle
//     const double ringExtra = 6; // padding for the progress ring arc
//     const double ringSize = avatarSize + ringExtra * 2;
//     const double badgeH = 24;
//     // Total height = banner + bottom half of avatar + ring extra + badge only
//     const double totalH = bannerH + avatarSize / 2 + ringExtra + badgeH + 2;
//
//     return SizedBox(
//       width: double.infinity,
//       height: totalH,
//       child: Stack(
//         clipBehavior: Clip.none,
//         children: [
//           // ── White fill below banner so no grey gap shows ──────────────
//           Positioned(
//             top: bannerH,
//             left: 0,
//             right: 0,
//             bottom: 0,
//             child: Container(color: Colors.white),
//           ),
//
//           // ── Banner image ──────────────────────────────────────────────
//           Positioned(
//             top: 0,
//             left: 0,
//             right: 0,
//             height: bannerH,
//             child: Stack(
//               fit: StackFit.expand,
//               children: [
//                 Image.asset(
//                   AppAssets.profileBanner,
//                   fit: BoxFit.cover,
//                   errorBuilder: (_, __, ___) => Image.network(
//                     'https://images.unsplash.com/photo-1541140532154-b024d705b90a?w=800&q=80',
//                     fit: BoxFit.cover,
//                     errorBuilder: (_, __, ___) =>
//                         Container(color: Colors.grey[300]),
//                   ),
//                 ),
//                 // Purple gradient left
//                 Positioned(
//                   left: 0,
//                   top: 0,
//                   bottom: 0,
//                   width: 100,
//                   child: Container(
//                     decoration: const BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [Color(0xFF7B2FBE), Colors.transparent],
//                         begin: Alignment.centerLeft,
//                         end: Alignment.centerRight,
//                       ),
//                     ),
//                   ),
//                 ),
//                 // Circuit lines right
//                 Positioned(
//                   right: 0,
//                   bottom: 0,
//                   width: 220,
//                   height: 90,
//                   child: CustomPaint(painter: _CircuitPainter()),
//                 ),
//               ],
//             ),
//           ),
//
//           // ── Avatar — centred on banner bottom edge ────────────────────
//           // Top = bannerH - avatarSize/2 - ringExtra  → overlaps banner
//           Positioned(
//             top: bannerH - avatarSize / 2 - ringExtra,
//             left: 16,
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // Progress ring + photo
//                 SizedBox(
//                   width: ringSize,
//                   height: ringSize,
//                   child: Stack(
//                     alignment: Alignment.center,
//                     children: [
//                       // Grey track (full circle)
//                       CustomPaint(
//                         size: Size(ringSize, ringSize),
//                         painter: _ProgressRingPainter(
//                           progress: 1.0,
//                           color: Colors.grey[300]!,
//                           strokeWidth: 4,
//                         ),
//                       ),
//                       // Green arc = profile completion %
//                       CustomPaint(
//                         size: Size(ringSize, ringSize),
//                         painter: _ProgressRingPainter(
//                           progress: _profilePct / 100.0,
//                           color: Colors.green,
//                           strokeWidth: 4,
//                         ),
//                       ),
//                       // Photo
//                       CircleAvatar(
//                         radius: avatarSize / 2,
//                         backgroundColor: Colors.grey[200],
//                         backgroundImage: _avatarFile != null
//                             ? FileImage(_avatarFile!) as ImageProvider
//                             : AppPrefs.instance.userProfile.isNotEmpty
//                             ? NetworkImage(AppPrefs.instance.userProfile)
//                             : null,
//                         child:
//                             (_avatarFile == null &&
//                                 AppPrefs.instance.userProfile.isEmpty)
//                             ? Image.asset(
//                                 AppAssets.worker,
//                                 width: avatarSize * 0.65,
//                                 height: avatarSize * 0.65,
//                               )
//                             : null,
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 const SizedBox(height: 4),
//
//                 // % badge below avatar
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 14,
//                     vertical: 4,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(10),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.12),
//                         blurRadius: 6,
//                         offset: const Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   child: Text(
//                     '$_profilePct%',
//                     style: const TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 13,
//                       color: Colors.black87,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // ── PROFILE INFO ──────────────────────────────────────────────────────────
//   Widget _buildProfileInfo(BuildContext context) {
//     final scheme = context.colorScheme;
//     return Container(
//       color: Colors.white,
//       padding: const EdgeInsets.only(top: 4, left: 16, right: 12, bottom: 10),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   _name,
//                   style: const TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 const SizedBox(height: 3),
//                 Text(
//                   _field,
//                   style: const TextStyle(fontSize: 14, color: Colors.black54),
//                 ),
//               ],
//             ),
//           ),
//           // Edit button → Edit Profile bottom sheet
//           GestureDetector(
//             onTap: () => _showEditProfileSheet(context),
//             child: Column(
//               children: [
//                 Container(
//                   width: 34,
//                   height: 34,
//                   decoration: BoxDecoration(
//                     border: Border.all(color: scheme.primary, width: 1.5),
//                     borderRadius: BorderRadius.circular(6),
//                   ),
//                   child: Icon(
//                     Icons.edit_outlined,
//                     color: scheme.primary,
//                     size: 18,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   'Edit',
//                   style: TextStyle(
//                     color: scheme.primary,
//                     fontSize: 12,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // ── TAB BAR ────────────────────────────────────────────────────────────────
//   Widget _buildTabBar(BuildContext context) {
//     final scheme = context.colorScheme;
//     return Container(
//       color: Colors.white,
//       child: TabBar(
//         controller: _tabController,
//         isScrollable: true,
//         labelColor: scheme.primary,
//         unselectedLabelColor: Colors.black45,
//         labelStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
//         unselectedLabelStyle: const TextStyle(
//           fontWeight: FontWeight.w400,
//           fontSize: 13,
//         ),
//         indicatorColor: scheme.primary,
//         indicatorWeight: 2.5,
//         tabs: const [
//           Tab(text: 'PERSONAL INFO'),
//           Tab(text: 'POST'),
//           Tab(text: 'SAVE POST'),
//           Tab(text: 'CONNECTIONS'),
//         ],
//       ),
//     );
//   }
//
//   // ── TAB CONTENT ───────────────────────────────────────────────────────────
//   Widget _buildTabContent(BuildContext context) {
//     switch (_tabController.index) {
//       case 0:
//         return _buildPersonalInfoTab(context);
//       case 1:
//         return _emptyState();
//       case 2:
//         return _emptyState();
//       case 3:
//         return _buildConnectionsTab(context);
//       default:
//         return _emptyState();
//     }
//   }
//
//   // ─────────────────────────────────────────────
//   // TAB 0 — PERSONAL INFO
//   // ─────────────────────────────────────────────
//   Widget _buildPersonalInfoTab(BuildContext context) {
//     final scheme = context.colorScheme;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // Edit link
//         Padding(
//           padding: const EdgeInsets.only(right: 12, top: 8, bottom: 4),
//           child: Align(
//             alignment: Alignment.centerRight,
//             child: GestureDetector(
//               onTap: () => _showEditDetailsSheet(context),
//               child: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // Container(
//                   //   width: 30, height: 30,
//                   //   decoration: BoxDecoration(
//                   //     border: Border.all(color: scheme.primary, width: 1.5),
//                   //     borderRadius: BorderRadius.circular(6),
//                   //   ),
//                   //   child: Icon(Icons.edit_outlined,
//                   //       color: scheme.primary, size: 16),
//                   // ),
//                   // const SizedBox(width: 4),
//                   Text(
//                     'Edit',
//                     style: TextStyle(
//                       color: scheme.primary,
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//
//         // Personal Info card
//         _card(
//           child: Column(
//             children: [
//               _infoRow(AppAssets.baselinePerson24, _email, false),
//               _div(),
//               _infoRow(AppAssets.baselineCall20, _phone, false),
//               _div(),
//               _infoRow(AppAssets.baselinePerson241, _gender, false),
//               _div(),
//               _infoRow(AppAssets.baselineLocationOn24, _state, false),
//               _div(),
//               _infoRow(AppAssets.pin, _city, false),
//               _div(),
//               _infoRow(AppAssets.user, _address, false),
//               _div(),
//               _infoRow(AppAssets.zipCode, _pincode, false),
//               _div(),
//               _infoRow(AppAssets.university, _university, false),
//               _div(),
//               _infoRow(AppAssets.college, _college, false),
//               _div(),
//               _infoRow(AppAssets.degree, _year, false),
//               _div(),
//               _infoRow(AppAssets.baselineWork24, _experience, false),
//               _div(),
//               _infoRow(AppAssets.user, _company, false),
//             ],
//           ),
//         ),
//
//         const SizedBox(height: 12),
//
//         // Skills + Qualification + Specialization card
//         _card(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _sectionTitle('Skill'),
//               const SizedBox(height: 10),
//               _dashedBox(
//                 child: Row(
//                   children: [
//                     Container(
//                       width: 38,
//                       height: 38,
//                       decoration: BoxDecoration(
//                         color: Colors.grey[100],
//                         shape: BoxShape.circle,
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(8),
//                         child: Image.asset(AppAssets.skill, color: Colors.grey),
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Text(
//                       _skill,
//                       style: TextStyle(fontSize: 14, color: Colors.grey[600]),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 16),
//               _sectionTitle('Qualification'),
//               const SizedBox(height: 8),
//               Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 14,
//                   vertical: 12,
//                 ),
//                 decoration: BoxDecoration(
//                   color: Colors.grey[50],
//                   borderRadius: BorderRadius.circular(8),
//                   border: Border.all(color: Colors.grey[200]!),
//                 ),
//                 child: Row(
//                   children: [
//                     Image.asset(
//                       AppAssets.degree,
//                       width: 20,
//                       height: 20,
//                       color: Colors.grey[500],
//                     ),
//                     const SizedBox(width: 12),
//                     Text(
//                       _qualification,
//                       style: TextStyle(fontSize: 14, color: Colors.grey[700]),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 16),
//               _sectionTitle('Specialization'),
//               const SizedBox(height: 8),
//               Wrap(
//                 spacing: 8,
//                 runSpacing: 8,
//                 children: _specs
//                     .map(
//                       (s) => Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 14,
//                           vertical: 7,
//                         ),
//                         decoration: BoxDecoration(
//                           color: Colors.grey[200],
//                           borderRadius: BorderRadius.circular(20),
//                         ),
//                         child: Text(
//                           s,
//                           style: const TextStyle(
//                             fontSize: 13,
//                             color: Colors.black87,
//                           ),
//                         ),
//                       ),
//                     )
//                     .toList(),
//               ),
//             ],
//           ),
//         ),
//
//         const SizedBox(height: 12),
//
//         // Upload Resume card
//         _card(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _sectionTitle('Upload a Resume'),
//               const SizedBox(height: 12),
//               _dashedBox(
//                 child: Row(
//                   children: [
//                     // PDF icon block
//                     SizedBox(
//                       width: 48,
//                       height: 58,
//                       child: Stack(
//                         children: [
//                           Container(
//                             width: 48,
//                             height: 58,
//                             decoration: BoxDecoration(
//                               color: const Color(0xFFFFF3F3),
//                               borderRadius: BorderRadius.circular(4),
//                               border: Border.all(
//                                 color: Colors.red[200]!,
//                                 width: 0.5,
//                               ),
//                             ),
//                           ),
//                           const Positioned(
//                             top: 6,
//                             left: 0,
//                             right: 0,
//                             child: Icon(
//                               Icons.picture_as_pdf,
//                               color: Colors.red,
//                               size: 26,
//                             ),
//                           ),
//                           Positioned(
//                             bottom: 0,
//                             left: 0,
//                             right: 0,
//                             child: Container(
//                               decoration: const BoxDecoration(
//                                 color: Colors.red,
//                                 borderRadius: BorderRadius.only(
//                                   bottomLeft: Radius.circular(4),
//                                   bottomRight: Radius.circular(4),
//                                 ),
//                               ),
//                               padding: const EdgeInsets.symmetric(vertical: 2),
//                               child: const Text(
//                                 'PDF',
//                                 textAlign: TextAlign.center,
//                                 style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 10,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(width: 14),
//                     Expanded(
//                       child: Text(
//                         _resumeName,
//                         style: const TextStyle(
//                           fontSize: 14,
//                           color: Colors.black54,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
//
//   // ─────────────────────────────────────────────
//   // TAB 3 — CONNECTIONS
//   // ─────────────────────────────────────────────
//   Widget _buildConnectionsTab(BuildContext context) {
//     final scheme = context.colorScheme;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
//           child: Row(
//             children: [
//               Text(
//                 'Followers ',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: scheme.primary,
//                 ),
//               ),
//               Text(
//                 '${_connections.length}',
//                 style: const TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black87,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         ..._connections.map((c) => _connectionCard(context, c)).toList(),
//       ],
//     );
//   }
//
//   Widget _connectionCard(BuildContext context, _Connection c) {
//     final scheme = context.colorScheme;
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.06),
//             blurRadius: 6,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           CircleAvatar(
//             radius: 26,
//             backgroundColor: Colors.grey[200],
//             backgroundImage: c.avatarUrl != null
//                 ? NetworkImage(c.avatarUrl!)
//                 : null,
//             child: c.avatarUrl == null
//                 ? Image.asset(AppAssets.worker, width: 34, height: 34)
//                 : null,
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   c.name,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 14,
//                     color: Colors.black87,
//                   ),
//                 ),
//                 const SizedBox(height: 3),
//                 Text(
//                   c.field,
//                   style: TextStyle(fontSize: 12, color: Colors.grey[600]),
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(width: 8),
//           // Message button
//           ElevatedButton(
//             onPressed: () {},
//             style: ElevatedButton.styleFrom(
//               backgroundColor: scheme.primary,
//               foregroundColor: scheme.onPrimary,
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               textStyle: const TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             child: const Text('Message'),
//           ),
//           const SizedBox(width: 4),
//           // 3-dot
//           Icon(Icons.more_vert, color: Colors.grey[500], size: 20),
//         ],
//       ),
//     );
//   }
//
//   // ─────────────────────────────────────────────
//   // EDIT PROFILE BOTTOM SHEET (Image 4)
//   // Avatar picker + name field + Cancel/Submit
//   // ─────────────────────────────────────────────
//   void _showEditProfileSheet(BuildContext context) {
//     final scheme = context.colorScheme;
//     final nameCtrl = TextEditingController(text: _name);
//
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       builder: (ctx) => StatefulBuilder(
//         builder: (ctx, setSheet) {
//           return Padding(
//             padding: EdgeInsets.only(
//               bottom: MediaQuery.of(ctx).viewInsets.bottom,
//             ),
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // Drag handle
//                   Container(
//                     width: 40,
//                     height: 4,
//                     margin: const EdgeInsets.only(bottom: 12),
//                     decoration: BoxDecoration(
//                       color: Colors.grey[300],
//                       borderRadius: BorderRadius.circular(2),
//                     ),
//                   ),
//                   const Text(
//                     'Edit Profile',
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 20),
//
//                   // Avatar with camera badge
//                   GestureDetector(
//                     onTap: () async {
//                       Navigator.pop(ctx);
//                       await _pickImage();
//                     },
//                     child: Stack(
//                       children: [
//                         CircleAvatar(
//                           radius: 52,
//                           backgroundColor: Colors.grey[200],
//                           backgroundImage: _avatarFile != null
//                               ? FileImage(_avatarFile!) as ImageProvider
//                               : AppPrefs.instance.userProfile.isNotEmpty
//                               ? NetworkImage(AppPrefs.instance.userProfile)
//                               : null,
//                           child:
//                               (_avatarFile == null &&
//                                   AppPrefs.instance.userProfile.isEmpty)
//                               ? Image.asset(
//                                   AppAssets.worker,
//                                   width: 60,
//                                   height: 60,
//                                 )
//                               : null,
//                         ),
//                         Positioned(
//                           bottom: 2,
//                           right: 2,
//                           child: Container(
//                             width: 32,
//                             height: 32,
//                             decoration: BoxDecoration(
//                               color: scheme.primary,
//                               shape: BoxShape.circle,
//                               border: Border.all(color: Colors.white, width: 2),
//                             ),
//                             child: Icon(
//                               Icons.camera_alt,
//                               color: scheme.onPrimary,
//                               size: 16,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   const SizedBox(height: 24),
//
//                   // Name field
//                   Container(
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: Colors.grey[300]!),
//                     ),
//                     child: TextField(
//                       controller: nameCtrl,
//                       decoration: InputDecoration(
//                         prefixIcon: Icon(
//                           Icons.person_outline,
//                           color: Colors.grey[500],
//                         ),
//                         hintText: 'Name',
//                         border: InputBorder.none,
//                         contentPadding: const EdgeInsets.symmetric(
//                           vertical: 14,
//                         ),
//                       ),
//                     ),
//                   ),
//
//                   const SizedBox(height: 24),
//
//                   // Cancel / Submit
//                   Row(
//                     children: [
//                       Expanded(
//                         child: OutlinedButton(
//                           onPressed: () => Navigator.pop(ctx),
//                           style: OutlinedButton.styleFrom(
//                             padding: const EdgeInsets.symmetric(vertical: 14),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                             side: BorderSide(color: scheme.primary),
//                           ),
//                           child: Text(
//                             'Cancel',
//                             style: TextStyle(color: scheme.primary),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: ElevatedButton(
//                           onPressed: () {
//                             setState(() => _name = nameCtrl.text.trim());
//                             Navigator.pop(ctx);
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: scheme.primary,
//                             foregroundColor: scheme.onPrimary,
//                             padding: const EdgeInsets.symmetric(vertical: 14),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                           ),
//                           child: const Text('Submit'),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // ─────────────────────────────────────────────
//   // EDIT DETAILS BOTTOM SHEET (Image 3)
//   // Full form with all personal info fields
//   // ─────────────────────────────────────────────
//   void _showEditDetailsSheet(BuildContext context) {
//     final scheme = context.colorScheme;
//
//     // Local controllers
//     final emailCtrl = TextEditingController(text: _email);
//     final skillCtrl = TextEditingController(text: _skill);
//     final companyCtrl = TextEditingController(text: _company);
//     final uniCtrl = TextEditingController(text: _university);
//     final collegeCtrl = TextEditingController(text: _college);
//     final addrCtrl = TextEditingController(text: _address);
//     final pinCtrl = TextEditingController(text: _pincode);
//
//     String genderSel = _gender;
//     String qualSel = _qualification;
//     String yearSel = _year;
//     String expSel = _experience;
//     String stateSel = _state;
//     String citySel = _city;
//
//     final genders = ['Male', 'Female', 'Other'];
//     final quals = ['Computer / IT', 'Engineering', 'Management', 'Science'];
//     final years = ['1st Year', '2nd Year', '3rd Year', '4th Year', 'Pass Out'];
//     final experiences = ['0-1 years', '1-3 years', '3-5 years', '5+ years'];
//     final states = ['Maharashtra', 'Gujarat', 'Delhi', 'Karnataka'];
//     final cities = ['Nashik', 'Pune', 'Mumbai', 'Nagpur'];
//
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
//       ),
//       builder: (ctx) => StatefulBuilder(
//         builder: (ctx, setSheet) {
//           Widget field(Widget child) =>
//               Padding(padding: const EdgeInsets.only(bottom: 12), child: child);
//
//           Widget textField(
//             TextEditingController ctrl,
//             String hint, {
//             Widget? prefix,
//           }) {
//             return field(
//               Container(
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(color: Colors.grey[300]!),
//                 ),
//                 child: TextField(
//                   controller: ctrl,
//                   decoration: InputDecoration(
//                     hintText: hint,
//                     prefixIcon: prefix,
//                     border: InputBorder.none,
//                     contentPadding: const EdgeInsets.symmetric(
//                       horizontal: 14,
//                       vertical: 14,
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           }
//
//           Widget dropdown(
//             String val,
//             List<String> items,
//             ValueChanged<String?> onChanged,
//           ) {
//             return field(
//               Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 14,
//                   vertical: 4,
//                 ),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(10),
//                   border: Border.all(color: Colors.grey[300]!),
//                 ),
//                 child: DropdownButtonHideUnderline(
//                   child: DropdownButton<String>(
//                     value: items.contains(val) ? val : null,
//                     isExpanded: true,
//                     hint: Text(val),
//                     items: items
//                         .map((e) => DropdownMenuItem(value: e, child: Text(e)))
//                         .toList(),
//                     onChanged: onChanged,
//                   ),
//                 ),
//               ),
//             );
//           }
//
//           return DraggableScrollableSheet(
//             expand: false,
//             initialChildSize: 0.92,
//             minChildSize: 0.5,
//             maxChildSize: 0.97,
//             builder: (_, scrollCtrl) => Padding(
//               padding: EdgeInsets.only(
//                 bottom: MediaQuery.of(ctx).viewInsets.bottom,
//               ),
//               child: Column(
//                 children: [
//                   // drag handle
//                   Container(
//                     width: 40,
//                     height: 4,
//                     margin: const EdgeInsets.symmetric(vertical: 12),
//                     decoration: BoxDecoration(
//                       color: Colors.grey[300],
//                       borderRadius: BorderRadius.circular(2),
//                     ),
//                   ),
//                   const Text(
//                     'Edit Profile',
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 8),
//
//                   Expanded(
//                     child: ListView(
//                       controller: scrollCtrl,
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 16,
//                         vertical: 8,
//                       ),
//                       children: [
//                         // Email (read-only)
//                         textField(
//                           emailCtrl,
//                           'Email',
//                           prefix: Icon(
//                             Icons.email_outlined,
//                             color: Colors.grey[500],
//                           ),
//                         ),
//                         // Gender
//                         dropdown(
//                           genderSel,
//                           genders,
//                           (v) => setSheet(() => genderSel = v!),
//                         ),
//                         // Qualification
//                         dropdown(
//                           qualSel,
//                           quals,
//                           (v) => setSheet(() => qualSel = v!),
//                         ),
//                         // Specialization chips
//                         field(
//                           Container(
//                             padding: const EdgeInsets.all(12),
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(10),
//                               border: Border.all(color: Colors.grey[300]!),
//                             ),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   'Specialization *',
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.grey[500],
//                                   ),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 Wrap(
//                                   spacing: 8,
//                                   runSpacing: 8,
//                                   children: _specs
//                                       .map(
//                                         (s) => Container(
//                                           padding: const EdgeInsets.symmetric(
//                                             horizontal: 12,
//                                             vertical: 6,
//                                           ),
//                                           decoration: BoxDecoration(
//                                             color: Colors.grey[200],
//                                             borderRadius: BorderRadius.circular(
//                                               20,
//                                             ),
//                                           ),
//                                           child: Text(
//                                             s,
//                                             style: const TextStyle(
//                                               fontSize: 13,
//                                             ),
//                                           ),
//                                         ),
//                                       )
//                                       .toList(),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                         // Skill
//                         textField(
//                           skillCtrl,
//                           'Mobile App Developer',
//                           prefix: Padding(
//                             padding: const EdgeInsets.all(10),
//                             child: Image.asset(
//                               AppAssets.skill,
//                               width: 20,
//                               height: 20,
//                               color: Colors.grey[500],
//                             ),
//                           ),
//                         ),
//                         // Year
//                         dropdown(
//                           yearSel,
//                           years,
//                           (v) => setSheet(() => yearSel = v!),
//                         ),
//                         // Experience
//                         dropdown(
//                           expSel,
//                           experiences,
//                           (v) => setSheet(() => expSel = v!),
//                         ),
//                         // Company
//                         textField(
//                           companyCtrl,
//                           'Company',
//                           prefix: Icon(
//                             Icons.home_outlined,
//                             color: Colors.grey[500],
//                           ),
//                         ),
//                         // University
//                         textField(
//                           uniCtrl,
//                           'University',
//                           prefix: Padding(
//                             padding: const EdgeInsets.all(10),
//                             child: Image.asset(
//                               AppAssets.university,
//                               width: 20,
//                               height: 20,
//                               color: Colors.grey[500],
//                             ),
//                           ),
//                         ),
//                         // College
//                         textField(
//                           collegeCtrl,
//                           'College',
//                           prefix: Padding(
//                             padding: const EdgeInsets.all(10),
//                             child: Image.asset(
//                               AppAssets.college,
//                               width: 20,
//                               height: 20,
//                               color: Colors.grey[500],
//                             ),
//                           ),
//                         ),
//                         // State
//                         dropdown(
//                           stateSel,
//                           states,
//                           (v) => setSheet(() => stateSel = v!),
//                         ),
//                         // City
//                         dropdown(
//                           citySel,
//                           cities,
//                           (v) => setSheet(() => citySel = v!),
//                         ),
//                         // Address
//                         textField(
//                           addrCtrl,
//                           'Address',
//                           prefix: Icon(
//                             Icons.home_outlined,
//                             color: Colors.grey[500],
//                           ),
//                         ),
//                         // Pincode
//                         textField(
//                           pinCtrl,
//                           'Pincode',
//                           prefix: Padding(
//                             padding: const EdgeInsets.all(10),
//                             child: Image.asset(
//                               AppAssets.zipCode,
//                               width: 20,
//                               height: 20,
//                               color: Colors.grey[500],
//                             ),
//                           ),
//                         ),
//
//                         // Upload Resume
//                         const Text(
//                           'Upload a Resume *',
//                           style: TextStyle(
//                             fontSize: 15,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black87,
//                           ),
//                         ),
//                         const SizedBox(height: 10),
//                         _dashedBox(
//                           child: Row(
//                             children: [
//                               SizedBox(
//                                 width: 48,
//                                 height: 56,
//                                 child: Stack(
//                                   children: [
//                                     Container(
//                                       decoration: BoxDecoration(
//                                         color: const Color(0xFFFFF3F3),
//                                         borderRadius: BorderRadius.circular(4),
//                                         border: Border.all(
//                                           color: Colors.red[200]!,
//                                           width: 0.5,
//                                         ),
//                                       ),
//                                     ),
//                                     const Positioned(
//                                       top: 6,
//                                       left: 0,
//                                       right: 0,
//                                       child: Icon(
//                                         Icons.picture_as_pdf,
//                                         color: Colors.red,
//                                         size: 24,
//                                       ),
//                                     ),
//                                     Positioned(
//                                       bottom: 0,
//                                       left: 0,
//                                       right: 0,
//                                       child: Container(
//                                         color: Colors.red,
//                                         padding: const EdgeInsets.symmetric(
//                                           vertical: 2,
//                                         ),
//                                         child: const Text(
//                                           'PDF',
//                                           textAlign: TextAlign.center,
//                                           style: TextStyle(
//                                             color: Colors.white,
//                                             fontSize: 9,
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               const SizedBox(width: 12),
//                               Expanded(
//                                 child: Text(
//                                   _resumeName,
//                                   style: const TextStyle(
//                                     fontSize: 13,
//                                     color: Colors.black54,
//                                   ),
//                                 ),
//                               ),
//                               TextButton.icon(
//                                 onPressed: () {},
//                                 icon: Icon(
//                                   Icons.upload,
//                                   color: scheme.primary,
//                                   size: 18,
//                                 ),
//                                 label: Text(
//                                   'Upload',
//                                   style: TextStyle(
//                                     color: scheme.primary,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(height: 20),
//                       ],
//                     ),
//                   ),
//
//                   // CANCEL / SUBMIT
//                   Padding(
//                     padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
//                     child: Row(
//                       children: [
//                         Expanded(
//                           child: ElevatedButton(
//                             onPressed: () => Navigator.pop(ctx),
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.white,
//                               foregroundColor: scheme.primary,
//                               padding: const EdgeInsets.symmetric(vertical: 14),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10),
//                                 side: BorderSide(color: scheme.primary),
//                               ),
//                             ),
//                             child: const Text(
//                               'CANCEL',
//                               style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 letterSpacing: 1,
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: ElevatedButton(
//                             onPressed: () {
//                               setState(() {
//                                 _email = emailCtrl.text.trim();
//                                 _gender = genderSel;
//                                 _qualification = qualSel;
//                                 _skill = skillCtrl.text.trim();
//                                 _year = yearSel;
//                                 _experience = expSel;
//                                 _company = companyCtrl.text.trim();
//                                 _university = uniCtrl.text.trim();
//                                 _college = collegeCtrl.text.trim();
//                                 _state = stateSel;
//                                 _city = citySel;
//                                 _address = addrCtrl.text.trim();
//                                 _pincode = pinCtrl.text.trim();
//                               });
//                               Navigator.pop(ctx);
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: scheme.primary,
//                               foregroundColor: scheme.onPrimary,
//                               padding: const EdgeInsets.symmetric(vertical: 14),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                             ),
//                             child: const Text(
//                               'SUBMIT',
//                               style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 letterSpacing: 1,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   // ─────────────────────────────────────────────
//   // SHARED HELPERS
//   // ─────────────────────────────────────────────
//
//   Widget _emptyState() => Padding(
//     padding: const EdgeInsets.only(top: 60),
//     child: Center(
//       child: Image.asset(
//         AppAssets.noDataFound,
//         width: 260,
//         fit: BoxFit.contain,
//       ),
//     ),
//   );
//
//   Widget _card({required Widget child}) => Container(
//     margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//     padding: const EdgeInsets.all(16),
//     decoration: BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(12),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black.withOpacity(0.06),
//           blurRadius: 6,
//           offset: const Offset(0, 2),
//         ),
//       ],
//     ),
//     child: child,
//   );
//
//   Widget _infoRow(String assetPath, String text, bool isPlaceholder) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 11),
//       child: Row(
//         children: [
//           Image.asset(
//             assetPath,
//             width: 20,
//             height: 20,
//             color: Colors.grey[500],
//             errorBuilder: (_, __, ___) =>
//                 Icon(Icons.info_outline, size: 20, color: Colors.grey[400]),
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Text(
//               text,
//               style: TextStyle(
//                 fontSize: 14,
//                 color: isPlaceholder ? Colors.grey[400] : Colors.black87,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _div() =>
//       Divider(height: 1, thickness: 0.5, indent: 36, color: Colors.grey[200]);
//
//   Widget _sectionTitle(String t) => Text(
//     t,
//     style: const TextStyle(
//       fontSize: 15,
//       fontWeight: FontWeight.bold,
//       color: Colors.black87,
//     ),
//   );
//
//   Widget _dashedBox({required Widget child}) => Container(
//     width: double.infinity,
//     padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
//     decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
//     child: CustomPaint(
//       painter: _DashedBorderPainter(),
//       child: Padding(padding: const EdgeInsets.all(12), child: child),
//     ),
//   );
// }
//
// // ─────────────────────────────────────────────
// // CUSTOM PAINTERS
// // ─────────────────────────────────────────────
//
// /// Draws a circular progress arc starting from the top (-π/2).
// /// progress = 0.0 → 1.0 (1.0 = full circle = 100%)
// class _ProgressRingPainter extends CustomPainter {
//   final double progress;
//   final Color color;
//   final double strokeWidth;
//   const _ProgressRingPainter({
//     required this.progress,
//     required this.color,
//     required this.strokeWidth,
//   });
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final rect = Rect.fromLTWH(
//       strokeWidth / 2,
//       strokeWidth / 2,
//       size.width - strokeWidth,
//       size.height - strokeWidth,
//     );
//     canvas.drawArc(
//       rect,
//       -3.14159 / 2, // start at top
//       2 * 3.14159 * progress, // sweep clockwise
//       false,
//       Paint()
//         ..color = color
//         ..strokeWidth = strokeWidth
//         ..style = PaintingStyle.stroke
//         ..strokeCap = StrokeCap.round,
//     );
//   }
//
//   @override
//   bool shouldRepaint(_ProgressRingPainter old) =>
//       old.progress != progress || old.color != color;
// }
//
// class _CircuitPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = const Color(0xFF9B59B6).withOpacity(0.75)
//       ..strokeWidth = 1.3
//       ..style = PaintingStyle.stroke
//       ..strokeCap = StrokeCap.round;
//     final dotPaint = Paint()
//       ..color = const Color(0xFF9B59B6).withOpacity(0.85)
//       ..style = PaintingStyle.fill;
//     double y1 = size.height * 0.30;
//     canvas.drawLine(
//       Offset(size.width * 0.05, y1),
//       Offset(size.width * 0.35, y1),
//       paint,
//     );
//     canvas.drawLine(
//       Offset(size.width * 0.35, y1),
//       Offset(size.width * 0.48, y1 + 14),
//       paint,
//     );
//     canvas.drawLine(
//       Offset(size.width * 0.48, y1 + 14),
//       Offset(size.width * 0.65, y1 + 14),
//       paint,
//     );
//     canvas.drawLine(
//       Offset(size.width * 0.65, y1 + 14),
//       Offset(size.width * 0.78, y1),
//       paint,
//     );
//     canvas.drawLine(
//       Offset(size.width * 0.78, y1),
//       Offset(size.width, y1),
//       paint,
//     );
//     canvas.drawCircle(Offset(size.width * 0.05, y1), 3.5, dotPaint);
//     canvas.drawCircle(Offset(size.width * 0.35, y1), 3, dotPaint);
//     canvas.drawCircle(Offset(size.width * 0.56, y1 + 14), 3, dotPaint);
//     canvas.drawCircle(Offset(size.width * 0.78, y1), 3, dotPaint);
//     double y2 = size.height * 0.65;
//     canvas.drawLine(
//       Offset(size.width * 0.10, y2),
//       Offset(size.width * 0.28, y2),
//       paint,
//     );
//     canvas.drawLine(
//       Offset(size.width * 0.28, y2),
//       Offset(size.width * 0.42, y2 - 12),
//       paint,
//     );
//     canvas.drawLine(
//       Offset(size.width * 0.42, y2 - 12),
//       Offset(size.width * 0.60, y2 - 12),
//       paint,
//     );
//     canvas.drawLine(
//       Offset(size.width * 0.60, y2 - 12),
//       Offset(size.width * 0.72, y2),
//       paint,
//     );
//     canvas.drawLine(
//       Offset(size.width * 0.72, y2),
//       Offset(size.width, y2),
//       paint,
//     );
//     canvas.drawCircle(Offset(size.width * 0.10, y2), 3.5, dotPaint);
//     canvas.drawCircle(Offset(size.width * 0.28, y2), 3, dotPaint);
//     canvas.drawCircle(Offset(size.width * 0.51, y2 - 12), 3, dotPaint);
//     canvas.drawCircle(Offset(size.width * 0.72, y2), 3, dotPaint);
//     canvas.drawLine(
//       Offset(size.width * 0.56, y1 + 14),
//       Offset(size.width * 0.56, y2 - 12),
//       paint,
//     );
//   }
//
//   @override
//   bool shouldRepaint(covariant CustomPainter _) => false;
// }
//
// class _DashedBorderPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = Colors.grey[350]!
//       ..strokeWidth = 1.4
//       ..style = PaintingStyle.stroke;
//     const double dashW = 6, gapW = 4;
//     final path = Path()
//       ..addRRect(
//         RRect.fromRectAndRadius(
//           Rect.fromLTWH(0, 0, size.width, size.height),
//           const Radius.circular(8),
//         ),
//       );
//     for (final m in path.computeMetrics()) {
//       double d = 0;
//       bool draw = true;
//       while (d < m.length) {
//         final l = draw ? dashW : gapW;
//         if (draw) canvas.drawPath(m.extractPath(d, d + l), paint);
//         d += l;
//         draw = !draw;
//       }
//     }
//   }
//
//   @override
//   bool shouldRepaint(covariant CustomPainter _) => false;
// }


// lib/features/profile/presentation/screens/profile.dart

// lib/features/profile/presentation/screens/profile.dart
//
// Updated to match Kotlin ProfileFragment + PersonalInfoFragment exactly.
// Changes vs previous version:
//   1. Progress ring color: red ≤40%, yellow ≤70%, green >70%  (matches Kotlin updateProgressColor)
//   2. Avatar tappable → full-screen zoom dialog                (matches Kotlin ZoomImageUtils)
//   3. about_me shown for Mentor role                           (matches Kotlin bindProfileData)
//   4. aadhar_image shown in personal info tab (PDF or image)   (matches Kotlin handleAadharImage)
//   5. mentor_document shown for Mentor role                    (matches Kotlin bindProfileData mentor doc block)
//   6. mentor_skill used for Mentor, skill for others           (matches Kotlin etSkill.setText logic)
//   7. categories chips shown (job category)                    (matches Kotlin setChips cGJobCat)
//   8. mentor_main_categories chips shown for Mentor            (matches Kotlin setChips cGMentorCat)
//   9. Edit profile sheet has role-specific name hint           (matches Kotlin showEditDialog roleId hints)
//  10. Mentor fields (mentor_experience, mentor_education)      (matches Kotlin bindProfileData firstNonEmpty)

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:upxgen/core/constants/assets.dart';
import 'package:upxgen/core/local/app_prefs.dart';
import 'package:upxgen/core/theme/app_theme.dart';
import 'package:upxgen/features/profile/profile_details/data/model/profile_response.dart';
import 'package:upxgen/features/profile/profile_details/data/repository/profile_repository.dart';
import 'package:upxgen/features/profile/profile_details/presentation/controller/profile_controller.dart';
import 'package:upxgen/widgets/AppShell/appshell.dart';

// ─────────────────────────────────────────────
// ROLE CONSTANTS  (mirror Kotlin AppRole strings)
// ─────────────────────────────────────────────

abstract class _AppRole {
  static const String employer = 'hire top talent';
  static const String mentor   = 'mentor';
}

// ─────────────────────────────────────────────
// PROFILE SCREEN
// ─────────────────────────────────────────────

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen>
    with SingleTickerProviderStateMixin {

  late final TabController _tabController =
  TabController(length: 4, vsync: this);

  File? _avatarFile;

  String get _appRole => AppPrefs.instance.appRole.trim().toLowerCase();
  bool get _isEmployer => _appRole == _AppRole.employer;
  bool get _isMentor   => _appRole == _AppRole.mentor;
  bool get _isIntern   => !_isEmployer && !_isMentor;

  @override
  void initState() {
    super.initState();
    _tabController.addListener(() => setState(() {}));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchProfile();
      _fetchTabData();          // ← ADD
    });
  }

  void _fetchTabData() {
    final userId = AppPrefs.instance.userId;
    if (userId.isEmpty) return;
    ref.read(myPostControllerProvider.notifier).fetchMyPosts(userId: userId);
    ref.read(savePostControllerProvider.notifier).fetchSavedPosts(userId: userId);
    // Connections use AES encryption — key may be invalid on cold start, skip silently
    try {
      final key = AppPrefs.instance.encryptionKey;
      final iv  = AppPrefs.instance.encryptionIv;
      if (key.isNotEmpty && iv.isNotEmpty) {
        ref.read(myConnectionsControllerProvider.notifier).fetchConnections(userId: userId);
      }
    } catch (_) {}
  }

  void _fetchProfile() {
    final userId = AppPrefs.instance.userId;
    if (userId.isNotEmpty) {
      ref.read(profileControllerProvider.notifier).fetchProfile(userId: userId);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // ── Image picker ──────────────────────────────────────────────────────────
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Image.asset(AppAssets.camera, width: 24, height: 24),
              title: const Text('Camera'),
              onTap: () async {
                Navigator.pop(context);
                final f = await picker.pickImage(source: ImageSource.camera);
                if (f != null) setState(() => _avatarFile = File(f.path));
              },
            ),
            ListTile(
              leading: Image.asset(AppAssets.gallery, width: 24, height: 24),
              title: const Text('Gallery'),
              onTap: () async {
                Navigator.pop(context);
                final f = await picker.pickImage(source: ImageSource.gallery);
                if (f != null) setState(() => _avatarFile = File(f.path));
              },
            ),
          ],
        ),
      ),
    );
  }

  // ── Avatar zoom dialog — matches Kotlin ZoomImageUtils.showZoomableImage ──
  void _showZoomableImage(BuildContext context, String url) {
    if (url.isEmpty) return;
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.black,
        insetPadding: EdgeInsets.zero,
        child: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: InteractiveViewer(
            child: Image.network(url, fit: BoxFit.contain),
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // BUILD
  // ─────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(profileControllerProvider);

    // Keep tab providers alive so fetched data isn't lost on tab switch
    ref.watch(myPostControllerProvider);
    ref.watch(savePostControllerProvider);
    ref.watch(myConnectionsControllerProvider);

    if (profileState is AsyncData && profileState.value == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return profileState.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, st) {
        debugPrint('ProfileScreen error: $e\n$st');
        return Scaffold(
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                const SizedBox(height: 12),
                const Text('Failed to load profile',
                    style: TextStyle(fontSize: 16)),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(e.toString(),
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                      textAlign: TextAlign.center),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                    onPressed: _fetchProfile, child: const Text('Retry')),
              ],
            ),
          ),
        );
      },
      data: (profileResponse) {
        final profile = profileResponse?.data.firstOrNull;
        return _buildScreen(context, profile);
      },
    );
  }

  Widget _buildScreen(BuildContext context, ProfileData? profile) {
    return ColoredBox(
      color: const Color(0xFFF2F2F2),
      child: Column(
        children: [
          _buildAppBar(context),
          _buildBannerAndAvatar(context, profile),
          _buildProfileInfo(context, profile),
          _buildTabBar(context),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  _buildTabContent(context, profile),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── APP BAR ────────────────────────────────────────────────────────────────
  Widget _buildAppBar(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      color: scheme.primary,
      child: SafeArea(
        bottom: false,
        child: Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              GestureDetector(
                onTap: AppShell.openDrawer,
                child: Icon(Icons.menu, color: scheme.onPrimary, size: 26),
              ),
              const SizedBox(width: 20),
              Text(
                'Profile',
                style: context.textTheme.titleLarge
                    ?.copyWith(color: scheme.onPrimary),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── BANNER + AVATAR ────────────────────────────────────────────────────────
  Widget _buildBannerAndAvatar(BuildContext context, ProfileData? profile) {
    const double bannerH    = 110;
    const double avatarSize = 75;
    const double ringExtra  = 6;
    const double ringSize   = avatarSize + ringExtra * 2;
    const double badgeH     = 24;
    const double totalH     = bannerH + avatarSize / 2 + ringExtra + badgeH + 2;

    final pct = int.tryParse(profile?.completion_percentage ?? '') ?? 0;

    // Kotlin updateProgressColor: ≤40 red, ≤70 yellow, else green
    final Color ringColor;
    if (pct <= 40) {
      ringColor = Colors.red;
    } else if (pct <= 70) {
      ringColor = Colors.yellow;
    } else {
      ringColor = Colors.green;
    }

    final apiImage   = profile?.profile_image ?? '';
    final prefsImage = AppPrefs.instance.userProfile;
    final networkUrl = apiImage.isNotEmpty
        ? apiImage
        : (prefsImage.isNotEmpty ? prefsImage : null);

    return SizedBox(
      width: double.infinity,
      height: totalH,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: bannerH, left: 0, right: 0, bottom: 0,
            child: Container(color: Colors.white),
          ),
          Positioned(
            top: 0, left: 0, right: 0, height: bannerH,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  AppAssets.profileBanner,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(color: Colors.grey[300]),
                ),
                Positioned(
                  left: 0, top: 0, bottom: 0, width: 100,
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF7B2FBE), Colors.transparent],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 0, bottom: 0, width: 220, height: 90,
                  child: CustomPaint(painter: _CircuitPainter()),
                ),
              ],
            ),
          ),
          Positioned(
            top: bannerH - avatarSize / 2 - ringExtra,
            left: 16,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: ringSize,
                  height: ringSize,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Grey track
                      CustomPaint(
                        size: Size(ringSize, ringSize),
                        painter: _ProgressRingPainter(
                            progress: 1.0,
                            color: Colors.grey[300]!,
                            strokeWidth: 4),
                      ),
                      // Colored arc — matches Kotlin updateProgressColor
                      CustomPaint(
                        size: Size(ringSize, ringSize),
                        painter: _ProgressRingPainter(
                            progress: pct / 100.0,
                            color: ringColor,
                            strokeWidth: 4),
                      ),
                      // Avatar — tappable to zoom, matches Kotlin imgProfiles.setOnClickListener
                      GestureDetector(
                        onTap: () {
                          if (networkUrl != null && networkUrl.isNotEmpty) {
                            _showZoomableImage(context, networkUrl);
                          }
                        },
                        child: _avatarCircle(
                          radius: avatarSize / 2,
                          localFile: _avatarFile,
                          networkUrl: networkUrl,
                          placeholderSize: avatarSize * 0.65,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          blurRadius: 6,
                          offset: const Offset(0, 2))
                    ],
                  ),
                  child: Text(
                    '$pct%',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: Colors.black87),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── PROFILE INFO ──────────────────────────────────────────────────────────
  Widget _buildProfileInfo(BuildContext context, ProfileData? profile) {
    final scheme = context.colorScheme;

    final name = (profile?.name.isNotEmpty == true)
        ? profile!.name
        : (AppPrefs.instance.userName.isNotEmpty
        ? AppPrefs.instance.userName
        : 'User');

    // Kotlin: if (roleId == "2") companyName else designation
    // roleId "2" = employer/giver, "3" = intern/seeker, "4" = mentor
    final roleId = profile?.role_id ?? AppPrefs.instance.roleId;
    final String subtitle;
    if (roleId == '2' || _isEmployer) {
      subtitle = profile?.company_name.isNotEmpty == true
          ? profile!.company_name
          : (profile?.designation ?? '');
    } else {
      // Kotlin bindProfile: tvCompDesignationName.text = designation for non-employer
      subtitle = profile?.designation.isNotEmpty == true
          ? profile!.designation
          : (profile?.main_category_name.isNotEmpty == true
          ? profile!.main_category_name
          : AppPrefs.instance.designationName);
    }

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(top: 4, left: 16, right: 12, bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87)),
                const SizedBox(height: 3),
                Text(subtitle,
                    style: const TextStyle(
                        fontSize: 14, color: Colors.black54)),
              ],
            ),
          ),
          // Edit button — matches Kotlin llEdit.setOnClickListener → showEditDialog()
          GestureDetector(
            onTap: () => _showEditProfileSheet(context, profile),
            child: Column(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    border: Border.all(color: scheme.primary, width: 1.5),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(Icons.edit_outlined,
                      color: scheme.primary, size: 18),
                ),
                const SizedBox(height: 4),
                Text('Edit',
                    style: TextStyle(
                        color: scheme.primary,
                        fontSize: 12,
                        fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── TAB BAR — always 4 tabs, labels from Kotlin static text ──────────────
  Widget _buildTabBar(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      color: Colors.white,
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        labelColor: scheme.primary,
        unselectedLabelColor: Colors.black45,
        labelStyle:
        const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
        unselectedLabelStyle:
        const TextStyle(fontWeight: FontWeight.w400, fontSize: 13),
        indicatorColor: scheme.primary,
        indicatorWeight: 2.5,
        // Kotlin ProfileFragment setupViewPager: personal_info, post, save_post, connection
        tabs: const [
          Tab(text: 'PERSONAL INFO'),
          Tab(text: 'POST'),
          Tab(text: 'SAVE POST'),
          Tab(text: 'CONNECTIONS'),
        ],
      ),
    );
  }

  // ── TAB CONTENT ───────────────────────────────────────────────────────────
  Widget _buildTabContent(BuildContext context, ProfileData? profile) {
    switch (_tabController.index) {
      case 0:  return _buildPersonalInfoTab(context, profile);
      case 1:  return _buildPostTab(context);          // ← was _emptyState
      case 2:  return _buildSavePostTab(context);      // ← was _emptyState
      case 3:  return _buildConnectionsTab(context);
      default: return _emptyState();
    }
  }

  // ─────────────────────────────────────────────
  // TAB 0 — PERSONAL INFO
  // Matches Kotlin PersonalInfoFragment.bindProfileData()
  // Role visibility matches Kotlin handleRoleUI()
  // ─────────────────────────────────────────────
  Widget _buildPersonalInfoTab(BuildContext context, ProfileData? profile) {
    final scheme = context.colorScheme;
    final roleId = profile?.role_id ?? AppPrefs.instance.roleId;
    final isEmployer = roleId == '2' || _isEmployer;
    final isMentor   = roleId == '4' || _isMentor;
    final isIntern   = !isEmployer && !isMentor;

    // Common fields
    final email      = profile?.email           ?? '';
    final phone      = profile?.mobile_no       ?? AppPrefs.instance.mobileNo;
    final gender     = profile?.gender          ?? '';
    final stateName  = profile?.state_name      ?? '';
    final distName   = profile?.district_name   ?? '';
    final address    = profile?.address         ?? '';
    final pincode    = profile?.pincode         ?? '';

    // Kotlin firstNonEmpty(mentor_skill, skill) — Mentor uses mentor_skill first
    final skill = isMentor
        ? _firstNonEmpty(profile?.mentor_skill, profile?.skill)
        : (profile?.skill ?? '');

    // Kotlin firstNonEmpty(mentor_experience, work_experience)
    final experience = isMentor
        ? _firstNonEmpty(profile?.mentor_experience, profile?.work_experience)
        : (profile?.work_experience ?? '');

    // Kotlin firstNonEmpty(mentor_education, education)
    final education = isMentor
        ? _firstNonEmpty(profile?.mentor_education, profile?.education)
        : (profile?.education ?? '');

    // Intern / Mentor only
    final university = profile?.university_name ?? '';
    final college    = profile?.college_name    ?? '';
    final passYear   = profile?.current_year    ?? '';
    final empCompany = profile?.emp_company_name ?? '';
    final aboutMe    = profile?.about_me         ?? '';  // Kotlin tvAbout.text

    // Sub-categories as specialization chips (Kotlin setChips cGSubCat)
    final subCatChips = (profile?.sub_categories ?? [])
        .map((s) => s.name)
        .where((s) => s.isNotEmpty)
        .toList();

    // Job category chips (Kotlin setChips cGJobCat)
    final catChips = (profile?.categories ?? [])
        .map((c) => c.name)
        .where((s) => s.isNotEmpty)
        .toList();

    // Mentor main categories chips (Kotlin setChips cGMentorCat)
    final mentorCatChips = (profile?.mentor_main_categories ?? [])
        .map((c) => c.name)
        .where((s) => s.isNotEmpty)
        .toList();

    // Employer only
    final companyName = profile?.company_name        ?? '';
    final companyDesc = profile?.company_description ?? '';
    final cinNo       = profile?.cin_no              ?? '';
    final designation = profile?.designation         ?? AppPrefs.instance.designationName;

    // Aadhar / resume
    final aadharImg = profile?.aadhar_image ?? '';
    // Mentor document stored in mentor_experience field by API or separate field
    // Kotlin uses data.mentor_document — map to resume field if available
    final mentorDoc = profile?.resume ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Edit link top-right
        Padding(
          padding: const EdgeInsets.only(right: 12, top: 8, bottom: 4),
          child: Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () => _showEditDetailsSheet(context, profile),
              child: Text(
                'Edit',
                style: TextStyle(
                    color: scheme.primary,
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),

        // ── Contact card — shown to ALL roles ─────────────────────────────
        _card(
          child: Column(
            children: [
              if (email.isNotEmpty)     ...[_infoRow(AppAssets.baselinePerson24, email),     _div()],
              if (phone.isNotEmpty)     ...[_infoRow(AppAssets.baselineCall20, phone),        _div()],
              if (gender.isNotEmpty)    ...[_infoRow(AppAssets.baselinePerson241, gender),    _div()],
              if (stateName.isNotEmpty) ...[_infoRow(AppAssets.baselineLocationOn24, stateName), _div()],
              if (distName.isNotEmpty)  ...[_infoRow(AppAssets.pin, distName),               _div()],
              if (address.isNotEmpty)   ...[_infoRow(AppAssets.user, address),               _div()],
              if (pincode.isNotEmpty)    _infoRow(AppAssets.zipCode, pincode),

              // ── EMPLOYER fields ────────────────────────────────────────
              if (isEmployer) ...[
                if (companyName.isNotEmpty) ...[_div(), _infoRow(AppAssets.user, companyName)],
                if (designation.isNotEmpty) ...[_div(), _infoRow(AppAssets.baselineWork24, designation)],
                if (cinNo.isNotEmpty)       ...[_div(), _infoRow(AppAssets.user, 'CIN: $cinNo')],
              ],

              // ── INTERN / MENTOR education + work fields ────────────────
              if (!isEmployer) ...[
                if (university.isNotEmpty) ...[_div(), _infoRow(AppAssets.university, university)],
                if (college.isNotEmpty)    ...[_div(), _infoRow(AppAssets.college, college)],
                if (passYear.isNotEmpty)   ...[_div(), _infoRow(AppAssets.degree, passYear)],
                if (experience.isNotEmpty) ...[_div(), _infoRow(AppAssets.baselineWork24, experience)],
                if (empCompany.isNotEmpty) ...[_div(), _infoRow(AppAssets.user, empCompany)],
              ],
            ],
          ),
        ),

        const SizedBox(height: 12),

        // ── About Me — MENTOR only (Kotlin tvAboutMe visible for role 4) ──
        if (isMentor && aboutMe.isNotEmpty)
          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionTitle('About Me'),
                const SizedBox(height: 8),
                Text(aboutMe,
                    style: TextStyle(fontSize: 14, color: Colors.grey[700])),
              ],
            ),
          ),

        if (isMentor && aboutMe.isNotEmpty) const SizedBox(height: 12),

        // ── Company description — EMPLOYER only ────────────────────────────
        if (isEmployer && companyDesc.isNotEmpty)
          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionTitle('About Company'),
                const SizedBox(height: 8),
                Text(companyDesc,
                    style: TextStyle(fontSize: 14, color: Colors.grey[700])),
              ],
            ),
          ),

        if (isEmployer && companyDesc.isNotEmpty) const SizedBox(height: 12),

        // ── Skill / Qualification / Specialization — INTERN & MENTOR only ──
        // Matches Kotlin: llSkill visible for role 3 & 4
        if (!isEmployer && (skill.isNotEmpty || education.isNotEmpty || subCatChips.isNotEmpty || catChips.isNotEmpty))
          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (skill.isNotEmpty) ...[
                  _sectionTitle('Skill'),
                  const SizedBox(height: 10),
                  _dashedBox(
                    child: Row(
                      children: [
                        Container(
                          width: 38, height: 38,
                          decoration: BoxDecoration(
                              color: Colors.grey[100], shape: BoxShape.circle),
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Image.asset(AppAssets.skill,
                                color: Colors.grey),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(skill,
                              style: TextStyle(
                                  fontSize: 14, color: Colors.grey[600])),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                if (education.isNotEmpty) ...[
                  _sectionTitle('Qualification'),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey[200]!),
                    ),
                    child: Row(
                      children: [
                        Image.asset(AppAssets.degree,
                            width: 20, height: 20, color: Colors.grey[500]),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(education,
                              style: TextStyle(
                                  fontSize: 14, color: Colors.grey[700])),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                // Sub-category chips (Kotlin cGSubCat setChips)
                if (subCatChips.isNotEmpty) ...[
                  _sectionTitle('Specialization'),
                  const SizedBox(height: 8),
                  _chipsWrap(subCatChips),
                  const SizedBox(height: 16),
                ],
                // Job category chips (Kotlin cGJobCat setChips)
                if (catChips.isNotEmpty) ...[
                  _sectionTitle('Job Category'),
                  const SizedBox(height: 8),
                  _chipsWrap(catChips),
                ],
              ],
            ),
          ),

        if (!isEmployer) const SizedBox(height: 12),

        // ── Mentor main categories — MENTOR only (Kotlin cGMentorCat) ──────
        if (isMentor && mentorCatChips.isNotEmpty)
          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionTitle('Main Categories'),
                const SizedBox(height: 8),
                _chipsWrap(mentorCatChips),
              ],
            ),
          ),

        if (isMentor && mentorCatChips.isNotEmpty) const SizedBox(height: 12),

        // ── Aadhar image — INTERN/SEEKER only (Kotlin rlaadhar visible for role 3)
        // Matches Kotlin handleAadharImage: pdf → show filename, image → show Glide
        if (isIntern && aadharImg.isNotEmpty)
          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionTitle('Uploaded Resume / Aadhar'),
                const SizedBox(height: 12),
                _dashedBox(
                  child: _aadharWidget(context, aadharImg),
                ),
              ],
            ),
          ),

        if (isIntern && aadharImg.isNotEmpty) const SizedBox(height: 12),

        // ── Mentor document — MENTOR only (Kotlin llMentorDocument)
        if (isMentor && mentorDoc.isNotEmpty)
          _card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionTitle('Documents'),
                const SizedBox(height: 12),
                _dashedBox(
                  child: _documentWidget(context, mentorDoc),
                ),
              ],
            ),
          ),
      ],
    );
  }

  // ─── TAB 1 — MY POSTS ────────────────────────────────────────────────────────
  Widget _buildPostTab(BuildContext context) {
    final state = ref.watch(myPostControllerProvider);
    return state.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(40),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => _emptyState('Failed to load posts'),
      data: (resp) {
        final posts = resp?.data ?? [];
        if (posts.isEmpty) return _emptyState('No posts yet');
        return Column(
          children: posts.map((p) => _postCard(context, p)).toList(),
        );
      },
    );
  }

// ─── TAB 2 — SAVE POSTS ──────────────────────────────────────────────────────
  Widget _buildSavePostTab(BuildContext context) {
    final state = ref.watch(savePostControllerProvider);
    return state.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(40),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => _emptyState('Failed to load saved posts'),
      data: (resp) {
        final posts = resp?.data ?? [];
        if (posts.isEmpty) return _emptyState('No saved posts');
        return Column(
          children: posts.map((p) => _postCard(context, p)).toList(),
        );
      },
    );
  }

// ─── TAB 3 — CONNECTIONS (replace existing _buildConnectionsTab entirely) ────
  Widget _buildConnectionsTab(BuildContext context) {
    final scheme = context.colorScheme;
    final state  = ref.watch(myConnectionsControllerProvider);
    return state.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(40),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => _emptyState('Failed to load connections'),
      data: (resp) {
        final connections = resp?.data ?? [];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: Row(
                children: [
                  Text('Followers ',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: scheme.primary)),
                  Text('${connections.length}',      // ← live count, not hardcoded 0
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87)),
                ],
              ),
            ),
            if (connections.isEmpty)
              _emptyState('No connections yet')
            else
              ...connections.map((c) => _connectionCard(context, c)),
          ],
        );
      },
    );
  }

// ─── POST CARD ────────────────────────────────────────────────────────────────
  Widget _postCard(BuildContext context, StoryPostData post) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: post.profile_image.isNotEmpty
                    ? NetworkImage(post.profile_image)
                    : null,
                child: post.profile_image.isEmpty
                    ? const Icon(Icons.person, size: 20)
                    : null,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(post.user_name,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14)),
                    Text(post.created_at,
                        style: TextStyle(
                            fontSize: 11, color: Colors.grey[500])),
                  ],
                ),
              ),
            ],
          ),
          if (post.post_description.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(post.post_description,
                style: const TextStyle(fontSize: 14, color: Colors.black87)),
          ],
          if (post.post_image.isNotEmpty) ...[
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(post.post_image,
                  width: double.infinity,
                  height: 180,
                  fit: BoxFit.cover),
            ),
          ],
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.thumb_up_outlined, size: 16, color: Colors.grey[500]),
              const SizedBox(width: 4),
              Text(post.like_count,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600])),
              const SizedBox(width: 16),
              Icon(Icons.comment_outlined, size: 16, color: Colors.grey[500]),
              const SizedBox(width: 4),
              Text(post.comment_count,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600])),
            ],
          ),
        ],
      ),
    );
  }

// ─── CONNECTION CARD ──────────────────────────────────────────────────────────
// NOTE: API returns AES-encrypted field values (same pattern as Kotlin adapter).
// Decrypt with AESUtil.decrypt if needed, or display raw until decryption is wired.
  Widget _connectionCard(BuildContext context, NetworkData c) {
    final name        = c.connected_user_name        ?? '';
    final designation = c.connected_user_designation ?? '';
    final company     = c.connected_user_company_name ?? '';
    final image       = c.profile_image              ?? '';

    return _card(
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundImage: image.isNotEmpty ? NetworkImage(image) : null,
            child: image.isEmpty
                ? const Icon(Icons.person, size: 24)
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14)),
                if (designation.isNotEmpty)
                  Text(designation,
                      style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                if (company.isNotEmpty)
                  Text(company,
                      style: TextStyle(fontSize: 12, color: Colors.grey[500])),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Aadhar/document display — Kotlin handleAadharImage ───────────────────
  Widget _aadharWidget(BuildContext context, String url) {
    final isPdf = url.toLowerCase().endsWith('.pdf');
    if (isPdf) {
      final fileName = url.split('/').last;
      return Row(
        children: [
          // PDF icon block
          SizedBox(
            width: 48, height: 58,
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF3F3),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: Colors.red[200]!, width: 0.5),
                  ),
                ),
                const Positioned(
                  top: 6, left: 0, right: 0,
                  child: Icon(Icons.picture_as_pdf, color: Colors.red, size: 26),
                ),
                Positioned(
                  bottom: 0, left: 0, right: 0,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(4),
                          bottomRight: Radius.circular(4)),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: const Text('PDF',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(fileName,
                style: const TextStyle(fontSize: 14, color: Colors.black54)),
          ),
        ],
      );
    } else {
      // Image — tappable to zoom (Kotlin ivAadharImage.setOnClickListener)
      return GestureDetector(
        onTap: () => _showZoomableImage(context, url),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(url,
              height: 160, width: double.infinity, fit: BoxFit.cover),
        ),
      );
    }
  }

  Widget _documentWidget(BuildContext context, String url) {
    final fileName = url.split('/').last;
    final isPdf  = url.toLowerCase().endsWith('.pdf');
    final isExcel = url.toLowerCase().endsWith('.xls') ||
        url.toLowerCase().endsWith('.xlsx');

    return Row(
      children: [
        Container(
          width: 48, height: 58,
          decoration: BoxDecoration(
            color: const Color(0xFFFFF3F3),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: Colors.red[200]!, width: 0.5),
          ),
          child: Icon(
            isExcel ? Icons.table_chart : Icons.picture_as_pdf,
            color: isExcel ? Colors.green : Colors.red,
            size: 28,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(fileName,
              style: const TextStyle(fontSize: 14, color: Colors.black54)),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────
  // TAB 3 — CONNECTIONS
  // ─────────────────────────────────────────────
  // Widget _buildConnectionsTab(BuildContext context) {
  //   final scheme = context.colorScheme;
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Padding(
  //         padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
  //         child: Row(
  //           children: [
  //             Text('Followers ',
  //                 style: TextStyle(
  //                     fontSize: 18,
  //                     fontWeight: FontWeight.bold,
  //                     color: scheme.primary)),
  //             const Text('0',
  //                 style: TextStyle(
  //                     fontSize: 18,
  //                     fontWeight: FontWeight.bold,
  //                     color: Colors.black87)),
  //           ],
  //         ),
  //       ),
  //       _emptyState('No connections yet'),
  //     ],
  //   );
  // }

  // ─────────────────────────────────────────────
  // EDIT PROFILE SHEET  (name + avatar)
  // Matches Kotlin showEditDialog() with role-specific hints
  // ─────────────────────────────────────────────
  void _showEditProfileSheet(BuildContext context, ProfileData? profile) {
    final scheme   = context.colorScheme;
    final nameCtrl = TextEditingController(
        text: profile?.name ?? AppPrefs.instance.userName);
    final compCtrl = TextEditingController(
        text: profile?.company_name ?? AppPrefs.instance.companyName);

    final roleId     = profile?.role_id ?? AppPrefs.instance.roleId;
    final isEmployer = roleId == '2' || _isEmployer;

    // Kotlin: roleId == "2" → "Enter Contact Person Name *", "3" → "Enter Full Name *"
    final nameHint = isEmployer
        ? 'Enter Contact Person Name *'
        : 'Enter Full Name *';
    final showCompanyField = isEmployer;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(
        padding:
        EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40, height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2)),
              ),
              const Text('Edit Profile',
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: _pickImage,
                child: Stack(
                  children: [
                    _avatarCircle(
                      radius: 45,
                      localFile: _avatarFile,
                      networkUrl: (profile?.profile_image.isNotEmpty == true
                          ? profile!.profile_image
                          : (AppPrefs.instance.userProfile.isNotEmpty
                          ? AppPrefs.instance.userProfile
                          : null)),
                      placeholderSize: 60,
                    ),
                    Positioned(
                      bottom: 2, right: 2,
                      child: Container(
                        width: 32, height: 32,
                        decoration: BoxDecoration(
                          color: scheme.primary,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: Icon(Icons.camera_alt,
                            color: scheme.onPrimary, size: 16),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Name field
              _sheetTextField(nameCtrl, nameHint,
                  prefix: Icon(Icons.person_outline, color: Colors.grey[500])),
              const SizedBox(height: 12),
              // Company name — Employer only (Kotlin etCompanyName.visibility)
              if (showCompanyField)
                _sheetTextField(compCtrl, 'Enter Company Name *',
                    prefix: Icon(Icons.business, color: Colors.grey[500])),
              const SizedBox(height: 12),
              // Cancel / Submit
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(ctx),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        side: BorderSide(color: scheme.primary),
                      ),
                      child: Text('Cancel',
                          style: TextStyle(color: scheme.primary)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        // Kotlin validation: name must not be empty + regex [A-Za-z\s]+
                        final name = nameCtrl.text.trim();
                        if (name.isEmpty) {
                          ScaffoldMessenger.of(ctx).showSnackBar(
                              SnackBar(content: Text(nameHint)));
                          return;
                        }
                        if (!RegExp(r'^[A-Za-z\s]+$').hasMatch(name)) {
                          ScaffoldMessenger.of(ctx).showSnackBar(const SnackBar(
                              content: Text('Please Enter A Valid Name')));
                          return;
                        }
                        Navigator.pop(ctx);
                        await ref
                            .read(editPersonalDetailsControllerProvider
                            .notifier)
                            .editPersonalDetails(
                          token: AppPrefs.instance.token,
                          name: name,
                          roleId: AppPrefs.instance.roleId,
                          designation: AppPrefs.instance.designationName,
                          companyName: showCompanyField
                              ? compCtrl.text.trim()
                              : AppPrefs.instance.companyName,
                          userId: AppPrefs.instance.userId,
                          profileImageFile: _avatarFile,
                        );
                        _fetchProfile();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: scheme.primary,
                        foregroundColor: scheme.onPrimary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('Submit'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────
  // EDIT DETAILS SHEET  (full personal info form)
  // ─────────────────────────────────────────────
  void _showEditDetailsSheet(BuildContext context, ProfileData? profile) {
    final scheme = context.colorScheme;

    final emailCtrl   = TextEditingController(text: profile?.email ?? '');
    final skillCtrl   = TextEditingController(text: profile?.skill ?? '');
    final companyCtrl = TextEditingController(text: profile?.emp_company_name ?? '');
    final uniCtrl     = TextEditingController(text: profile?.university_name ?? '');
    final collegeCtrl = TextEditingController(text: profile?.college_name ?? '');
    final addrCtrl    = TextEditingController(text: profile?.address ?? '');
    final pinCtrl     = TextEditingController(text: profile?.pincode ?? '');

    String genderId   = profile?.gender_id.toString()          ?? '0';
    String educId     = profile?.education_id.toString()        ?? '0';
    String yearId     = profile?.current_year_id.toString()     ?? '0';
    String expId      = profile?.work_experience_id.toString()  ?? '0';
    String stateId    = profile?.state_id.toString()            ?? '0';
    String districtId = profile?.district_id.toString()         ?? '0';
    String mainCatId  = profile?.main_category_id               ?? '';
    List<int> catIds  = (profile?.categories ?? []).map((c) => c.id).toList();

    String genderSel = profile?.gender          ?? '';
    String yearSel   = profile?.current_year    ?? '';
    String expSel    = profile?.work_experience ?? '';

    final genders     = ['Male', 'Female', 'Other'];
    final years       = ['1st Year', '2nd Year', '3rd Year', '4th Year', 'Pass Out'];
    final experiences = ['0-1 years', '1-3 years', '3-5 years', '5+ years'];

    final roleId     = profile?.role_id ?? AppPrefs.instance.roleId;
    final isEmployer = roleId == '2' || _isEmployer;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          Widget pad(Widget child) =>
              Padding(padding: const EdgeInsets.only(bottom: 12), child: child);

          Widget textInput(TextEditingController ctrl, String hint,
              {Widget? prefix}) =>
              pad(_sheetTextField(ctrl, hint, prefix: prefix));

          Widget dropDown(String val, List<String> items,
              ValueChanged<String?> onChanged) =>
              pad(Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 4),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey[300]!)),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: items.contains(val) ? val : null,
                    isExpanded: true,
                    hint: Text(val.isEmpty ? 'Select' : val),
                    items: items
                        .map((e) =>
                        DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: onChanged,
                  ),
                ),
              ));

          return DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.92,
            minChildSize: 0.5,
            maxChildSize: 0.97,
            builder: (_, scrollCtrl) => Padding(
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(ctx).viewInsets.bottom),
              child: Column(
                children: [
                  Container(
                    width: 40, height: 4,
                    margin: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2)),
                  ),
                  const Text('Edit Profile',
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView(
                      controller: scrollCtrl,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      children: [
                        textInput(emailCtrl, 'Email',
                            prefix: Icon(Icons.email_outlined,
                                color: Colors.grey[500])),
                        dropDown(genderSel, genders,
                                (v) => setSheet(() => genderSel = v!)),
                        textInput(addrCtrl, 'Address',
                            prefix: Icon(Icons.home_outlined,
                                color: Colors.grey[500])),
                        textInput(pinCtrl, 'Pincode',
                            prefix: Padding(
                                padding: const EdgeInsets.all(10),
                                child: Image.asset(AppAssets.zipCode,
                                    width: 20, height: 20,
                                    color: Colors.grey[500]))),

                        // Intern / Mentor only fields
                        if (!isEmployer) ...[
                          dropDown(yearSel, years,
                                  (v) => setSheet(() => yearSel = v!)),
                          dropDown(expSel, experiences,
                                  (v) => setSheet(() => expSel = v!)),
                          textInput(skillCtrl, 'Skill',
                              prefix: Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Image.asset(AppAssets.skill,
                                      width: 20, height: 20,
                                      color: Colors.grey[500]))),
                          textInput(uniCtrl, 'University',
                              prefix: Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Image.asset(AppAssets.university,
                                      width: 20, height: 20,
                                      color: Colors.grey[500]))),
                          textInput(collegeCtrl, 'College',
                              prefix: Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Image.asset(AppAssets.college,
                                      width: 20, height: 20,
                                      color: Colors.grey[500]))),
                          textInput(companyCtrl, 'Company',
                              prefix: Icon(Icons.home_outlined,
                                  color: Colors.grey[500])),
                        ],

                        const SizedBox(height: 8),

                        SafeArea(
                          top: false,
                          child: Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () => Navigator.pop(ctx),
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 14),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(10)),
                                    side: BorderSide(color: scheme.primary),
                                  ),
                                  child: Text('Cancel',
                                      style: TextStyle(
                                          color: scheme.primary)),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () async {
                                    Navigator.pop(ctx);
                                    await ref
                                        .read(editProfileControllerProvider
                                        .notifier)
                                        .editProfile(
                                      userId: AppPrefs.instance.userId,
                                      mobileNo: profile?.mobile_no ??
                                          AppPrefs.instance.mobileNo,
                                      email: emailCtrl.text.trim(),
                                      address: addrCtrl.text.trim(),
                                      pincode: pinCtrl.text.trim(),
                                      skill: skillCtrl.text.trim(),
                                      companyDescription: '',
                                      cinNo: profile?.cin_no ?? '',
                                      stateValue: stateId,
                                      districtValue: districtId,
                                      genderId: genderId,
                                      educationId: educId,
                                      currentYearId: yearId,
                                      workExperienceId: expId,
                                      empCompanyName:
                                      companyCtrl.text.trim(),
                                      universityName:
                                      uniCtrl.text.trim(),
                                      collegeName:
                                      collegeCtrl.text.trim(),
                                      mainCategoryId: mainCatId,
                                      categoryIds: catIds,
                                      role: AppPrefs.instance.appRole,
                                    );
                                    _fetchProfile();
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: scheme.primary,
                                    foregroundColor: scheme.onPrimary,
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 14),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(10)),
                                  ),
                                  child: const Text('Submit'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ─────────────────────────────────────────────
  // HELPERS
  // ─────────────────────────────────────────────

  /// Kotlin firstNonEmpty helper
  String _firstNonEmpty(String? a, String? b) {
    if (a != null && a.isNotEmpty) return a;
    if (b != null && b.isNotEmpty) return b;
    return '';
  }

  Widget _sheetTextField(
      TextEditingController ctrl, String hint, {Widget? prefix}) =>
      Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!)),
        child: TextField(
          controller: ctrl,
          decoration: InputDecoration(
            prefixIcon: prefix,
            hintText: hint,
            border: InputBorder.none,
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          ),
        ),
      );

  Widget _chipsWrap(List<String> items) => Wrap(
    spacing: 8, runSpacing: 8,
    children: items.map((s) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(s,
          style: const TextStyle(fontSize: 13, color: Colors.black87)),
    )).toList(),
  );

  Widget _avatarCircle({
    required double radius,
    required File? localFile,
    required String? networkUrl,
    required double placeholderSize,
  }) {
    final diameter = radius * 2;
    Widget content;

    if (localFile != null) {
      content = Image.file(localFile,
          width: diameter, height: diameter, fit: BoxFit.cover);
    } else if (networkUrl != null && networkUrl.isNotEmpty) {
      content = Image.network(
        networkUrl,
        width: diameter,
        height: diameter,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) =>
            _avatarPlaceholder(diameter, placeholderSize),
        loadingBuilder: (_, child, progress) => progress == null
            ? child
            : SizedBox(
          width: diameter,
          height: diameter,
          child: const Center(
              child: CircularProgressIndicator(strokeWidth: 2)),
        ),
      );
    } else {
      content = _avatarPlaceholder(diameter, placeholderSize);
    }

    return ClipOval(
      child: Container(
        width: diameter,
        height: diameter,
        color: Colors.grey[200],
        child: content,
      ),
    );
  }

  Widget _avatarPlaceholder(double diameter, double iconSize) => SizedBox(
    width: diameter,
    height: diameter,
    child: Center(
      child: Image.asset(AppAssets.worker,
          width: iconSize, height: iconSize),
    ),
  );

  Widget _emptyState([String msg = '']) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 60),
    child: Center(
      child: Text(
        msg.isEmpty ? 'Coming soon' : msg,
        style: TextStyle(color: Colors.grey[500], fontSize: 15),
      ),
    ),
  );

  Widget _card({required Widget child}) => Container(
    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2))
      ],
    ),
    child: child,
  );

  Widget _infoRow(String assetPath, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Row(
      children: [
        Image.asset(assetPath,
            width: 20, height: 20, color: Colors.grey[500],
            errorBuilder: (_, __, ___) =>
                Icon(Icons.info_outline, size: 20, color: Colors.grey[400])),
        const SizedBox(width: 14),
        Expanded(
          child: Text(value,
              style: const TextStyle(
                  fontSize: 14, color: Colors.black87)),
        ),
      ],
    ),
  );

  Widget _div() => Divider(height: 1, color: Colors.grey[200]);

  Widget _sectionTitle(String t) => Text(
    t,
    style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.bold,
        color: Colors.black87),
  );

  Widget _dashedBox({required Widget child}) => CustomPaint(
    painter: _DashedBorderPainter(),
    child: Container(padding: const EdgeInsets.all(14), child: child),
  );
}

// ─────────────────────────────────────────────
// CUSTOM PAINTERS
// ─────────────────────────────────────────────

class _ProgressRingPainter extends CustomPainter {
  final double progress;
  final Color color;
  final double strokeWidth;
  const _ProgressRingPainter(
      {required this.progress,
        required this.color,
        required this.strokeWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromLTWH(strokeWidth / 2, strokeWidth / 2,
          size.width - strokeWidth, size.height - strokeWidth),
      -1.5708,
      2 * 3.14159 * progress,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(_ProgressRingPainter old) =>
      old.progress != progress || old.color != color;
}

class _CircuitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF9B59B6).withOpacity(0.75)
      ..strokeWidth = 1.3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final dot = Paint()
      ..color = const Color(0xFF9B59B6).withOpacity(0.85)
      ..style = PaintingStyle.fill;

    void line(double x1, double y1, double x2, double y2) =>
        canvas.drawLine(Offset(x1, y1), Offset(x2, y2), paint);
    void circle(double x, double y, double r) =>
        canvas.drawCircle(Offset(x, y), r, dot);

    final w = size.width;
    final h = size.height;
    double y1 = h * 0.30;
    line(w * 0.05, y1, w * 0.35, y1);
    line(w * 0.35, y1, w * 0.48, y1 + 14);
    line(w * 0.48, y1 + 14, w * 0.65, y1 + 14);
    line(w * 0.65, y1 + 14, w * 0.78, y1);
    line(w * 0.78, y1, w, y1);
    circle(w * 0.05, y1, 3.5);
    circle(w * 0.35, y1, 3);
    circle(w * 0.56, y1 + 14, 3);
    circle(w * 0.78, y1, 3);
    double y2 = h * 0.65;
    line(w * 0.10, y2, w * 0.28, y2);
    line(w * 0.28, y2, w * 0.42, y2 - 12);
    line(w * 0.42, y2 - 12, w * 0.60, y2 - 12);
    line(w * 0.60, y2 - 12, w * 0.72, y2);
    line(w * 0.72, y2, w, y2);
    circle(w * 0.10, y2, 3.5);
    circle(w * 0.28, y2, 3);
    circle(w * 0.51, y2 - 12, 3);
    circle(w * 0.72, y2, 3);
    line(w * 0.56, y1 + 14, w * 0.56, y2 - 12);
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}

class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey[350]!
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;
    const double dashW = 6, gapW = 4;
    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size.width, size.height),
          const Radius.circular(8)));
    for (final m in path.computeMetrics()) {
      double d = 0;
      bool draw = true;
      while (d < m.length) {
        final l = draw ? dashW : gapW;
        if (draw) canvas.drawPath(m.extractPath(d, d + l), paint);
        d += l;
        draw = !draw;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}