import 'package:bitcoin_back/app_routes/app_routes.dart';
import 'package:bitcoin_back/ui/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'ui/themes/notifier.dart';

final themeProvider = ChangeNotifierProvider((_) => ThemeNotifier());

class BitcoinBack extends ConsumerWidget {
  const BitcoinBack({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ThemeMode themeMode = ref.watch(themeProvider).themeMode;
    return MaterialApp.router(
      routerConfig: AppRoutes.config,
      title: 'Bitcoin Back',
      themeMode: themeMode,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
    );
  }
}
