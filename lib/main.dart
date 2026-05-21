
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/local/app_prefs.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';

void main() async  {
  WidgetsFlutterBinding.ensureInitialized();
  await AppPrefs.init();   // ← must run before runApp so prefs are ready
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'upXgen',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(context),
      darkTheme: AppTheme.darkTheme(context),
      themeMode: ThemeMode.light,
      routerConfig: router,
    );
  }
}
