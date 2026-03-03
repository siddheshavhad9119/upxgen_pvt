// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:upxgen/features/profile/presentation/controllers/profile_controller.dart';

// class ProfileScreen extends ConsumerWidget {
//   const ProfileScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final profileAsync = ref.watch(profileControllerProvider);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Profile'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh),
//             onPressed: () =>
//                 ref.read(profileControllerProvider.notifier).refreshProfile(),
//           ),
//         ],
//       ),
//       body: profileAsync.when(
//         data: (user) {
//           if (user == null) {
//             return const Center(child: Text('No profile data found.'));
//           }
//           return Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 CircleAvatar(
//                   radius: 50,
//                   backgroundImage: user.profileImage != null
//                       ? NetworkImage(user.profileImage!)
//                       : null,
//                   child: user.profileImage == null
//                       ? const Icon(Icons.person, size: 50)
//                       : null,
//                 ),
//                 const SizedBox(height: 24),
//                 Text(
//                   user.name,
//                   style: Theme.of(context).textTheme.headlineMedium,
//                 ),
//                 Text(
//                   user.email,
//                   style: Theme.of(
//                     context,
//                   ).textTheme.bodyLarge?.copyWith(color: Colors.grey),
//                 ),
//                 const SizedBox(height: 32),
//                 ElevatedButton(
//                   onPressed: () {
//                     ref
//                         .read(profileControllerProvider.notifier)
//                         .updateName('Updated Name ${DateTime.now().second}');
//                   },
//                   child: const Text('Randomize Name'),
//                 ),
//               ],
//             ),
//           );
//         },
//         loading: () => const Center(child: CircularProgressIndicator()),
//         error: (error, stack) => Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text('Error: $error'),
//               const SizedBox(height: 16),
//               ElevatedButton(
//                 onPressed: () => ref
//                     .read(profileControllerProvider.notifier)
//                     .refreshProfile(),
//                 child: const Text('Retry'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
