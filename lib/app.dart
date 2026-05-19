import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:habit_garden/core/router/app_router.dart';
import 'package:habit_garden/core/services/notification_service.dart';
import 'package:habit_garden/core/theme/app_theme.dart';

class HabitGardenApp extends ConsumerWidget {
  const HabitGardenApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    // [Domain:Notification] Inject router once so notification taps can deep-link.
    // ref.watch re-runs on router change (rare), but NotificationService guards
    // with _router != null check before overwriting.
    NotificationService.setRouter(router);

    return MaterialApp.router(
      title: 'Habit Garden',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}

