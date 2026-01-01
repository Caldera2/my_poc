import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_poc/app/router.dart';
import 'package:my_poc/core/theme/app_theme.dart';

class POCApp extends ConsumerWidget {
  const POCApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);

    return MaterialApp.router(
      title: 'POC',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}